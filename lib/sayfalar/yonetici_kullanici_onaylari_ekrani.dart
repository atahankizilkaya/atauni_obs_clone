import 'dart:collection';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:obs/sabitler/sabitler.dart';
import 'package:obs/servisler/gecici_kullanicilar.dart';

class YoneticiKullaniciOnaylariEkrani extends StatefulWidget {
  const YoneticiKullaniciOnaylariEkrani({Key? key}) : super(key: key);

  @override
  State<YoneticiKullaniciOnaylariEkrani> createState() => _YoneticiKullaniciOnaylariEkraniState();
}

class _YoneticiKullaniciOnaylariEkraniState extends State<YoneticiKullaniciOnaylariEkrani> {

  var refGeciciKisiler=FirebaseDatabase.instance.ref().child("gecici_kullanicilar_tablo");
  var refKisiler=FirebaseDatabase.instance.ref().child("kullanicilar_tablo");

  Future<void> kullaniciKayit(String kisi_tcKimlikNo,String kisi_adSoyad,String kisi_telNo,
      String kisi_email,String kisi_unvan,String kisi_sayac,String kisi_profilResim) async{

    var kullanicilar=HashMap<String,dynamic>();
    kullanicilar["kisi_id"]="";
    kullanicilar["kisi_tcKimlikNo"]=kisi_tcKimlikNo;
    kullanicilar["kisi_adSoyad"]=kisi_adSoyad;
    kullanicilar["kisi_telNo"]=kisi_telNo;
    kullanicilar["kisi_email"]=kisi_email;
    kullanicilar["kisi_unvan"]=kisi_unvan;
    kullanicilar["kisi_sifre"]=kisi_tcKimlikNo;
    kullanicilar["kisi_sayac"]=kisi_sayac;

    if (kisi_profilResim==""){
      kullanicilar["kisi_profilResim"]="";
    }else{
      kullanicilar["kisi_profilResim"]=kisi_profilResim;
    }

    refKisiler.push().set(kullanicilar);
  }

  Future<void> geciciKayitSil(String geciciKisi_id) async {
    refGeciciKisiler.child(geciciKisi_id).remove();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Sabitler.SayfaCardListUstuBaslikUstBosluk,
          Sabitler.SayfaCardListUstuBaslik("Kullanıcı Onayları"),
          Sabitler.StreamBuilderUstBosluk,
          StreamBuilder<DatabaseEvent>(
            stream: refGeciciKisiler.onValue,
            builder: (context,event){
              if (event.hasData){
                var geciciKullanicilarListesi=<GeciciKullanicilar>[];
                var gelenGeciciKullanicilar=event.data!.snapshot.value as dynamic;
                if (gelenGeciciKullanicilar!=null){
                  gelenGeciciKullanicilar.forEach((key,nesne){
                    var gelenGeciciKullanici=GeciciKullanicilar.fromJson(key, nesne);
                    geciciKullanicilarListesi.add(gelenGeciciKullanici);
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
                  itemCount: geciciKullanicilarListesi.length,
                  itemBuilder: (context,indeks){
                    var geciciKullanici=geciciKullanicilarListesi[indeks];
                    return PopupMenuButton(
                      tooltip: "İlgili Kullanıcı Bilgi Kartı",
                      elevation: Sabitler.eklemeGuncellemePopupMenuButtonElevation,
                      color: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: Sabitler.eklemeGuncellemePopupMenuButtonBorderRadius,
                      ),
                      offset: Sabitler.eklemeGuncellemePopupMenuButtonOffset,
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 1,
                          child: Text(
                            "Onayla",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const PopupMenuItem(
                          value: 2,
                          child: Text(
                            "Sil",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                      onCanceled: (){
                        debugPrint("Seçim yapılmadı.");
                      },
                      onSelected: (menuItemValue){
                        if (menuItemValue==1){
                          kullaniciKayit(geciciKullanici.geciciKisi_tcKimlikNo,
                              geciciKullanici.geciciKisi_adSoyad,
                              geciciKullanici.geciciKisi_telNo,
                              geciciKullanici.geciciKisi_email,
                              geciciKullanici.geciciKisi_unvan,
                              geciciKullanici.geciciKisi_sayac,
                            geciciKullanici.geciciKisi_profilResim,
                          );

                          geciciKayitSil(geciciKullanici.geciciKisi_id);

                          Sabitler.ToastKisaSureliMesajDondur("Kullanıcı kaydı onaylandı.");

                        }else{
                          geciciKayitSil(geciciKullanici.geciciKisi_id);

                          Sabitler.ToastKisaSureliMesajDondur(
                              "Kullanıcı kaydı onaylanmadı.Geçici kayıt silindi."
                          );
                        }
                      },
                      child: Card(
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
                              Sabitler.CardListBirinciYazi("Kullanıcı TC Kimlik No"),
                              Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                              Sabitler.CardListIkinciYazi(geciciKullanici.geciciKisi_tcKimlikNo),
                              Sabitler.CardListAyriYazilarArasiBosluk,
                              Sabitler.CardListBirinciYazi("Kullanıcı Ad Soyad"),
                              Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                              Sabitler.CardListIkinciYazi(geciciKullanici.geciciKisi_adSoyad),
                              Sabitler.CardListAyriYazilarArasiBosluk,
                              Sabitler.CardListBirinciYazi("Kullanıcı Tel No"),
                              Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                              Sabitler.CardListIkinciYazi(geciciKullanici.geciciKisi_telNo),
                              Sabitler.CardListAyriYazilarArasiBosluk,
                              Sabitler.CardListBirinciYazi("Kullanıcı Email"),
                              Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                              Sabitler.CardListIkinciYazi(geciciKullanici.geciciKisi_email),
                              Sabitler.CardListAyriYazilarArasiBosluk,
                              Sabitler.CardListBirinciYazi("Kullanıcı Ünvan"),
                              Sabitler.CardListBirinciIkinciYaziArasiBosluk,
                              Sabitler.CardListIkinciYazi(geciciKullanici.geciciKisi_unvan),
                              Sabitler.CardListAyriYazilarArasiBosluk,
                              Sabitler.CardListBirinciYazi("Kullanıcı Profil"),
                              Sabitler.CardListAyriYazilarArasiBosluk,
                              Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    Sabitler.OrtakProfilResimShadow(),
                                  ],
                                  borderRadius: Sabitler.ortakProfilResimBorderRadius,
                                ),
                                child: geciciKullanici.geciciKisi_profilResim!="" ?
                                ClipRRect(
                                  borderRadius: Sabitler.ortakProfilResimBorderRadius,
                                  child: Image.network(
                                    geciciKullanici.geciciKisi_profilResim,
                                    fit: BoxFit.cover,
                                  ),
                                ) : ClipRRect(
                                  borderRadius: Sabitler.ortakProfilResimBorderRadius,
                                  child: Sabitler.OrtakProfilResimNullDegerResim(),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }else{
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