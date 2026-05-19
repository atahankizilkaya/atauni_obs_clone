class Kullanicilar{

  String kisi_id;
  String kisi_tcKimlikNo;
  String kisi_adSoyad;
  String kisi_telNo;
  String kisi_email;
  String kisi_unvan;
  String kisi_sifre;
  String kisi_sayac;
  String kisi_profilResim;

  Kullanicilar(this.kisi_id,this.kisi_tcKimlikNo, this.kisi_adSoyad,
      this.kisi_telNo, this.kisi_email,
      this.kisi_unvan,this.kisi_sifre,this.kisi_sayac,this.kisi_profilResim);

  factory Kullanicilar.fromJson(String key,Map<dynamic,dynamic> json){
    return Kullanicilar(key,json["kisi_tcKimlikNo"] as String, json["kisi_adSoyad"] as String,
        json["kisi_telNo"] as String,
        json["kisi_email"] as String,
        json["kisi_unvan"] as String,json["kisi_sifre"] as String,
        json["kisi_sayac"] as String,json["kisi_profilResim"] as String);
  }
}