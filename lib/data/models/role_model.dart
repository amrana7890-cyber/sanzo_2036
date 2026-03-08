class RoleModel {
  final String id;
  final String name;
  final List<String> permissions;

  RoleModel({
    required this.id,
    required this.name,
    required this.permissions,
  });

  factory RoleModel.fromMap(Map<String, dynamic> data) {
    return RoleModel(
      id: data["id"] ?? ";
      name: data["name"] ?? ";
      permissions: List<String>.from(data["permissions"] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "permissions": permissions,
    };
  }
}
