import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/utils/globals.dart' as globals;

class CustomAlert {
  final TitleText? titleText;
  final ContentText? contentText;
  final OKButton? okButton;
  final CancelButton? cancelButton;
  final String? valKey;
  final TextAlign? titleAlignment;
  final TextAlign? descriptionAlignment;
  final bool? removeBackGroundOpacity;

  CustomAlert(BuildContext context,
    {this.titleText,
      this.contentText,
      this.okButton,
      this.cancelButton,
      required this.valKey,
        this.titleAlignment = TextAlign.center,
        this.removeBackGroundOpacity,
        this.descriptionAlignment = TextAlign.center}) {
    AlertDialog alert = AlertDialog(
        key: ValueKey(valKey!),
        backgroundColor:
        removeBackGroundOpacity == null ?  Colors.black.withOpacity(1.0) :
        Colors.black,
        //  titlePadding: titleText != "" ? null : EdgeInsets.all(0.0),
        title: Visibility(
          visible: titleText!.name!.isEmpty ? false : true,
          child: Text(titleText!.name!,
              key: ValueKey(titleText!.key!),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                  color: Colors.red,
                  fontSize: 17.0,
                  fontFamily: globals.primaryFont,
              ),
              textAlign: titleAlignment),
        ),
        content: Text(contentText!.name!,
            key: ValueKey(contentText!.key!),
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.0,
               fontFamily: globals.secondaryFont
            ),
            textAlign: descriptionAlignment),
        actions: [
          if (okButton != null)
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    )),
                onPressed: okButton!.action,
                child: Text(okButton!.name!,
                    key: ValueKey(okButton!.key!),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                     color:Colors.white,
                     fontSize:14.0,
                     fontFamily:globals.primaryFont,
                        letterSpacing: 0.9
                    ),
                    textAlign: TextAlign.center,
               )),
          if (cancelButton != null)
            ElevatedButton(
                //key: ValueKey(cancelButton!.key!),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    )),
                onPressed: cancelButton!.action,
                child: Text(
                  cancelButton!.name!,
                  key: ValueKey(cancelButton!.key!),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14.0,
                      fontFamily: globals.primaryFont,
                    letterSpacing: 0.9
                    ),
                  textAlign: TextAlign.center,
                ))
        ],
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ));

    Get.dialog(
      WillPopScope(child: alert, onWillPop: () async => false),
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.40),
    );
  }
}

class TitleText {
  String? name;
  String? key;
  String? semantics;
  TitleText({this.name, required this.key, this.semantics});
}

class ContentText {
  String? name;
  String? key;
  String? semantics;
  ContentText({this.name, required this.key, this.semantics});
}

class OKButton {
  String? name;
  VoidCallback? action;
  String? key;
  String? semantics;
  int? maxLength=14;
  OKButton({this.name, this.action, required this.key, this.semantics,this.maxLength});
}

class CancelButton {
  String? name;
  VoidCallback? action;
  String? key;
  String? semantics;
  int? maxLength=14;
  CancelButton({this.name, this.action, required this.key, this.semantics});
}
