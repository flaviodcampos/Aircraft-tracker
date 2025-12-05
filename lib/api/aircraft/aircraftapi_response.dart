class AircraftApiResponse<List> {
  late bool ok;
  late String msg;
  late List result;

  AircraftApiResponse(this.result);

  AircraftApiResponse.ok(this.result){
    ok=true;
  }
  AircraftApiResponse.error(this.msg){
    ok=false;
  }

  List getAircrafts () {
    return result;
  }

}