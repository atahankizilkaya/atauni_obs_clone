import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:obs/sabitler/sabitler.dart';
import 'package:obs/servisler/yemekler.dart';

class YemekListesiEkrani extends StatefulWidget {
  const YemekListesiEkrani({Key? key}) : super(key: key);

  @override
  State<YemekListesiEkrani> createState() => _YemekListesiEkraniState();
}

class _YemekListesiEkraniState extends State<YemekListesiEkrani> {

  var refYemekler=FirebaseDatabase.instance.ref().child("yemekler_tablo");

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Sabitler.SayfaCardListUstuBaslikUstBosluk,
          Sabitler.SayfaCardListUstuBaslik("Yemek Listesi"),
          Sabitler.StreamBuilderUstBosluk,
          StreamBuilder<DatabaseEvent>(
            stream: refYemekler.onValue,
            builder: (context,event){
              if (event.hasData){
                var yemeklerListesi=<Yemekler>[];
                var gelenYemekler=event.data!.snapshot.value as dynamic;
                if (gelenYemekler!=null){
                  gelenYemekler.forEach((key,nesne){
                    var tarih=DateTime.now();
                    var gun=tarih.day;
                    var ay=tarih.month;
                    var yil=tarih.year;
                    var tamTarih="$gun/$ay/$yil";

                    var gelenYemek=Yemekler.fromJson(key, nesne);

                    if(gelenYemek.yemek_Tarihi==tamTarih){
                      yemeklerListesi.add(gelenYemek);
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
                  itemCount: yemeklerListesi.length,
                  itemBuilder: (context,indeks){
                    var yemek=yemeklerListesi[indeks];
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
                                Sabitler.CardListBirinciYazi("Yemek Tarihi: "),
                                Sabitler.CardListIkinciYazi(yemek.yemek_Tarihi),
                              ],
                            ),
                            Sabitler.CardListAyriYazilarArasiBosluk,
                            Sabitler.CardListBirinciYazi("Yemek Listesi"),
                            Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                            Sabitler.CardListIkinciYazi(yemek.yemek_Liste),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }else{
                return Center(
                  child: Sabitler.SayfaVeriYokLoadingAnimasyon(Colors.deepOrange),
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