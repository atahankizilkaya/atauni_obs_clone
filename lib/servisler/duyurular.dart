class Duyurular{
  String duyuru_Id;
  String duyuru_Metni;
  String duyuru_Tarihi;

  Duyurular(this.duyuru_Id,this.duyuru_Metni,this.duyuru_Tarihi);

  factory Duyurular.fromJson(String key,Map<dynamic,dynamic> json){
    return Duyurular(key,json["duyuru_Metni"] as String,json["duyuru_Tarihi"] as String);
  }
}