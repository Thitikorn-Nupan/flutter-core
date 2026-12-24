import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';


final _log = Logger('LayoutConstraintsPage');
class LayoutConstraintsPage extends StatelessWidget {
  const LayoutConstraintsPage({super.key, required this.title});

  final String title;

  void _handleContact() {
    _log.info('Contact Me Clicked! (info)');
    _log.fine('Contact Me Clicked! (debug)');
    _log.warning('Contact Me Clicked! (warning)');
    _log.severe('Contact Me Clicked! (error)', null, null);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
        title: Text(title),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Text(
                  'Developer using Flutter Core Widgets',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _handleContact,
                  child: Text('Contact Me'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}