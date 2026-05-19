import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:obs/sabitler/sabitler.dart';
import 'package:obs/servisler/dersler.dart';

class OgretimUyesiGorevlisiDersListesiEkrani extends StatefulWidget {

  String kisiId;
  String kisiKimlikNo;

  OgretimUyesiGorevlisiDersListesiEkrani({Key? key,required this.kisiId,required this.kisiKimlikNo}) : super(key: key);

  @override
  State<OgretimUyesiGorevlisiDersListesiEkrani> createState() => _OgretimUyesiGorevlisiDersListesiEkraniState();
}

class _OgretimUyesiGorevlisiDersListesiEkraniState extends State<OgretimUyesiGorevlisiDersListesiEkrani> {

  var refDersler=FirebaseDatabase.instance.ref().child("dersler_tablo");


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Sabitler.SayfaCardListUstuBaslikUstBosluk,
          Sabitler.SayfaCardListUstuBaslik("Ders Listesi"),
          Sabitler.StreamBuilderUstBosluk,
          StreamBuilder<DatabaseEvent>(
            stream: refDersler.onValue,
            builder: (context,event){
              if (event.hasData){
                var derslerListesi=<Dersler>[];
                var gelenDersler=event.data!.snapshot.value as dynamic;
                if (gelenDersler!=null){
                  gelenDersler.forEach((key,nesne){
                    var gelenDers=Dersler.fromJson(key, nesne);
                    if (gelenDers.ders_OgretimUyesiGorevlisiKimlikNo==widget.kisiKimlikNo){
                      derslerListesi.add(gelenDers);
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
                  itemCount: derslerListesi.length,
                  itemBuilder: (context,indeks){
                    var ders=derslerListesi[indeks];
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
                            Sabitler.CardListBirinciYazi("Ders Adı"),
                            Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                            Sabitler.CardListIkinciYazi(ders.ders_Ad),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Sabitler.CardListBirinciYazi("Öğretim Üyesi/Görevlisi"),
                            Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                            Sabitler.CardListIkinciYazi(ders.ders_OgretimUyesiGorevlisi),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Sabitler.CardListBirinciYazi("Öğretim Üyesi/Görevlisi Kimlik No"),
                            Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                            Sabitler.CardListIkinciYazi(ders.ders_OgretimUyesiGorevlisiKimlikNo),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Row(
                              children: [
                                Sabitler.CardListBirinciYazi("Ders Kredi: "),
                                Sabitler.CardListIkinciYazi(ders.ders_Kredi),
                              ],
                            ),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Row(
                              children: [
                                Sabitler.CardListBirinciYazi("Ders Dönem: "),
                                Sabitler.CardListIkinciYazi(ders.ders_Donem),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }else{
                return Center(
                  child: Sabitler.SayfaVeriYokLoadingAnimasyon(Colors.blue),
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