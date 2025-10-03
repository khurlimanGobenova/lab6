import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => UserModel()),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => TodoListModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, theme, _) => MaterialApp(
        title: 'Lab 6 - State Management',
        theme: theme.isDarkMode ? ThemeData.dark() : ThemeData.light(),
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab 6: State Management')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Section 1: Understanding State'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section1()),
            ),
          ),
          ListTile(
            title: const Text('Section 2: Using setState'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section2()),
            ),
          ),
          ListTile(
            title: const Text('Section 3: Lifting State Up'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section3()),
            ),
          ),
          ListTile(
            title: const Text('Section 4: Provider'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Section4()),
            ),
          ),
        ],
      ),
    );
  }
}

//Section 1: Understanding States

class Section1 extends StatelessWidget {
  const Section1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 1')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Task 2: Product Card',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          ProductCard(productName: 'Gaming Laptop RTX 4090', price: 2499.99),
          ProductCard(productName: 'Wireless Mouse RGB', price: 79.99),
          ProductCard(productName: 'Mechanical Keyboard', price: 149.50),
          SizedBox(height: 20),
          Text('Task 3 & 4: Like Button',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          LikeButton(),
          SizedBox(height: 20),
          Text('Task 5: Username Input',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          UserNameInput(),
        ],
      ),
    );
  }
}

//task 2
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({Key? key, required this.productName, required this.price})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.shopping_bag),
        title: Text(productName),
        subtitle: Text('\$${price.toStringAsFixed(2)}'),
      ),
    );
  }
}

//task 3 & 4
class LikeButton extends StatefulWidget {
  const LikeButton({Key? key}) : super(key: key);

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border),
        color: _isLiked ? Colors.red : Colors.grey,
        iconSize: 50,
        onPressed: () {
          setState(() {
            _isLiked = !_isLiked;
          });
        },
      ),
    );
  }
}

//task 5
class UserNameInput extends StatefulWidget {
  const UserNameInput({Key? key}) : super(key: key);

  @override
  State<UserNameInput> createState() => _UserNameInputState();
}

class _UserNameInputState extends State<UserNameInput> {
  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'What is your name?',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            setState(() {
              _userName = value;
            });
          },
        ),
        const SizedBox(height: 10),
        Text(
          _userName.isEmpty ? 'Type your name above!' : 'Hello, $_userName! 👋',
          style: const TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}

//Section 2: Using setState

class Section2 extends StatelessWidget {
  const Section2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 2')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Task 2: Counter with Decrement'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CounterPage()),
            ),
          ),
          ListTile(
            title: const Text('Task 3: Toggle Visibility'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const VisibilityPage()),
            ),
          ),
          ListTile(
            title: const Text('Task 4: Dynamic List'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DynamicListPage()),
            ),
          ),
          ListTile(
            title: const Text('Task 5: Color Box'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ColorBoxPage()),
            ),
          ),
        ],
      ),
    );
  }
}

//task 2
class CounterPage extends StatefulWidget {
  const CounterPage({Key? key}) : super(key: key);

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Tap the buttons to count!',
                style: TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            Text('$_counter', style: const TextStyle(fontSize: 60)),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _decrementCounter,
            heroTag: 'decrement',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _incrementCounter,
            heroTag: 'increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

//task 3
class VisibilityPage extends StatefulWidget {
  const VisibilityPage({Key? key}) : super(key: key);

  @override
  State<VisibilityPage> createState() => _VisibilityPageState();
}

class _VisibilityPageState extends State<VisibilityPage> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toggle Visibility')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isVisible = !_isVisible;
                });
              },
              child: Text(_isVisible ? 'Hide the Secret' : 'Show the Secret'),
            ),
            const SizedBox(height: 30),
            if (_isVisible)
              const Text(
                '🎉 Surprise! You found me! 🎉',
                style: TextStyle(fontSize: 24),
              ),
          ],
        ),
      ),
    );
  }
}

//task 4
class DynamicListPage extends StatefulWidget {
  const DynamicListPage({Key? key}) : super(key: key);

  @override
  State<DynamicListPage> createState() => _DynamicListPageState();
}

