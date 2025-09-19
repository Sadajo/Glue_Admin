import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:glue_admin/pages/dashboard/binding/dashboard_binding.dart';
import 'package:glue_admin/pages/dashboard/view/dashboard_view_page.dart';
import 'package:glue_admin/pages/inquiry/bindings/inquiry_binding.dart';
import 'package:glue_admin/pages/inquiry/view/inquiry_view_page.dart';
import 'package:glue_admin/pages/login/bindings/login_binding.dart';
import 'package:glue_admin/pages/login/view/login_view_page.dart';

class RoutName {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String inquiry = '/inquiry';
  static const String report = '/report';
  static const String notice = '/notice';
  static const String carousel = '/carousel';
  static const String setting = '/setting';
}

class GetXRouter {
  static final route = [
    /// 로그인
    GetPage(name: RoutName.login, page: () => const LoginViewPage(), binding: LoginBinding(), popGesture: false, transition: Transition.fade),

    //  대시보드

    //  문의 관리

    // 신고 관리

    // 공지 관리

    // 캐러셀 관리

    // 세팅 관리
  ];
}
