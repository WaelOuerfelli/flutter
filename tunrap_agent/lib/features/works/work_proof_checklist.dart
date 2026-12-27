import 'dart:convert';

class WorkProofChecklistItem {
  const WorkProofChecklistItem({
    required this.code,
    this.labelFr,
    this.labelAr,
  });

  final String code;
  final String? labelFr;
  final String? labelAr;

  String? labelFor(String languageCode) =>
      languageCode == 'ar' ? labelAr : labelFr;
}

List<WorkProofChecklistItem> decodeWorkProofChecklist(String json) {
  final decoded = jsonDecode(json);
  if (decoded is! List) {
    throw const FormatException('Work proof checklist must be an array.');
  }
  return [
    for (final item in decoded)
      if (item is String)
        WorkProofChecklistItem(code: item)
      else if (item is Map && item['code'] is String)
        WorkProofChecklistItem(
          code: item['code'] as String,
          labelFr: item['label_fr'] as String?,
          labelAr: item['label_ar'] as String?,
        )
      else
        throw const FormatException('Invalid work proof checklist item.'),
  ];
}
