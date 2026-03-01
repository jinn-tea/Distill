import 'package:device_preview/device_preview.dart';
import 'package:distill/app/view/app_page.dart';
import 'package:distill/bootstrap.dart';
import 'package:distill/config/flavor_config.dart';

Future<void> main() async {
  FlavorConfig(flavor: Flavor.development);
  await bootstrap(
    () => DevicePreview(
      enabled: false,
      builder: (context) {
        return const App();
      },
    ),
  );
}
