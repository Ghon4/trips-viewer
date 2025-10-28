import 'package:intl/intl.dart';

class DateFormatter {
  static String formatTripDate(String dateString) {
    try {
      // Parse the date string (format: "16-01-2024")
      final parts = dateString.split('-');
      if (parts.length == 3) {
        final day = parts[0];
        final month = parts[1];
        final year = parts[2];
        
        // Create DateTime object
        final date = DateTime(
          int.parse(year),
          int.parse(month),
          int.parse(day),
        );
        
        // Format as "Jan 16 - Jan 20, 2024"
        final formatter = DateFormat('MMM dd');
        final yearFormatter = DateFormat('yyyy');
        
        return '${formatter.format(date)} - ${formatter.format(date.add(const Duration(days: 4)))} ${yearFormatter.format(date)}';
      }
    } catch (e) {
      // Return original string if parsing fails
      return dateString;
    }
    return dateString;
  }
  
  static String formatTripDuration(String startDate, String endDate) {
    try {
      final startParts = startDate.split('-');
      final endParts = endDate.split('-');
      
      if (startParts.length == 3 && endParts.length == 3) {
        final start = DateTime(
          int.parse(startParts[2]),
          int.parse(startParts[1]),
          int.parse(startParts[0]),
        );
        final end = DateTime(
          int.parse(endParts[2]),
          int.parse(endParts[1]),
          int.parse(endParts[0]),
        );
        
        final difference = end.difference(start).inDays;
        final nights = difference > 0 ? difference : 1;
        
        return '$nights Nights (${formatTripDate(startDate)})';
      }
    } catch (e) {
      // Return fallback format
      return '5 Nights (${formatTripDate(startDate)})';
    }
    return '5 Nights (${formatTripDate(startDate)})';
  }
}
