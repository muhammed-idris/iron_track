import 'package:material_ui/material_ui.dart';
import '../widget/chart_widget.dart';

class WeekPage extends StatelessWidget {
  const WeekPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          VolumeChart(),
        ],
      ),
    );
  }
}
