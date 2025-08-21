// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name =
        (locale.countryCode?.isEmpty ?? false)
            ? locale.languageCode
            : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Characters`
  String get characters {
    return Intl.message('Characters', name: 'characters', desc: '', args: []);
  }

  /// `My Multiverse`
  String get favorite {
    return Intl.message('My Multiverse', name: 'favorite', desc: '', args: []);
  }

  /// `Uh-oh, nothing here. Maybe they jumped to another dimension?`
  String get no_characters {
    return Intl.message(
      'Uh-oh, nothing here. Maybe they jumped to another dimension?',
      name: 'no_characters',
      desc: '',
      args: [],
    );
  }

  /// `Try again, Morty!`
  String get retry {
    return Intl.message('Try again, Morty!', name: 'retry', desc: '', args: []);
  }

  /// `The portal closed too soon. Check your internet and try again!`
  String get timeout_error {
    return Intl.message(
      'The portal closed too soon. Check your internet and try again!',
      name: 'timeout_error',
      desc: '',
      args: [],
    );
  }

  /// `No more characters found. Probably hiding in another universe.`
  String get not_found_error {
    return Intl.message(
      'No more characters found. Probably hiding in another universe.',
      name: 'not_found_error',
      desc: '',
      args: [],
    );
  }

  /// `Galactic server error ({code}). Better call Rick!`
  String server_error(Object code) {
    return Intl.message(
      'Galactic server error ($code). Better call Rick!',
      name: 'server_error',
      desc: '',
      args: [code],
    );
  }

  /// `Request vanished into a portal.`
  String get cancel_error {
    return Intl.message(
      'Request vanished into a portal.',
      name: 'cancel_error',
      desc: '',
      args: [],
    );
  }

  /// `No connection to the multiverse. Check your internet.`
  String get no_internet_error {
    return Intl.message(
      'No connection to the multiverse. Check your internet.',
      name: 'no_internet_error',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong... Looks like Rick messed with it again.`
  String get unknown_error {
    return Intl.message(
      'Something went wrong... Looks like Rick messed with it again.',
      name: 'unknown_error',
      desc: '',
      args: [],
    );
  }

  /// `Sort by Name — Morty’s way`
  String get sort_by_name {
    return Intl.message(
      'Sort by Name — Morty’s way',
      name: 'sort_by_name',
      desc: '',
      args: [],
    );
  }

  /// `Sort by Status — portal style`
  String get sort_by_status {
    return Intl.message(
      'Sort by Status — portal style',
      name: 'sort_by_status',
      desc: '',
      args: [],
    );
  }

  /// `Sort by Species — interdimensional`
  String get sort_by_species {
    return Intl.message(
      'Sort by Species — interdimensional',
      name: 'sort_by_species',
      desc: '',
      args: [],
    );
  }

  /// `Sort by Gender — Rick approves`
  String get sort_by_gender {
    return Intl.message(
      'Sort by Gender — Rick approves',
      name: 'sort_by_gender',
      desc: '',
      args: [],
    );
  }

  /// `Ascending — up, up, and away!`
  String get ascending {
    return Intl.message(
      'Ascending — up, up, and away!',
      name: 'ascending',
      desc: '',
      args: [],
    );
  }

  /// `Descending — down the portal`
  String get descending {
    return Intl.message(
      'Descending — down the portal',
      name: 'descending',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ru'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
