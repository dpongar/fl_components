import 'package:fl_components/models/menu_options.dart';
import 'package:fl_components/screens/listview_builder_screen.dart';
import 'package:fl_components/screens/pokemon3_screen.dart';
import 'package:flutter/material.dart';
import 'package:fl_components/screens/screens.dart';

class AppRoutes {
  static const initialRoute = 'home';

  static final MenuOptions = <MenuOption>[
    MenuOption(
      route: 'home',
      icon: Icons.home_work_sharp,
      name: 'Home Screen',
      screen: const HomeScreen(),
    ),
    MenuOption(
      route: 'listview1',
      icon: Icons.list_alt_outlined,
      name: 'Listview Tipo 1',
      screen: const Listview1Screen(),
    ),
    MenuOption(
      route: 'listview2',
      icon: Icons.list_rounded,
      name: 'Listview Tipo 2',
      screen: const Listview2Screen(),
    ),
    MenuOption(
      route: 'alert',
      icon: Icons.add_alert_outlined,
      name: 'Alertas',
      screen: const AlertScreen(),
    ),
    MenuOption(
      route: 'card',
      icon: Icons.card_membership_sharp,
      name: 'Cards',
      screen: const CardScreen(),
    ),
    MenuOption(
      route: 'Pokemon1',
      icon: Icons.fireplace,
      name: 'Charmander',
      screen: const Pokemon1Screen(),
    ),
    MenuOption(
      route: 'Pokemon2',
      icon: Icons.water,
      name: 'Totodile',
      screen: const Pokemon2Screen(),
    ),
    MenuOption(
      route: 'Pokemon3',
      icon: Icons.align_horizontal_center_outlined,
      name: 'Gengar',
      screen: const Pokemon3Screen(),
    ),
    MenuOption(
      route: 'Pokemon4',
      icon: Icons.flag_circle,
      name: 'Dragonite',
      screen: const Pokemon4Screen(),
    ),
    MenuOption(
      route: 'avatar',
      icon: Icons.supervised_user_circle_outlined,
      name: 'Avatar',
      screen: const AvatarScreen(),
    ),
    MenuOption(
      route: 'container',
      icon: Icons.inbox_sharp,
      name: 'Container',
      screen: const ContainerScreen(),
    ),
    MenuOption(
      route: 'inputs',
      icon: Icons.input_rounded,
      name: 'Forms: Inputs',
      screen: const InputsScreen(),
    ),
    MenuOption(
      route: 'slider',
      icon: Icons.check_box_outlined,
      name: 'Slider & Checks',
      screen: const SliderScreen(),
    ),
    MenuOption(
      route: 'listviewbuilder',
      icon: Icons.list_alt_rounded,
      name: 'InfiniteScroll',
      screen: const ListViewBuilderScreen(),
    ),
  ];

  static Map<String, Widget Function(BuildContext)> getAppRoutes() {
    Map<String, Widget Function(BuildContext)> appRoutes = {};

    for (final option in MenuOptions) {
      appRoutes.addAll({option.route: (BuildContext) => option.screen});
    }
    return appRoutes;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(builder: (context) => AlertScreen());
  }
}
