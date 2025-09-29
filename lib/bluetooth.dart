import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';

class BluetoothScreen extends StatefulWidget {
  @override
  _BluetoothAppState createState() => _BluetoothAppState();
}

class _BluetoothAppState extends State<BluetoothScreen> {
  BluetoothState? _bluetoothState;
  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _connectedDevice;
  BluetoothConnection? _connection;

  @override
  void initState() {
    super.initState();

    FlutterBluetoothSerial.instance.state.then((state) {
      setState(() {
        _bluetoothState = state;
      });
    });

    FlutterBluetoothSerial.instance.onStateChanged().listen((state) {
      if (state == BluetoothState.STATE_ON) {
        FlutterBluetoothSerial.instance.getBondedDevices().then((devices) {
          setState(() {
            _devices = devices;
          });
        });
      }
    });

    FlutterBluetoothSerial.instance.getBondedDevices().then((devices) {
      setState(() {
        _devices = devices;
      });
    });
  }

  void _startScan() async {
    _devices.clear();

    List<BluetoothDevice> devices =
        await FlutterBluetoothSerial.instance.getBondedDevices();
    for (BluetoothDevice device in devices) {
      if (device.name != null && device.name!.startsWith('ESP32')) {
        setState(() {
          _devices.add(device);
        });
      }
    }

    FlutterBluetoothSerial.instance.startDiscovery().listen((result) {
      if (result.device.name != null &&
          result.device.name!.startsWith('ESP32')) {
        setState(() {
          _devices.add(result.device);
        });
      }
    });
  }

  void _connectToDevice(BluetoothDevice device) async {
    if (_connection != null) {
      _connection!.dispose();
    }

    try {
      _connection = await BluetoothConnection.toAddress(device.address);
      setState(() {
        _connectedDevice = device;
      });
    } catch (exception) {
      print('Error connecting to device: $exception');
    }
  }

  void _disconnect() {
    if (_connection != null) {
      _connection!.dispose();
      setState(() {
        _connectedDevice = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Bluetooth App'),
        ),
        body: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Text(
                    'Bluetooth State: ${_bluetoothState?.toString() ?? 'Unknown'}'),
                // Text(
                //     'Discovering: ${FlutterBluetoothSerial.instance.isDiscovering}'),
                ElevatedButton(
                  onPressed: _bluetoothState == BluetoothState.STATE_ON
                      ? _startScan
                      : null,
                  child: Text('Scan'),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _devices.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(_devices[index].name ?? ""),
                    subtitle: Text(_devices[index].address),
                    onTap: () {
                      _connectToDevice(_devices[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
