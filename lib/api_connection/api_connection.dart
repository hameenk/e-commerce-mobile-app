class API {
  static const hostconnect = "http://192.168.1.38/sql_commcre";
//C:\xampp\htdocs\sql_commcre
  static const hostconnectuserlogin = "$hostconnect/user";
  static const hostconnectadminlogin = "$hostconnect/admin";
  static const hostconnectproductitem = "$hostconnect/prodact_item";
  static const hostconnectConformBuyers = "$hostconnect/conform_buyes";
  static const hostconnectsarchbar = "$hostconnect/serchbar";
  //signUpuser
  static const signUp = "$hostconnect/user/signup.php";
  //validateEmail
  static const validataEmail = "$hostconnect/user/vaildate_email.php";
//login

  static const Login = "$hostconnect/user/login.php";

//adminlogin
  static const adminlogin = "$hostconnectadminlogin/login.php";
//productitemINPUTINGINTODATABASE
  static const insertproduct = "$hostconnectproductitem/uplord_item.php";
//ProdactOutputindata
  static const productoutput = "$hostconnectproductitem/import_item.php";
//contorm_buys
  static const contormbuyerCumber =
      "$hostconnectConformBuyers/conform_buyer.php";
//IMPORTCONFORMBUYER
  static const importConformBuyer =
      "$hostconnectConformBuyers/import_conformBuyer.php";
//searchbar
  static const searchbar = "$hostconnectsarchbar/fetch_products.php";
  static getProducts() {}
}
