import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../app_localizations.dart';

// Events
abstract class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object?> get props => [];
}

class LoadLanguage extends LanguageEvent {}

class ChangeLanguage extends LanguageEvent {
  final String languageCode;

  const ChangeLanguage(this.languageCode);

  @override
  List<Object?> get props => [languageCode];
}

// States
abstract class LanguageState extends Equatable {
  const LanguageState();

  @override
  List<Object?> get props => [];
}

class LanguageInitial extends LanguageState {}

class LanguageLoading extends LanguageState {}

class LanguageLoaded extends LanguageState {
  final Locale locale;
  final String currentLanguageCode;

  const LanguageLoaded({
    required this.locale,
    required this.currentLanguageCode,
  });

  @override
  List<Object?> get props => [locale, currentLanguageCode];
}

class LanguageError extends LanguageState {
  final String message;

  const LanguageError(this.message);

  @override
  List<Object?> get props => [message];
}

// Bloc
class LanguageBloc extends Bloc<LanguageEvent, LanguageState> {
  LanguageBloc() : super(LanguageInitial()) {
    on<LoadLanguage>(_onLoadLanguage);
    on<ChangeLanguage>(_onChangeLanguage);
  }

  Future<void> _onLoadLanguage(LoadLanguage event, Emitter<LanguageState> emit) async {
    emit(LanguageLoading());
    try {
      final locale = await AppLocalizations.getLocale();
      emit(LanguageLoaded(
        locale: locale,
        currentLanguageCode: locale.languageCode,
      ));
    } catch (e) {
      emit(LanguageError(e.toString()));
    }
  }

  Future<void> _onChangeLanguage(ChangeLanguage event, Emitter<LanguageState> emit) async {
    try {
      await AppLocalizations.setLanguage(event.languageCode);
      final countryCode = event.languageCode == 'hi' ? 'IN' : 'US';
      final newLocale = Locale(event.languageCode, countryCode);
      
      emit(LanguageLoaded(
        locale: newLocale,
        currentLanguageCode: event.languageCode,
      ));
    } catch (e) {
      emit(LanguageError(e.toString()));
    }
  }
} 