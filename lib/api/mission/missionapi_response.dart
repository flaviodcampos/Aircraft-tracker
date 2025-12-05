class MissionApiResponse<List> {
  late bool ok;
  late String msg;
  late List result;

  MissionApiResponse(this.result);

  MissionApiResponse.ok(this.result){
    ok=true;
  }
  MissionApiResponse.error(this.msg){
    ok=false;
  }

  List getMissions () {
    return result;
  }

}