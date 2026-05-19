import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:obs/sabitler/sabitler.dart';
import 'package:obs/servisler/kullaniciNotlari.dart';

class OgrenciNotlarEkrani extends StatefulWidget {

  String kisiAdSoyad;
  String kisiKimlikNo;
  String kisiId;


  OgrenciNotlarEkrani({Key? key,required this.kisiAdSoyad,required this.kisiKimlikNo,required this.kisiId}) : super(key: key);

  @override
  State<OgrenciNotlarEkrani> createState() => _OgrenciNotlarEkraniState();
}

class _OgrenciNotlarEkraniState extends State<OgrenciNotlarEkrani> {

  var refNotlar=FirebaseDatabase.instance.ref().child("notlar_tablo");


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Sabitler.SayfaCardListUstuBaslikUstBosluk,
          Sabitler.SayfaCardListUstuBaslik("Notlar"),
          Sabitler.StreamBuilderUstBosluk,
          StreamBuilder<DatabaseEvent>(
            stream: refNotlar.onValue,
            builder: (context,event){
              if (event.hasData){
                var notlarListesi=<KullaniciNotlari>[];
                var gelenNotlar=event.data!.snapshot.value as dynamic;
                if (gelenNotlar!=null){
                  gelenNotlar.forEach((key,nesne){
                    var gelenNot=KullaniciNotlari.fromJson(key,nesne);

                    if (gelenNot.kullaniciNot_Kimlik==widget.kisiKimlikNo){
                      notlarListesi.add(gelenNot);
                    }

                  });
                }else{
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Sabitler.VeriYokAnimasyonuUstBosluk,
                      Sabitler.veriYokAnimasyonu("assets/not_found.json"),
                    ],
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const ScrollPhysics(),
                  itemCount: notlarListesi.length,
                  itemBuilder: (context,indeks){
                    var not=notlarListesi[indeks];
                    return Card(
                      semanticContainer: true,
                      margin: Sabitler.CardMargin,
                      shape: RoundedRectangleBorder(
                        borderRadius: Sabitler.CardBorderRadius,
                      ),
                      elevation: Sabitler.CardElevation,
                      child: Padding(
                        padding: Sabitler.CardColumnPadding,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Sabitler.CardListBirinciYazi("Öğrenci Kimlik No: "),
                                Sabitler.CardListIkinciYazi(not.kullaniciNot_Kimlik),
                              ],
                            ),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Sabitler.CardListBirinciYazi("Öğrenci Ad Soyad"),
                            Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                            Sabitler.CardListIkinciYazi(not.kullaniciNot_AdSoyad),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Sabitler.CardListBirinciYazi("Ders"),
                            Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                            Sabitler.CardListIkinciYazi(not.kullaniciNot_Ders),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Row(
                              children: [
                                Sabitler.CardListBirinciYazi("Vize Not: "),
                                Sabitler.CardListIkinciYazi(not.kullaniciNot_VizeNot),
                              ],
                            ),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Row(
                              children: [
                                Sabitler.CardListBirinciYazi("Final Not: "),
                                Sabitler.CardListIkinciYazi(not.kullaniciNot_FinalNot),
                              ],
                            ),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Row(
                              children: [
                                Sabitler.CardListBirinciYazi("Harf Not: "),
                                Sabitler.CardListIkinciYazi(not.kullaniciNot_HarfNot),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }else{
                //Colors.teal
                return Center(
                  child: Sabitler.SayfaVeriYokLoadingAnimasyon(Colors.teal),
                );
              }
            },
          ),
          Sabitler.StreamBuilderAltBosluk,
        ],
      ),
    );
  }
}