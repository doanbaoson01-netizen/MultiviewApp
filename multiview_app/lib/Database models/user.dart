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
      UserID: json['userID'],
      Username: json['username'],
      Email: json['email'] ,
      PasswordHash: json['passwordHash']
  );
  Map<String,dynamic> toJson()=>{
    "userID": UserID,
    "username":Username,
    "email":Email,
    "passwordHash":PasswordHash
  };
}