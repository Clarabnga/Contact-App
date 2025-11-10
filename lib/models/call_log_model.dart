
enum CallType {
  outgoing,
  incoming,
  missed,
}

class CallLog{
  final String contactName;
  final CallType callType;
  final DateTime callTime;

  CallLog({
    required this.contactName,
    required this.callTime,
    required this.callType,
  });
  
  Map<String, dynamic> toJson(){
    return {
      'contactName': contactName,
      'callType': callType.toString(),
      'callTime': callTime.toIso8601String(),
    };
  }

  factory CallLog.fromJson(Map<String, dynamic> json){
    return CallLog(
      contactName: json['contactName'], 
      callTime: DateTime.parse(json['callTime']), 
      callType: CallType.values.firstWhere((e) => e.toString() == json['callType']
      )
      );
  }

}