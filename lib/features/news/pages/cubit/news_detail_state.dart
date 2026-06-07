import 'package:equatable/equatable.dart';

import '../../data/model/response/response_news.dart';

sealed class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object> get props => [];
}

final class NewsInitial extends NewsState {}

final class NewsLoading extends NewsState {}

final class NewsLoaded extends NewsState {
  final List<Feed> feed;

  const NewsLoaded(this.feed);

  @override
  List<Object> get props => [feed];
}

final class NewsError extends NewsState {
  final String message;

  const NewsError(this.message);

  @override
  List<Object> get props => [message];
}
