import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hipster_demo/data/models/api_result/api_result_status.dart';

part 'login_state.freezed.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default("") String message,
    @Default("") String email,
    @Default("") String password,
    @Default(ApiResultStatus.initial()) ApiResultStatus apiResultState,
  }) = _LoginState;
}
