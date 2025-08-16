
part '.freezed.dart';

@freezed
class RemoteArticleState with _$RemoteArticleState {
const factory RemoteArticleState.initial() = _initial;
const factory RemoteArticleState.success(data) = _success;
const factory RemoteArticleState.error(error) = _error;
const factory RemoteArticleState.loading() = _loading;
}