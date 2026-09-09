import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/portfolio_data.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../utils/url_helper.dart';
import '../components/custom_text_field.dart';
import '../components/hover_card.dart';
import '../components/max_width_container.dart';
import '../components/responsive_layout.dart';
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
              _buildContactInfo(),
              const SizedBox(height: 36),
              _buildFormCard(),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: _buildContactInfo()),
                  const SizedBox(width: 48),
                  Expanded(flex: 6, child: _buildFormCard()),
                ],
              ),
            ],
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfo() {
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
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "Based in Brisbane, Australia (AEST/UTC+10). Open to local Brisbane, hybrid, and remote engineering positions across Australia and worldwide.",
          style: GoogleFonts.inter(
            fontSize: 15,
            color: AppColors.textSecondary,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 28),

        // Info items
        _buildInfoItem(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: PortfolioData.location,
          color: AppColors.cyan,
        ),
        const SizedBox(height: 16),
        _buildInfoItem(
          icon: Icons.email_outlined,
          label: 'Direct Email',
          value: PortfolioData.email,
          color: AppColors.sky,
          onTap: () => UrlHelper.sendEmail(toEmail: PortfolioData.email),
        ),
        const SizedBox(height: 16),
        _buildInfoItem(
          icon: Icons.timer_outlined,
          label: 'Response SLA',
          value: 'Typically within 24 hours',
          color: AppColors.emerald,
        ),

        const SizedBox(height: 32),
        const Divider(color: AppColors.border),
        const SizedBox(height: 24),

        Text(
          "Social & Code Repositories",
          style: GoogleFonts.spaceGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildSocialButton(
              icon: FontAwesomeIcons.linkedinIn,
              label: 'LinkedIn',
              onTap: () => UrlHelper.openUrl(PortfolioData.linkedin),
            ),
            const SizedBox(width: 12),
            _buildSocialButton(
              icon: FontAwesomeIcons.github,
              label: 'GitHub',
              onTap: () => UrlHelper.openUrl(PortfolioData.github),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    VoidCallback? onTap,
  }) {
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
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppColors.textPrimary,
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

  Widget _buildSocialButton({
    required FaIconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.textPrimary,
        side: const BorderSide(color: AppColors.borderLight),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: onTap,
      icon: FaIcon(icon, size: 14, color: AppColors.cyan),
      label: Text(
        label,
        style: GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildFormCard() {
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
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Submissions are securely delivered and processed via Google Firestore.',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 24),

            if (_statusFeedback != null) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _isSuccess
                      ? AppColors.emerald.withValues(alpha: 0.1)
                      : AppColors.rose.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _isSuccess
                        ? AppColors.emerald.withValues(alpha: 0.4)
                        : AppColors.rose.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isSuccess
                          ? Icons.check_circle_outline_rounded
                          : Icons.error_outline_rounded,
                      color: _isSuccess ? AppColors.emerald : AppColors.rose,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _statusFeedback!,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: _isSuccess ? AppColors.emerald : AppColors.rose,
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
                  backgroundColor: AppColors.cyan,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _isSubmitting ? null : _handleSubmit,
                icon: _isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.black,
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