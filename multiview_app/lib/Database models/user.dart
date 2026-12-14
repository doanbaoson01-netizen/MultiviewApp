class User{
  final int UserID;
  final String Username;
  final String Email;
  final String PasswordHash;
  
  const User({
   required this.UserID,
   required this.Username,
   required this.Email,
   required this.PasswordHash,
});
  factory User.fromJson(Map<String,dynamic> json)=>User(
      UserID: json['UserID'],
      Username: json['Username'],
      Email: json['Email'] ,
      PasswordHash: json['PasswordHash']
  );
  Map<String,dynamic> toJson()=>{
    "UserID": UserID,
    "Username":Username,
    "Email":Email,
    "PasswordHash":PasswordHash
  };
}