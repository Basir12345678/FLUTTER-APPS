import 'package:flutter/material.dart';
import 'text_screen.dart';
import 'container_screen.dart';
import 'App_bar_screen.dart';
import 'column_row_screen.dart';
import 'animated_widget_screen.dart';
import 'MyHomePage.dart';
import 'tabbar_screen.dart';
import 'chat_main_screen.dart';
import 'form_screen.dart';
import 'elevated_button_screen.dart';
import 'image_screen.dart';
import 'listview_screen.dart';
import 'gridview_screen.dart';
import 'fab_screen.dart';
import 'column_screen.dart';
import 'align_screen.dart';
import 'icon_screen.dart';
import 'padding_screen.dart';
import 'alert_dialog_screen.dart';
import 'checkbox_screen.dart';
import 'datepicker_screen.dart';
import 'menu_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      _Section(
        'Basic Widgets',
        [
          _Item('Text Widget', const TextScreen(), Icons.text_fields),
          _Item('Container Widget', const ContainerScreen(), Icons.crop_square),
          _Item('Image Widget', const ImageScreen(), Icons.image),
          _Item('Elevated Button', const ElevatedButtonScreen(), Icons.smart_button),
          _Item('Icon', const IconScreen(), Icons.star),
          _Item('Padding', const PaddingScreen(), Icons.space_bar),
          _Item('Align', const AlignScreen(), Icons.align_horizontal_left),
        ],
      ),
      _Section(
        'Layout Widgets',
        [
          _Item('Column', const ColumnScreen(), Icons.vertical_align_bottom),
          _Item('Column & Row', const ColumnRowScreen(), Icons.grid_view),
          _Item('ListView', const ListViewScreen(), Icons.list),
          _Item('GridView', const GridViewScreen(), Icons.grid_view),
          _Item('Floating Action Button', const FabScreen(), Icons.add_circle),
        ],
      ),
      _Section(
        'Advanced Widgets',
        [
          _Item('Animated Widget', const AnimatedWidgetScreen(), Icons.animation),
          _Item('Input Form', const FormScreen(), Icons.assignment),
          _Item('Alert Dialog', const AlertDialogScreen(), Icons.warning_amber),
          _Item('Checkbox', const CheckboxScreen(), Icons.check_box),
          _Item('Date Picker', const DatePickerScreen(), Icons.date_range),
        ],
      ),
      _Section(
        'Full Layouts',
        [
          _Item('Custom AppBar', const AppBarScreen(), Icons.view_headline),
          _Item('Tab Bar Screen', const TabbarScreen(), Icons.tab),
          _Item('Chat Application', const ChatMainScreen(), Icons.chat),
          _Item('My Home Page', const MyHomePage(title: 'My Home Page'), Icons.home),
          _Item('Restaurant Menu', const MenuScreen(), Icons.restaurant_menu),
        ],
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Flutter Widget Explorer', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: [
          _buildHeader(),
          const SizedBox(height: 24),
          ...sections.expand((section) => [
            _buildSectionTitle(section.title),
            ...section.items.map((item) => _buildWidgetCard(context, item)),
            const SizedBox(height: 24),
          ]),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome to Widget Explorer',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Explore and learn how to use various Flutter widgets.',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
  }

  Widget _buildWidgetCard(BuildContext context, _Item item) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(item.icon, color: Colors.black),
        ),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: Colors.black87),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => item.screen),
        ),
      ),
    );
  }
}

class _Section {
  final String title;
  final List<_Item> items;
  const _Section(this.title, this.items);
}

class _Item {
  final String name;
  final Widget screen;
  final IconData icon;
  const _Item(this.name, this.screen, this.icon);
}
