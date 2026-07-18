// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_play_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuizPlayViewModel)
final quizPlayViewModelProvider = QuizPlayViewModelProvider._();

final class QuizPlayViewModelProvider
    extends $NotifierProvider<QuizPlayViewModel, List<QuizQuestion>> {
  QuizPlayViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizPlayViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quizPlayViewModelHash();

  @$internal
  @override
  QuizPlayViewModel create() => QuizPlayViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<QuizQuestion> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<QuizQuestion>>(value),
    );
  }
}

String _$quizPlayViewModelHash() => r'347ef5b08e4de4e47333b10cf850fea8dd8702f4';

abstract class _$QuizPlayViewModel extends $Notifier<List<QuizQuestion>> {
  List<QuizQuestion> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<QuizQuestion>, List<QuizQuestion>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<QuizQuestion>, List<QuizQuestion>>,
              List<QuizQuestion>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
