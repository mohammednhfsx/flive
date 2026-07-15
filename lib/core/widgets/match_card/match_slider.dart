import 'package:flive/routes/app_routes.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'match_card.dart';

class MatchCardSlider extends StatefulWidget {
  const MatchCardSlider({super.key, required this.fixtures});

  final List<FixtureModel> fixtures;

  @override
  State<MatchCardSlider> createState() => _MatchCardSliderState();
}

class _MatchCardSliderState extends State<MatchCardSlider> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: .82);
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: PageView.builder(
        controller: _controller,
        dragStartBehavior: DragStartBehavior.start,

        itemCount: widget.fixtures.length,
        itemBuilder: (context, index) {
          double t = 1;

          if (_controller.position.haveDimensions) {
            final page = _controller.page ?? _controller.initialPage.toDouble();
            final delta = (page - index).abs();
            t = (1 - delta).clamp(0.0, 1.0);
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: InkWell(
              onTap: () {
                Get.toNamed(AppRoutes.matchDetails);
              },
              child: MatchCard(fixture: widget.fixtures[index], activeness: t),
            ),
          );
        },
      ),
    );
  }
}
