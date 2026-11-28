import 'package:flutter_test/flutter_test.dart';
import 'package:picters_modules_manager/module_repository.dart';

void main() {
  test('reads product and vendor device identity', () {
    final id = parseDeviceIdentity(
      'SOC:SM8850\nBRAND:OPPO\nMARKET:Find X\nDEVICE:ported\nVENDOR_DEVICE:popsicle\n',
    );
    expect(id.deviceName, 'ported');
    expect(id.vendorDeviceName, 'popsicle');
    expect(isSupportedDevice(id), isTrue);
  });

  test('all four installer codenames work with ported ROM branding', () {
    for (final device in ['pudding', 'pandora', 'popsicle', 'nezha']) {
      for (final vendorIdentity in [true, false]) {
        expect(
          isSupportedDevice(
            DeviceIdentity(
              socModel: 'SM8850',
              brand: 'OPPO',
              marketName: 'Ported ROM',
              deviceName: vendorIdentity ? '' : device,
              vendorDeviceName: vendorIdentity ? device : '',
            ),
          ),
          isTrue,
          reason: device,
        );
      }
    }
  });

  test('explicit conflicting SoC is rejected despite the marketing name', () {
    expect(
      isSupportedDevice(
        const DeviceIdentity(
          socModel: 'SM8750',
          brand: 'Xiaomi',
          marketName: 'Xiaomi 17 Pro',
          deviceName: 'pandora',
        ),
      ),
      isFalse,
    );
  });

  test('another SM8850 product is not identified as Xiaomi 17 series', () {
    for (final name in ['Redmi K90 Pro Max', 'Xiaomi 170', 'Xiaomi 17T']) {
      expect(
        isSupportedDevice(
          DeviceIdentity(socModel: 'SM8850', brand: 'Xiaomi', marketName: name),
        ),
        isFalse,
        reason: name,
      );
    }
  });
}
