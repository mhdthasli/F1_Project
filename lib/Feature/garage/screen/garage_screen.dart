import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../apputtil/widgets/apex_panel.dart';
import '../../../apputtil/widgets/apex_scroll.dart';
import '../../../apputtil/widgets/apex_title.dart';
import '../widgets/blueprint_painter.dart';
import '../widgets/garage_car_picker.dart';
import '../widgets/garage_model_view.dart';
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
  int _car = 0;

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
              ButtonSegment(value: GarageView.car, label: Text('3D Car')),
              ButtonSegment(
                value: GarageView.blueprint,
                label: Text('Blueprint'),
              ),
            ],
            selected: {_view},
            onSelectionChanged: (selection) =>
                setState(() => _view = selection.single),
          ),
          if (_view == GarageView.car)
            GarageCarPicker(
              selected: _car,
              onSelected: (index) => setState(() => _car = index),
            ),
          ApexPanel(
            padding: EdgeInsets.zero,
            child: AspectRatio(
              aspectRatio: 3 / 2,
              child: switch (_view) {
                GarageView.car => GarageModelView(
                  key: const ValueKey('car-viewport'),
                  component: _component,
                  selected: _car,
                ),
                GarageView.blueprint => CustomPaint(
                  painter: BlueprintPainter(_component),
                ),
              },
            ),
          ),
          if (_view != GarageView.blueprint)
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
