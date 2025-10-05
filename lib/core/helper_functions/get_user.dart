import 'dart:convert';

import 'package:myapp/constant.dart';
import 'package:myapp/core/services/shared_preferences_singleton.dart';
import 'package:myapp/features/auth/data/models/user_model.dart';
import 'package:myapp/features/auth/domain/entites/user_entity.dart';

UserEntity getUser() {
  var jsonString = Prefs.getString(kUserData);
  var userEntity = UserModel.fromjson(jsonDecode(jsonString));
  return userEntity;
}
