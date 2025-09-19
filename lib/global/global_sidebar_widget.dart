import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:glue_admin/common/services/sidebar_controller.dart';
import 'package:glue_admin/route/route.dart';

import '../common/common.dart';

class GlobalSidebarWidget extends StatelessWidget {
  const GlobalSidebarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.fastOutSlowIn,
        width: 300,
        color: CommonColor.gray2,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: SizedBox(
            width: 300,
            child: Column(
              children: [
                // 대시보드
                _buildMenuItem(
                    title: '대시보드',
                    onTap: () => Get.offAllNamed(RoutName.dashboard)),

                // 문의사항 관리
                _buildMenuItem(
                    title: '문의사항 관리',
                    onTap: () => Get.offAllNamed(RoutName.inquiry)),

                // 신고 관리
                _buildMenuItem(
                    title: '신고 관리',
                    onTap: () => Get.offAllNamed(RoutName.report)),

                // 공지사항
                _buildMenuItem(
                    title: '공지사항',
                    onTap: () => Get.offAllNamed(RoutName.notice)),

                // 캐러셀 등록
                _buildMenuItem(
                    title: '캐러셀 등록',
                    onTap: () => Get.offAllNamed(RoutName.carousel)),

                // 설정
                _buildMenuItem(
                    title: '설정',
                    onTap: () => Get.offAllNamed(RoutName.setting)),

                // 로그아웃 버튼
                const Spacer(),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildMenuItem({required String title, required Function onTap}) {
    final controller = SidebarController.to;
    return GestureDetector(
      onTap: () {
        controller.selectedSubMenu.value = title;
        onTap();
      },
      child: Container(
          height: 54,
          color: controller.selectedSubMenu.value == title
              ? Colors.white
              : CommonColor.gray2,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(title, style: CommonStyle.gray16500)),
    );
  }
}
