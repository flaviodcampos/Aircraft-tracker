class LoginApiResponse<User>{
  late bool ok;
  late String msg;
  late User result;
  LoginApiResponse.ok(this.result){
    ok=true;
  }
  LoginApiResponse.error(this.msg){
    ok=false;
  }

  User getUserAPI () {
    return result;
  }

}