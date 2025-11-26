import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hipster_demo/data/models/user_model.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default("") String message,
    @Default([]) List<UserModel> userList,
  }) = _HomeState;
}
