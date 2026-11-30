import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile UI',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        fontFamily: 'Roboto',
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Container(
              width: double.infinity,
              color: const Color(0xFFF8FAFC),
              padding: const EdgeInsets.fromLTRB(24, 44, 24, 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: _buildHeader(),
                  ),
                  const SizedBox(height: 24),

                  _buildUserInfo(),
                  const SizedBox(height: 24),

                  _buildStatsCard(),
                  const SizedBox(height: 24),

                  _buildAboutMe(),
                  const SizedBox(height: 24),

                  _buildSkillsSection(),
                  const SizedBox(height: 24),

                  _buildFeaturedProjects(),
                  const SizedBox(height: 24),

                  _buildContactCard(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCircleIconButton(Icons.arrow_back_ios_new, onTap: () {}),
        const Text(
          'Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        _buildCircleIconButton(Icons.share_outlined, onTap: () {}),
      ],
    );
  }

  Widget _buildCircleIconButton(IconData icon, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF111827)),
      ),
    );
  }

  Widget _buildUserInfo() {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 140,
                height: 140,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 2),
                ),
                child: const CircleAvatar(
                  radius: 64,
                  backgroundColor: Color(0xFFE5E7EB),
                  backgroundImage: AssetImage('images/avatar.png'),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0284C7),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                  ),
                  child: const Icon(
                    Icons.check,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const SizedBox(
            width: 132,
            height: 29,
            child: Text(
              'Alex Rivers',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 24,
                height: 29 / 24,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
          ),
          const SizedBox(height: 4),
          const SizedBox(
            width: 155,
            height: 18,
            child: Text(
              'Lead Mobile Engineer',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 15,
                height: 18 / 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF64748B),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: 134,
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, size: 14, color: Color(0xFF4B5563)),
                SizedBox(width: 6),
                Text(
                  'Tokyo, Japan',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      width: double.infinity,
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 41, 0.05),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Row(
          children: [
            Expanded(child: _buildStatItem('148', 'Projects')),
            _buildVerticalDivider(),
            Expanded(child: _buildStatItem('9 Yrs', 'Experience')),
            _buildVerticalDivider(),
            Expanded(child: _buildStatItem('4.9', 'Rating')),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 20,
            height: 24 / 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 12,
            height: 15 / 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 28,
      width: 1,
      color: const Color(0xFFE2E8F0),
    );
  }

  Widget _buildAboutMe() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'About Me',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 17,
            height: 21 / 17,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building high-performance cross-platform applications. Focused on elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            height: 21 / 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF475569),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Skills & Expertise',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 17,
            height: 21 / 17,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildSkillChip(
              width: 92,
              icon: Icons.flutter_dash,
              label: 'Flutter',
              bgColor: const Color(0xFFE0F2FE),
              textColor: const Color(0xFF0369A1),
            ),
            _buildSkillChip(
              width: 78,
              icon: Icons.code_rounded,
              label: 'Dart',
              bgColor: const Color(0xFFDCFCE7),
              textColor: const Color(0xFF15803D),
            ),
            _buildSkillChip(
              width: 120,
              icon: Icons.layers_rounded,
              label: 'Clean Arch',
              bgColor: const Color(0xFFFFE4E6),
              textColor: const Color(0xFFBE123C),
            ),
            _buildSkillChip(
              width: 87,
              icon: Icons.design_services_rounded,
              label: 'UI/UX',
              bgColor: const Color(0xFFF3E8FF),
              textColor: const Color(0xFF7E22CE),
            ),
            _buildSkillChip(
              width: 105,
              icon: Icons.local_fire_department_rounded,
              label: 'Firebase',
              bgColor: const Color(0xFFFEF3C7),
              textColor: const Color(0xFFB45309),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkillChip({
    required double width,
    required IconData icon,
    required String label,
    required Color bgColor,
    required Color textColor,
  }) {
    return Container(
      width: width,
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: textColor),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                height: 16 / 13,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturedProjects() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 21,
          child: Text(
            'Featured Projects',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 17,
              height: 21 / 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 145,
          child: Row(
            children: [
              Expanded(
                child: _buildProjectCard(
                  imagePath: 'images/project_eshop.png',
                  title: 'E-Shop Flutter',
                  description: 'Mobile App • 2026',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildProjectCard(
                  imagePath: 'images/project.png',
                  title: 'Crypto Vault',
                  description: 'Finance • Clean Arch',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProjectCard({
    required String imagePath,
    required String title,
    required String description,
  }) {
    return Container(
      height: 145,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 41, 0.04),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            imagePath,
            width: double.infinity,
            height: 85,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      height: 16 / 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      height: 16 / 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard() {
    return Container(
      width: double.infinity,
      height: 192,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 41, 0.04),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: _buildContactEntry(
              icon: Icons.alternate_email,
              text: 'Contact Information',
              iconBackground: const Color(0xFFF1F5F9),
              iconColor: const Color(0xFF334155),
              isHeading: true,
            ),
          ),
          const SizedBox(
            height: 1,
            child: ColoredBox(color: Color(0xFFF1F5F9)),
          ),
          Expanded(
            child: _buildContactEntry(
              icon: Icons.email_outlined,
              text: 'alex.rivers@email.com',
              iconBackground: const Color(0xFFF8FAFC),
              iconColor: const Color(0xFF475569),
            ),
          ),
          const SizedBox(
            height: 1,
            child: ColoredBox(color: Color(0xFFF1F5F9)),
          ),
          Expanded(
            child: _buildContactEntry(
              icon: Icons.phone_outlined,
              text: '+81 (90) 1234-5678',
              iconBackground: const Color(0xFFF8FAFC),
              iconColor: const Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactEntry({
    required IconData icon,
    required String text,
    required Color iconBackground,
    required Color iconColor,
    bool isHeading = false,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 55),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, size: 20, color: iconColor),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 14,
                        fontWeight: isHeading
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isHeading
                            ? const Color(0xFF0F172A)
                            : const Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right,
              size: 20,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }
}

/*
Ghi chú các widget:
Scaffold tạo khung màn hình; SingleChildScrollView cho phép cuộn khi nội dung dài.
Center căn giữa giao diện, ConstrainedBox giới hạn chiều rộng, còn Container đặt nền và khoảng đệm.

Column sắp xếp nội dung theo chiều dọc; Row sắp xếp theo chiều ngang.
Expanded chia phần không gian còn lại, SizedBox tạo kích thước hoặc khoảng cách, Wrap tự xuống hàng khi thiếu chỗ.

Stack cho phép chồng widget; Positioned đặt dấu xác minh lên avatar.
CircleAvatar hiển thị ảnh tròn, InkWell nhận thao tác chạm, Image.asset tải ảnh cục bộ.
BoxDecoration thiết lập màu nền, đường viền, bóng và góc bo cho các khung.
*/