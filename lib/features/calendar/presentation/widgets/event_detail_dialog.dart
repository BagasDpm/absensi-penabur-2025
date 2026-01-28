part of '../../calendar.dart';

class EventDetailDialog extends StatelessWidget {
  final dynamic event;

  const EventDetailDialog({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    if (event is HolidayEntity) {
      return _buildHolidayDialog(context, event as HolidayEntity);
    } else if (event is CompanyEventEntity) {
      return _buildCompanyEventDialog(context, event as CompanyEventEntity);
    }
    return const SizedBox.shrink();
  }

  Widget _buildHolidayDialog(BuildContext context, HolidayEntity holiday) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.defaultRadius)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.public, color: AppColors.error, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              holiday.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow('Date', AppUtils.formatDate(holiday.date)),
          if (holiday.description.isNotEmpty)
            _buildDetailRow('Description', holiday.description),
          _buildDetailRow('Type', 'National Holiday'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Close'),
        ),
      ],
    );
  }

  Widget _buildCompanyEventDialog(BuildContext context, CompanyEventEntity event) {
    final eventColor = _parseColor(event.color);
    
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.defaultRadius)),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: eventColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(_getEventIcon(event), color: eventColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              event.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (event.description.isNotEmpty)
              _buildDetailRow('Description', _cleanHtmlString(event.description)),
            _buildDetailRow('Host', event.host),
            _buildDetailRow('Date Range', event.formattedDateRange),
            if (event.openToAll == "1")
              _buildDetailRow('Access', 'Open to All')
            else
              _buildDetailRow('Access', 'Restricted'),
            if (event.highlight == "1")
              _buildDetailRow('Priority', 'Featured Event'),
            if (event.divisionAccess.isNotEmpty)
              _buildDetailRow('Divisions', event.divisionAccess.join(', ')),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Close'),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _parseColor(String colorString) {
    try {
      return Color(int.parse(colorString.replaceFirst('#', '0xFF')));
    } catch (e) {
      return AppColors.primary;
    }
  }

  IconData _getEventIcon(CompanyEventEntity event) {
    final title = event.title.toLowerCase();
    if (title.contains('olahraga') || title.contains('pop')) {
      return Icons.sports_soccer;
    } else if (title.contains('seni') || title.contains('drama')) {
      return Icons.palette;
    } else if (title.contains('seminar') || title.contains('sosialisasi')) {
      return Icons.school;
    } else if (title.contains('retret')) {
      return Icons.nature_people;
    } else if (title.contains('lomba') || title.contains('final')) {
      return Icons.emoji_events;
    } else if (title.contains('pesta')) {
      return Icons.celebration;
    }
    return Icons.event;
  }

  String _cleanHtmlString(String htmlString) {
    return htmlString
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .trim();
  }
}