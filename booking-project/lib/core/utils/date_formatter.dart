class DateFormatter {
  static String getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return months[month - 1];
  }

  static String formatDate(DateTime date) {
    return '${getMonthName(date.month)} ${date.day}, ${date.year}';
  }

  static String getSortLabel(String sortBy) {
    switch (sortBy) {
      case 'price':
        return 'Price';
      case 'time':
        return 'Time';
      case 'rating':
        return 'Rating';
      default:
        return 'Price';
    }
  }
}