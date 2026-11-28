import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/portfolio_data.dart';
import '../../services/analytics_service.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import '../components/custom_text_field.dart';
import '../components/hover_card.dart';
import '../components/max_width_container.dart';
import '../components/responsive_layout.dart';
import '../components/scroll_reveal.dart';
import '../components/section_header.dart';
import '../components/status_badge.dart';

class ContactPage extends StatefulWidget {
  final String title;

  const ContactPage({super.key, required this.title});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSubmitting = false;
  String? _statusFeedback;
  bool _isSuccess = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _statusFeedback = null;
    });

    final result = await FirestoreService().submitContactForm(
      name: _nameController.text,
      email: _emailController.text,
      subject: _subjectController.text,
      message: _messageController.text,
    );

    if (!mounted) return;

    setState(() {
      _isSubmitting = false;
      _isSuccess = result.isSuccess;
      _statusFeedback = result.message;
    });

    if (result.isSuccess) {
      AnalyticsService().logEvent(
        name: 'contact_form_submitted',
        parameters: {
          'subject': _subjectController.text.trim().isEmpty
              ? 'General Inquiry'
              : _subjectController.text.trim(),
        },
      );
      _nameController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return SingleChildScrollView(
      child: MaxWidthContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              badge: 'Get In Touch',
              title: "Let's Start a Conversation",
              subtitle:
                  "I'm actively seeking full-time opportunities and exciting technical collaborations. Send me a message and let's explore how I can add value to your team.",
            ),
            if (isMobile) ...[
              ScrollReveal(child: _buildContactInfo(context)),
              const SizedBox(height: 36),
              ScrollReveal(
                delay: const Duration(milliseconds: 100),
                child: _buildFormCard(context),
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: ScrollReveal(
                      beginOffset: const Offset(-0.12, 0.10),
                      child: _buildContactInfo(context),
                    ),
                  ),
                  const SizedBox(width: 48),
                  Expanded(
                    flex: 6,
                    child: ScrollReveal(
                      delay: const Duration(milliseconds: 120),
                      beginOffset: const Offset(0.12, 0.10),
                      child: _buildFormCard(context),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const StatusBadge(
          label: 'Available for full-time opportunities',
        ),
        const SizedBox(height: 24),
        Text(
          "Connect Directly",
          style: GoogleFonts.spaceGrotesk(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Based in Brisbane, Australia (AEST/UTC+10). Open to local Brisbane, hybrid, and remote engineering positions across Australia and worldwide.",
          style: GoogleFonts.inter(
            fontSize: 15,
            color: colors.textSecondary,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 28),

        // Info items
        _buildInfoItem(
          context,
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: PortfolioData.location,
          color: colors.cyan,
        ),
        const SizedBox(height: 16),
        _buildInfoItem(
          context,
          icon: Icons.email_outlined,
          label: 'Direct Email',
          value: PortfolioData.email,
          color: colors.sky,
          onTap: () => UrlHelper.sendEmail(toEmail: PortfolioData.email),
        ),
        const SizedBox(height: 16),
        _buildInfoItem(
          context,
          icon: Icons.timer_outlined,
          label: 'Response SLA',
          value: 'Typically within 24 hours',
          color: colors.emerald,
        ),

        const SizedBox(height: 32),
        Divider(color: colors.border),
        const SizedBox(height: 24),

        Text(
          "Social & Code Repositories",
          style: GoogleFonts.spaceGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildSocialButton(
              context,
              icon: FontAwesomeIcons.linkedinIn,
              label: 'LinkedIn',
              onTap: () => UrlHelper.openUrl(PortfolioData.linkedin),
            ),
            const SizedBox(width: 12),
            _buildSocialButton(
              context,
              icon: FontAwesomeIcons.github,
              label: 'GitHub',
              onTap: () => UrlHelper.openUrl(PortfolioData.github),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    VoidCallback? onTap,
  }) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: colors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(
    BuildContext context, {
    required FaIconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final colors = context.colors;

    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.textPrimary,
        side: BorderSide(color: colors.borderLight),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: onTap,
      icon: FaIcon(icon, size: 14, color: colors.cyan),
      label: Text(
        label,
        style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildFormCard(BuildContext context) {
    final colors = context.colors;

    return HoverCard(
      padding: const EdgeInsets.all(32),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send a Direct Message',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: colors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Submissions are securely delivered and processed via Google Firestore.',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: colors.textMuted,
              ),
            ),
            const SizedBox(height: 24),

            if (_statusFeedback != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isSuccess
                      ? colors.emerald.withValues(alpha: 0.1)
                      : colors.rose.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _isSuccess
                        ? colors.emerald.withValues(alpha: 0.4)
                        : colors.rose.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isSuccess
                          ? Icons.check_circle_outline_rounded
                          : Icons.error_outline_rounded,
                      color: _isSuccess ? colors.emerald : colors.rose,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _statusFeedback!,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: _isSuccess ? colors.emerald : colors.rose,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],

            CustomTextField(
              labelText: 'Your Name *',
              hintText: 'e.g. Sarah Connor',
              controller: _nameController,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
            ),
            const SizedBox(height: 18),

            CustomTextField(
              labelText: 'Your Email *',
              hintText: 'e.g. sarah@company.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Please enter your email';
                if (!v.contains('@') || !v.contains('.')) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 18),

            CustomTextField(
              labelText: 'Subject',
              hintText: 'e.g. Full-Stack Developer Opportunity',
              controller: _subjectController,
            ),
            const SizedBox(height: 18),

            CustomTextField(
              labelText: 'Message *',
              hintText: 'Tell me about the role, project, or timeline...',
              controller: _messageController,
              maxLines: 5,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Please enter your message' : null,
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.cyan,
                  foregroundColor: colors.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _isSubmitting ? null : _handleSubmit,
                icon: _isSubmitting
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.onPrimary,
                        ),
                      )
                    : const Icon(Icons.send_rounded, size: 18),
                label: Text(
                  _isSubmitting ? 'Sending...' : 'Send Message',
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
