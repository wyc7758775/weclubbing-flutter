part of 'floating_port.dart';

///
class FloatingPortNotifier extends ChangeNotifier
    implements ValueListenable<Offset> {
  ///
  FloatingPortNotifier(this._value);

  @override
  Offset get value => _value;
  Offset _value;

  set value(Offset newValue) {
    _value = newValue;
    notifyListeners();
  }

  @override
  String toString() => '${describeIdentity(this)}($value)';
}
