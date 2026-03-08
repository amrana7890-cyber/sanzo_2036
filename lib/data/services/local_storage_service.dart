import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/user_model.dart';

class LocalStorageService {
  static const String _userBoxName = 'userBox';
  static const String _userKey = 'currentUser';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(UserModelAdapter()); // Make sure UserModelAdapter is generated
  }

  static Future<void> saveUser(UserModel user) async {
    final box = await Hive.openBox<UserModel>(_userBoxName);
    await box.put(_userKey, user);
  }

  static Future<UserModel?> getUser() async {
    final box = await Hive.openBox<UserModel>(_userBoxName);
    return box.get(_userKey);
  }

  static Future<void> clearUser() async {
    final box = await Hive.openBox<UserModel>(_userBoxName);
    await box.delete(_userKey);
  }
}

// TODO: Generate adapter for UserModel using `flutter packages pub run build_runner build`
class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 0;

  @override
  UserModel read(BinaryReader reader) {
    return UserModel(
      uid: reader.readString(),
      email: reader.readString(),
      displayName: reader.readString(),
      roles: Map<String, dynamic>.from(reader.readMap()),
      assignedBy: reader.readString(),
      createdAt: reader.read(), // Assuming Timestamp can be read directly
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer.writeString(obj.uid);
    writer.writeString(obj.email);
    writer.writeString(obj.displayName);
    writer.writeMap(obj.roles);
    writer.writeString(obj.assignedBy);
    writer.write(obj.createdAt);
  }
}
