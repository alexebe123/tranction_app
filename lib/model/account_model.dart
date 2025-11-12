class AccountModel {
  String id = "";
  String name = "";
  double balance = 0.0;

  AccountModel.empty();

  AccountModel.fromJson(Map<String, dynamic> json) {
    id = json['\$id'] ;
    name = json['name'];
    balance = (json['balance']).toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['balance'] = balance;
    return data;
  }
}
