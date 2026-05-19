class Yemekler{
  String yemek_Id;
  String yemek_Tarihi;
  String yemek_Liste;

  Yemekler(this.yemek_Id, this.yemek_Tarihi, this.yemek_Liste);

  factory Yemekler.fromJson(String key,Map<dynamic,dynamic> json){
    return Yemekler(key, json["yemek_Tarihi"] as String, json["yemek_Liste"] as String);
  }
}