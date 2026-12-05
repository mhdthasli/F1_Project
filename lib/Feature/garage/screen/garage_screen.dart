import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_title.dart';
import '../../../apputtil/widgets/apex_scroll.dart';
import '../widgets/blueprint_painter.dart';
import '../widgets/car_model_view.dart';
import '../widgets/garage_part_details.dart';
import '../widgets/garage_parts.dart';

class GarageScreen extends StatefulWidget {
  const GarageScreen({super.key});

  @override
  State<GarageScreen> createState() => GarageScreenState();
}

class GarageScreenState extends State<GarageScreen> {
  GarageView _view = GarageView.car;
  GarageComponent _component = GarageComponent.frontWing;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.go('/explore')),
        title: const ApexTitle('ENGINEERING GARAGE', size: 22),
      ),
      body: ApexScroll(
        children: [
          SegmentedButton<GarageView>(
            segments: const [
              ButtonSegment(
                value: GarageView.car,
                label: Text('3D Car'),
                icon: Icon(Icons.directions_car_outlined),
              ),
              ButtonSegment(
                value: GarageView.blueprint,
                label: Text('Blueprint'),
                icon: Icon(Icons.grid_on),
              ),
            ],
            selected: {_view},
            onSelectionChanged: (selection) =>
                setState(() => _view = selection.single),
          ),
          ApexPanel(
            padding: EdgeInsets.zero,
            child: AspectRatio(
              aspectRatio: 3 / 2,
              child: _view == GarageView.car
                  ? CarModelView(component: _component)
                  : CustomPaint(painter: BlueprintPainter(_component)),
            ),
          ),
          if (_view == GarageView.car)
            Text(
              'Drag to rotate · Pinch to zoom',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          GaragePartDetails(
            component: _component,
            onSelected: (wing) => setState(() => _component = wing),
          ),
        ],
      ),
    );
  }
}
