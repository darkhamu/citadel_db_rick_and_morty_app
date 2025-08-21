// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(code) =>
      "Galactic server error (${code}). Better call Rick!";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "ascending": MessageLookupByLibrary.simpleMessage(
      "Ascending — up, up, and away!",
    ),
    "cancel_error": MessageLookupByLibrary.simpleMessage(
      "Request vanished into a portal.",
    ),
    "characters": MessageLookupByLibrary.simpleMessage("Characters"),
    "descending": MessageLookupByLibrary.simpleMessage(
      "Descending — down the portal",
    ),
    "favorite": MessageLookupByLibrary.simpleMessage("My Multiverse"),
    "no_characters": MessageLookupByLibrary.simpleMessage(
      "Uh-oh, nothing here. Maybe they jumped to another dimension?",
    ),
    "no_internet_error": MessageLookupByLibrary.simpleMessage(
      "No connection to the multiverse. Check your internet.",
    ),
    "not_found_error": MessageLookupByLibrary.simpleMessage(
      "No more characters found. Probably hiding in another universe.",
    ),
    "retry": MessageLookupByLibrary.simpleMessage("Try again, Morty!"),
    "server_error": m0,
    "sort_by_gender": MessageLookupByLibrary.simpleMessage(
      "Sort by Gender — Rick approves",
    ),
    "sort_by_name": MessageLookupByLibrary.simpleMessage(
      "Sort by Name — Morty’s way",
    ),
    "sort_by_species": MessageLookupByLibrary.simpleMessage(
      "Sort by Species — interdimensional",
    ),
    "sort_by_status": MessageLookupByLibrary.simpleMessage(
      "Sort by Status — portal style",
    ),
    "timeout_error": MessageLookupByLibrary.simpleMessage(
      "The portal closed too soon. Check your internet and try again!",
    ),
    "unknown_error": MessageLookupByLibrary.simpleMessage(
      "Something went wrong... Looks like Rick messed with it again.",
    ),
  };
}
