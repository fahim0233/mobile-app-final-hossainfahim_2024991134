
import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Recipe Explorer'),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 55,
                backgroundColor: Colors.orange,
                child: Icon(
                  Icons.restaurant_menu,
                  size: 60,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Recipe Explorer',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Discover delicious recipes from around the world.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              const Divider(),

              const ListTile(
                leading: Icon(
                  Icons.person,
                  color: Colors.orange,
                ),
                title: Text('Developer'),
                subtitle: Text('Hossain Fahim'),
              ),

              const ListTile(
                leading: Icon(
                  Icons.school,
                  color: Colors.orange,
                ),
                title: Text('Course'),
                subtitle: Text('Mobile App Design'),
              ),

              const ListTile(
                leading: Icon(
                  Icons.code,
                  color: Colors.orange,
                ),
                title: Text('Developed with'),
                subtitle: Text('Flutter and Dart'),
              ),

              const ListTile(
                leading: Icon(
                  Icons.storage,
                  color: Colors.orange,
                ),
                title: Text('Recipe Database'),
                subtitle: Text('TheMealDB API'),
              ),

              const ListTile(
                leading: Icon(
                  Icons.info_outline,
                  color: Colors.orange,
                ),
                title: Text('Version'),
                subtitle: Text('1.0.0'),
              ),

              const Divider(),

              const SizedBox(height: 15),

              const Text(
                'Made with Flutter ❤️',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
