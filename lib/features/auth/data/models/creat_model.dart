class CreatModel {
  List<String>? message;
  String? error;
  int? statusCode;

  CreatModel({this.message, this.error, this.statusCode});

  CreatModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] != null
        ? List<String>.from(json['message'])
        : null;
    error = json['error'];
    statusCode = json['statusCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['error'] = this.error;
    data['statusCode'] = this.statusCode;
    return data;
  }
}