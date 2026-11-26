import 'package:material_ui/material_ui.dart';
import 'package:spritewidget/spritewidget.dart';

class SpriteGameScreen extends StatelessWidget {
  const SpriteGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SpriteWidget World 🎮'),
        backgroundColor: colorScheme.primaryContainer,
      ),
      body: FutureBuilder<NodeWithSize>(
        future: _initSpriteWorld(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error loading game: ${snapshot.error}'));
          }
          return Container(
            color: Colors.black,
            child: SpriteWidget(snapshot.data!),
          );
        },
      ),
    );
  }

  Future<NodeWithSize> _initSpriteWorld() async {
    final rootNode = NodeWithSize(const Size(1024.0, 1024.0));
    final images = ImageMap();
    final duckImg = await images.loadImage('assets/bebek.png');

    final duckSprite = Sprite.fromImage(duckImg)
      ..position = const Offset(512.0, 512.0)
      ..size = const Size(200.0, 200.0)
      ..pivot = const Offset(0.5, 0.5);

    final rotationMotion = MotionRepeatForever(
      motion: MotionTween<double>(
        setter: (val) => duckSprite.rotation = val,
        start: 0.0,
        end: 360.0,
        duration: 4.0,
      ),
    );

    final scaleMotion = MotionRepeatForever(
      motion: MotionSequence(
        motions: [
          MotionTween<double>(
            setter: (val) => duckSprite.scale = val,
            start: 1.0,
            end: 1.3,
            duration: 1.0,
          ),
          MotionTween<double>(
            setter: (val) => duckSprite.scale = val,
            start: 1.3,
            end: 1.0,
            duration: 1.0,
          ),
        ],
      ),
    );

    duckSprite.motions.run(rotationMotion);
    duckSprite.motions.run(scaleMotion);
    rootNode.addChild(duckSprite);

    return rootNode;
  }
}
