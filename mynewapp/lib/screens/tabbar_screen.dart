import 'package:flutter/material.dart';

class TabbarScreen extends StatefulWidget {
  const TabbarScreen({super.key});

  @override
  State<TabbarScreen> createState() => _TabbarScreenState();
}

class _TabbarScreenState extends State<TabbarScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My App"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: currentIndex == 0 ? const _ChatsPage() : const _SettingsPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => setState(() => currentIndex = i),
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

// ─── Chats Page ────────────────────────────────────────────────────────────

class _ChatsPage extends StatelessWidget {
  const _ChatsPage();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _chats.length,
      separatorBuilder: (_, _) => const Divider(height: 1, indent: 76, color: Colors.black12),
      itemBuilder: (_, i) => _ChatTile(chat: _chats[i]),
    );
  }
}

class _Chat {
  final String name, message, time, unread;
  final bool isMuted;
  const _Chat(this.name, this.message, this.time, this.unread, this.isMuted);
}

const _chats = [
  _Chat('Mom', 'Okay, see you soon!', '9:41 AM', '2', false),
  _Chat('Alex', "How's the project going?", '9:15 AM', '', false),
  _Chat('Design Team', 'Sarah: New mockups are ready 🎨', '8:52 AM', '5', true),
  _Chat('Dad', 'Call me when you can', 'Yesterday', '', false),
  _Chat('Emily R.', "Haha that's hilarious 😂", 'Yesterday', '', false),
  _Chat('Mike T.', "Sure, I'll be there at 6", 'Yesterday', '', false),
  _Chat('Sarah M.', 'Hey! Are you free later?', 'Yesterday', '', false),
  _Chat('James K.', 'Great job on the PR! 🎉', '2 days ago', '', false),
  _Chat('Lisa W.', 'Thanks for the help ☺️', '2 days ago', '', false),
  _Chat('Chris B.', 'Meeting at 3pm tomorrow', '2 days ago', '1', false),
  _Chat('Group Project', 'Mike: I pushed the changes', '3 days ago', '', true),
  _Chat('Old School', 'See you at the reunion!', '1 week ago', '', false),
];

class _ChatTile extends StatelessWidget {
  final _Chat chat;
  const _ChatTile({required this.chat});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: Colors.grey.shade200,
        child: Text(chat.name[0], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      title: Row(children: [
        if (chat.isMuted) ...[
          const Icon(Icons.volume_off, size: 14, color: Colors.grey),
          const SizedBox(width: 4),
        ],
        Flexible(child: Text(chat.name, style: const TextStyle(fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis)),
      ]),
      subtitle: Text(chat.message, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, children: [
        Text(chat.time, style: TextStyle(fontSize: 11, color: chat.unread.isNotEmpty ? Colors.black : Colors.grey)),
        if (chat.unread.isNotEmpty) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.black),
            child: Text(chat.unread, style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ]),
    );
  }
}

// ─── Settings Page ─────────────────────────────────────────────────────────

class _SettingsPage extends StatefulWidget {
  const _SettingsPage();
  @override
  State<_SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<_SettingsPage> {
  bool notifications = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return ListView(children: [
      const SizedBox(height: 8),
      _sectionHeader('General'),
      SwitchListTile(
        title: const Text('Notifications'),
        subtitle: const Text('Push notifications'),
        value: notifications,
        activeColor: Colors.black,
        onChanged: (v) => setState(() => notifications = v),
      ),
      SwitchListTile(
        title: const Text('Dark Mode'),
        subtitle: const Text('Dark theme'),
        value: darkMode,
        activeColor: Colors.black,
        onChanged: (v) => setState(() => darkMode = v),
      ),
      _sectionHeader('Account'),
      const ListTile(leading: Icon(Icons.email_outlined), title: Text('Email'), subtitle: Text('alex@example.com'), trailing: Icon(Icons.chevron_right)),
      const ListTile(leading: Icon(Icons.phone_outlined), title: Text('Phone'), subtitle: Text('+1 555-0123'), trailing: Icon(Icons.chevron_right)),
      const ListTile(leading: Icon(Icons.lock_outlined), title: Text('Privacy'), subtitle: Text('Blocked, fingerprint lock'), trailing: Icon(Icons.chevron_right)),
      _sectionHeader('About'),
      const ListTile(leading: Icon(Icons.info_outline), title: Text('Version'), trailing: Text('1.2.0', style: TextStyle(color: Colors.grey))),
      ListTile(leading: const Icon(Icons.logout), title: const Text('Logout'), onTap: () {}),
      SizedBox(height: MediaQuery.of(context).padding.bottom + 16),
    ]);
  }

  Widget _sectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
    );
  }
}
