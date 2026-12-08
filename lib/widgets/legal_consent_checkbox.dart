import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/app_settings_provider.dart';

/// Explicit, unchecked-by-default legal consent checkbox compliant with
/// Vietnam's Personal Data Protection Law (91/2025/QH15) & Decree 356/2025/ND-CP.
class LegalConsentCheckbox extends StatefulWidget {
  final bool checked;
  final bool showError;
  final VoidCallback onToggle;

  const LegalConsentCheckbox({
    super.key,
    required this.checked,
    required this.showError,
    required this.onToggle,
  });

  @override
  State<LegalConsentCheckbox> createState() => _LegalConsentCheckboxState();
}

class _LegalConsentCheckboxState extends State<LegalConsentCheckbox> {
  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  @override
  void initState() {
    super.initState();
    _termsRecognizer = TapGestureRecognizer()
      ..onTap = () => _openLegalUrl('https://calgo.tech/terms');
    _privacyRecognizer = TapGestureRecognizer()
      ..onTap = () => _openLegalUrl('https://calgo.tech/privacy');
  }

  @override
  void dispose() {
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    super.dispose();
  }

  Future<void> _openLegalUrl(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppSettingsProvider>().strings;
    final textColor =
        widget.showError ? const Color(0xFFDC2626) : const Color(0xFF64748B);
    final linkColor =
        widget.showError ? const Color(0xFFDC2626) : const Color(0xFF0F172A);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: widget.onToggle,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    widget.checked
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    size: 22,
                    color: widget.showError
                        ? const Color(0xFFDC2626)
                        : (widget.checked
                            ? const Color(0xFF0F172A)
                            : const Color(0xFF94A3B8)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        color: textColor,
                      ),
                      children: [
                        TextSpan(text: '${s.legalConsentPrefix} '),
                        TextSpan(
                          text: s.termsOfService,
                          recognizer: _termsRecognizer,
                          style: TextStyle(
                            color: linkColor,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: ' ${s.legalConsentAnd} '),
                        TextSpan(
                          text: s.privacyPolicy,
                          recognizer: _privacyRecognizer,
                          style: TextStyle(
                            color: linkColor,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: ' ${s.legalConsentSuffix}'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.showError)
          Padding(
            padding: const EdgeInsets.only(left: 34, top: 2),
            child: Text(
              s.legalConsentRequired,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFFDC2626),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}
