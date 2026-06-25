import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final Set<String> _selected = {};

  static const items = [
    MenuItem('Classic Pancakes', 'Fluffy buttermilk pancakes with maple syrup', '\$8.99'),
    MenuItem('Avocado Toast', 'Sourdough with smashed avocado & poached egg', '\$10.49'),
    MenuItem('French Omelette', 'Three-egg omelette with herbs & cheese', '\$9.99'),
    MenuItem('Berry Smoothie Bowl', 'Açaí blend with granola & fresh berries', '\$11.49'),
    MenuItem('Grilled Salmon', 'Atlantic salmon with lemon butter sauce', '\$18.99'),
    MenuItem('Steak Frites', 'Ribeye steak with hand-cut fries', '\$22.49'),
    MenuItem('Caesar Salad', 'Romaine, parmesan, croutons & house dressing', '\$11.99'),
    MenuItem('Mushroom Risotto', 'Creamy arborio rice with wild mushrooms', '\$14.99'),
    MenuItem('Espresso', 'Double shot of premium espresso', '\$3.49'),
    MenuItem('Matcha Latte', 'Ceremonial matcha with oat milk', '\$5.49'),
    MenuItem('Fresh Lemonade', 'Hand-squeezed with mint', '\$4.49'),
    MenuItem('Craft Beer', 'Rotating local craft selection', '\$6.99'),
    MenuItem('Tiramisu', 'Classic Italian with mascarpone cream', '\$7.99'),
    MenuItem('Chocolate Lava Cake', 'Warm center with vanilla ice cream', '\$8.49'),
    MenuItem('Crème Brûlée', 'Vanilla custard with caramelized sugar', '\$7.49'),
    MenuItem('Fruit Tart', 'Seasonal fruits on vanilla pastry cream', '\$6.99'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(icon: const Icon(Icons.home), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 8, bottom: 20),
        children: items.map((item) => _MenuItemCard(
          item: item,
          checked: _selected.contains(item.name),
          onToggle: (v) => setState(() => v ? _selected.add(item.name) : _selected.remove(item.name)),
        )).toList(),
      ),
    );
  }
}

class MenuItem {
  final String name, description, price;
  const MenuItem(this.name, this.description, this.price);
}

class _MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final bool checked;
  final ValueChanged<bool> onToggle;
  const _MenuItemCard({required this.item, required this.checked, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: checked ? Colors.grey.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: checked ? Colors.black : Colors.grey.shade200),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => onToggle(!checked),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: checked,
                  activeColor: Colors.black,
                  onChanged: (v) => onToggle(v ?? false),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: Colors.black87)),
                      const SizedBox(height: 4),
                      Text(item.description, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(item.price, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
