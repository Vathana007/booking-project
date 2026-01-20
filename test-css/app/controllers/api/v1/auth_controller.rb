require 'net/http'
require 'json'

class Api::V1::AuthController < ApplicationController
  # Skip CSRF for API
  before_action :authenticate_user!, except: [:register, :login, :forgot_password, :reset_password, :google_login]

  def index
    users = User.all
    render json: users
  end

  # POST /api/v1/register
  def register
    user = User.new(user_params)
    if user.save
      token = encode_token(user_id: user.id)
      render json: { user: user, token: token }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # POST /api/v1/login
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = encode_token(user_id: user.id)
      render json: { user: user, token: token }, status: :ok
    else
      render json: { errors: ["Invalid email or password"] }, status: :unauthorized
    end
  end

  # POST /api/v1/google_login
  def google_login
    access_token = params[:access_token]
    
    if access_token.blank?
      render json: { errors: ["Missing access_token"] }, status: :bad_request and return
    end

    begin
      # Use Google's userinfo endpoint with access_token
      uri = URI("https://www.googleapis.com/oauth2/v2/userinfo")
      request = Net::HTTP::Get.new(uri)
      request["Authorization"] = "Bearer #{access_token}"
      
      response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
        http.request(request)
      end
      
      if response.code != "200"
        render json: { errors: ["Invalid Google token"] }, status: :unauthorized and return
      end

      google_data = JSON.parse(response.body)
      email = google_data["email"]
      full_name = google_data["name"] || "Google User"

      user = User.find_or_initialize_by(email: email)
      if user.new_record?
        user.full_name = full_name
        user.phone_number = "google-#{SecureRandom.hex(4)}"
        user.password = SecureRandom.hex(10)
        user.password_confirmation = user.password
        unless user.save
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity and return
        end
      end

      token = encode_token(user_id: user.id)
      render json: { user: user, token: token }, status: :ok
    rescue => e
      Rails.logger.error "Google login error: #{e.message}"
      render json: { errors: ["Google login failed: #{e.message}"] }, status: :internal_server_error
    end
  end

  # POST /api/v1/forgot_password
  def forgot_password
    user = User.find_by(email: params[:email])
    if user
      render json: { message: "Password reset instructions sent to #{user.email}" }, status: :ok
    else
      render json: { errors: ["Email not found"] }, status: :not_found
    end
  end

  # POST /api/v1/reset_password
  def reset_password
    user = User.find_by(email: params[:email])
    if user
      if params[:password].present? && params[:password_confirmation].present?
        if params[:password] == params[:password_confirmation]
          user.password = params[:password]
          user.password_confirmation = params[:password_confirmation]
          if user.save
            render json: { message: "Password has been reset successfully." }, status: :ok
          else
            render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
          end
        else
          render json: { errors: ["Passwords do not match"] }, status: :unprocessable_entity
        end
      else
        render json: { errors: ["Password and confirmation required"] }, status: :unprocessable_entity
      end
    else
      render json: { errors: ["Email not found"] }, status: :not_found
    end
  end

  private

  def user_params
    params.permit(:role, :full_name, :phone_number, :email, :wallet_balance, :status, :password, :password_confirmation)
  end

  def encode_token(payload)
    JWT.encode(payload, Rails.application.credentials.secret_key_base || ENV['SECRET_KEY_BASE'])  
  end
end