class _DynamicListPageState extends State<DynamicListPage> {
  final List<String> _items = ['Buy milk', 'Study Flutter', 'Sleep early'];
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Todo List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Add new item...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.add_circle),
                  iconSize: 40,
                  color: Colors.blue,
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      setState(() {
                        _items.add(_controller.text);
                        _controller.clear();
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(_items[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

//task 5
class ColorBoxPage extends StatefulWidget {
  const ColorBoxPage({Key? key}) : super(key: key);

  @override
  State<ColorBoxPage> createState() => _ColorBoxPageState();
}

class _ColorBoxPageState extends State<ColorBoxPage> {
  Color _boxColor = Colors.purple;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Color Changer')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Pick a color:', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: _boxColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _boxColor.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    setState(() {
                      _boxColor = Colors.red;
                    });
                  },
                  child: const Text('Red'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    setState(() {
                      _boxColor = Colors.green;
                    });
                  },
                  child: const Text('Green'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () {
                    setState(() {
                      _boxColor = Colors.blue;
                    });
                  },
                  child: const Text('Blue'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//Section 3: Lifting State Up (task1)

class Section3 extends StatelessWidget {
  const Section3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 3 - Lifting State Up')),
      body: const Center(child: SwitchManager()),
    );
  }
}

class SwitchManager extends StatefulWidget {
  const SwitchManager({Key? key}) : super(key: key);

  @override
  State<SwitchManager> createState() => _SwitchManagerState();
}

class _SwitchManagerState extends State<SwitchManager> {
  bool _isActive = false;

  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          _isActive ? Icons.lightbulb : Icons.lightbulb_outline,
          size: 100,
          color: _isActive ? Colors.yellow : Colors.grey,
        ),
        const SizedBox(height: 20),
        Text(
          'The light is ${_isActive ? "ON 💡" : "OFF 🌙"}',
          style: const TextStyle(fontSize: 24),
        ),
        const SizedBox(height: 20),
        InteractiveSwitch(
          isActive: _isActive,
          onChanged: _handleSwitchChanged,
        ),
      ],
    );
  }
}

class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    Key? key,
    required this.isActive,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged,
    );
  }
}

//Section 4: Provider

class Section4 extends StatelessWidget {
  const Section4({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 4 - Provider')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Task 2: User Model'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UserPage()),
            ),
          ),
          ListTile(
            title: const Text('Task 3: Extended Counter'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ExtendedCounterPage()),
            ),
          ),
          ListTile(
            title: const Text('Task 4: Theme Switcher'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ThemePage()),
            ),
          ),
          ListTile(
            title: const Text('Task 5: Todo List'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const TodoPage()),
            ),
          ),
        ],
      ),
    );
  }
}

class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class UserModel extends ChangeNotifier {
  String _username = "Guest";
  String get username => _username;

  void changeUsername(String newName) {
    _username = newName;
    notifyListeners();
  }
}

class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}

class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => _tasks;

  void addTask(String task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

//task 2
class UserPage extends StatelessWidget {
  const UserPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 80),
            const SizedBox(height: 20),
            Consumer<UserModel>(
              builder: (context, user, child) {
                return Text(
                  'Welcome, ${user.username}!',
                  style: const TextStyle(fontSize: 28),
                );
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.admin_panel_settings),
              label: const Text('Become Admin'),
              onPressed: () {
                Provider.of<UserModel>(context, listen: false)
                    .changeUsername("Admin");
              },
            ),
          ],
        ),
      ),
    );
  }
}

//task 3
class ExtendedCounterPage extends StatelessWidget {
  const ExtendedCounterPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Counter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Counter with Provider', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Consumer<CounterModel>(
              builder: (context, counter, child) {
                return Text(
                  '${counter.count}',
                  style: const TextStyle(
                      fontSize: 60, fontWeight: FontWeight.bold),
                );
              },
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false)
                        .decrement();
                  },
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false)
                        .increment();
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Reset'),
              onPressed: () {
                Provider.of<CounterModel>(context, listen: false).reset();
              },
            ),
          ],
        ),
      ),
    );
  }
}

//task 4
class ThemePage extends StatelessWidget {
  const ThemePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme Settings')),
      body: Center(
        child: Consumer<ThemeModel>(
          builder: (context, theme, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  theme.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  size: 80,
                ),
                const SizedBox(height: 20),
                SwitchListTile(
                  title:
                      const Text('Dark Mode', style: TextStyle(fontSize: 20)),
                  subtitle: Text(
                    theme.isDarkMode
                        ? 'Switch to light theme'
                        : 'Switch to dark theme',
                  ),
                  value: theme.isDarkMode,
                  onChanged: (value) {
                    theme.toggleTheme();
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

//task 5
class TodoPage extends StatelessWidget {
  const TodoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'What do you need to do?',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.add_task),
                  iconSize: 40,
                  color: Colors.green,
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      Provider.of<TodoListModel>(context, listen: false)
                          .addTask(controller.text);
                      controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<TodoListModel>(
              builder: (context, todoList, child) {
                if (todoList.tasks.isEmpty) {
                  return const Center(
                    child: Text(
                      'No tasks yet! Add one above 📝',
                      style: TextStyle(fontSize: 18),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: todoList.tasks.length,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text('${index + 1}'),
                        ),
                        title: Text(todoList.tasks[index]),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            Provider.of<TodoListModel>(context, listen: false)
                                .removeTask(index);
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
