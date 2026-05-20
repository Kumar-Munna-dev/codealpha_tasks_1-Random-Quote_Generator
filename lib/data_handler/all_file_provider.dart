import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:codealpha_random_quote_generator/data_handler/api_helper.dart';
import 'package:codealpha_random_quote_generator/data_handler/database_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class AllFileProvider extends ChangeNotifier {
  int image = 1;
  int quotes = 0;
  final GlobalKey globalKey = GlobalKey();
  File? shareFileSaved;
  int savedQuoteId = 0;

  List<Quotes> allQuotes = [];
  List<Quotes> allfavoriteQuote = [];


  // confusion with the `quotes` index field.
  int get img => image;
  List<Quotes> get favoriteQuotes => allfavoriteQuote;

  AllFileProvider() {
    fetch();
    allFavoriteQuote();
  }

  void fetch() async {
    allQuotes = await ApiHelper().featchResponse();
    notifyListeners();
  }

  Future<void> shareImage() async {
    await saveImage();

    if (shareFileSaved == null) return;

    final params = ShareParams(
      text: 'Motivational Quote',
      files: [XFile(shareFileSaved!.path)],
    );

    final result = await SharePlus.instance.share(params);

    if (result.status == ShareResultStatus.success) {
      debugPrint('Shared Successfully');
    }
  }

  Future<void> saveImage() async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));

      RenderRepaintBoundary boundary =
          globalKey.currentContext!.findRenderObject()
              as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3);

      ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      Uint8List pngBytes = byteData!.buffer.asUint8List();

      Directory directory = await getApplicationDocumentsDirectory();

      shareFileSaved = File('${directory.path}/quote.png');

      await shareFileSaved!.writeAsBytes(pngBytes);

      debugPrint("Image Saved : ${shareFileSaved!.path}");
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void saveQuotesFavorite() async {
    if (allQuotes.isEmpty) return;

    savedQuoteId = await DatabaseHelper.instance.insertQuote(
      Quotes(
        quote: allQuotes[quotes].quote,
        author: allQuotes[quotes].author,
      ),
    );

    allFavoriteQuote();
    notifyListeners();
  }

  void deleteFavoriteQuote(int id) async {
    await DatabaseHelper.instance.deleteQuote(id);
    savedQuoteId = 0;
    allFavoriteQuote();
    notifyListeners();
  }

  void allFavoriteQuote() async {
    allfavoriteQuote = await DatabaseHelper.instance.queryAllQuote();
    notifyListeners();
  }

  void updateImg() {
    if (allQuotes.isEmpty) return;
    savedQuoteId = 0;

    if (quotes < allQuotes.length - 1) {
      quotes++;
      if (image < 20) {
        image++;
      } else {
        image = 1;
      }
    } else {
      quotes = 0;
      image = 1;
    }

    notifyListeners();
  }
}