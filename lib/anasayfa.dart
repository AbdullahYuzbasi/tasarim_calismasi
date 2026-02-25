import 'package:flutter/material.dart';
import 'package:tasarim_calismasi/colors.dart';
import 'package:tasarim_calismasi/l10n/app_localizations.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

// left - start - leading
// right - end - trailing
class _AnasayfaState extends State<Anasayfa> {
  @override
  Widget build(BuildContext context) {
    var ekranBilgisi = MediaQuery.of(context);
    final double ekranYuksekligi = ekranBilgisi.size.height;
    final double ekranGenisligi = ekranBilgisi.size.width;
    //print("ekran yuksekligi: $ekranYuksekligi");
    //print("ekran genisligi: $ekranGenisligi");

    var d = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Pizza",style: TextStyle(color: yaziRenk1,fontFamily: "Indie",fontSize: ekranGenisligi/10),),
        //d nullable olabilir diye hata aldik ama null olmayacagini belirtmek icin unlem koyduk.
        backgroundColor: anaRenk,
        centerTitle: true,

      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: ekranYuksekligi/48),
            child: Text(d!.pizzaBaslik,
              style: TextStyle
                (fontSize: 36,
                  color: anaRenk,
                  fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Image.asset("resimler/pizza_resim.png"),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Chip(icerik: d.peynirYazi),
                Chip(icerik: d.sucukYazi),
                Chip(icerik: d.zeytinYazi),
                Chip(icerik: d.biberYazi),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(d.teslimatSure,
                  style: TextStyle
                    (fontSize: 22,
                      color: yaziRenk2,
                      fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(d.teslimatBaslik,
                    style: TextStyle
                      (fontSize: 22,
                        color: yaziRenk2,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Text(d.pizzaAciklama,
                  style: TextStyle
                    (fontSize: 22,
                      color: yaziRenk2,),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(d.fiyat,
                style: TextStyle
                  (fontSize: 45,
                    color: anaRenk,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                width: 200,
                height: 50,
                child: TextButton(
                  onPressed: (){},
                  child: Text(d.buttonYazi,
                    style: TextStyle(
                        color: yaziRenk1,
                        fontSize:20,
                    ),
                  ),
                  style: TextButton.styleFrom(
                      backgroundColor: anaRenk,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//widget olusturma
class Chip extends StatelessWidget {
  String icerik;
  Chip({required this.icerik});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: (){},
      child: Text(icerik,
        style: TextStyle(color: yaziRenk1),
      ),
      style: TextButton.styleFrom(backgroundColor: anaRenk),
    );
  }
}

