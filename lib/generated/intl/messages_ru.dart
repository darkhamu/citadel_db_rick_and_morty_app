// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ru locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ru';

  static String m0(code) =>
      "Галактический сервер вернул ошибку (${code}). Пора звать Рика!";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "ascending": MessageLookupByLibrary.simpleMessage(
      "По возрастанию — вверх по порталу!",
    ),
    "cancel_error": MessageLookupByLibrary.simpleMessage(
      "Запрос испарился в портале.",
    ),
    "characters": MessageLookupByLibrary.simpleMessage("Персонажи"),
    "descending": MessageLookupByLibrary.simpleMessage(
      "По убыванию — вниз по порталу",
    ),
    "favorite": MessageLookupByLibrary.simpleMessage("Моя мультивселенная"),
    "no_characters": MessageLookupByLibrary.simpleMessage(
      "Э-э, тут пусто. Может, все улетели в другую реальность?",
    ),
    "no_internet_error": MessageLookupByLibrary.simpleMessage(
      "Нет связи с мультивселенной. Проверь соединение.",
    ),
    "not_found_error": MessageLookupByLibrary.simpleMessage(
      "Персонажей больше нет. Они, наверное, в другом измерении.",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Ещё раз, Морти!"),
    "server_error": m0,
    "sort_by_gender": MessageLookupByLibrary.simpleMessage(
      "Сортировать по полу — Рику нравится",
    ),
    "sort_by_name": MessageLookupByLibrary.simpleMessage(
      "Сортировать по имени — по-Мортишки",
    ),
    "sort_by_species": MessageLookupByLibrary.simpleMessage(
      "Сортировать по виду — межизмеренно",
    ),
    "sort_by_status": MessageLookupByLibrary.simpleMessage(
      "Сортировать по статусу — портал включён",
    ),
    "timeout_error": MessageLookupByLibrary.simpleMessage(
      "Портал закрылся слишком рано. Проверь интернет и попробуй снова!",
    ),
    "unknown_error": MessageLookupByLibrary.simpleMessage(
      "Что-то пошло не так... Похоже, это опять проделки Рика.",
    ),
  };
}
