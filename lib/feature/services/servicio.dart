import 'package:app/feature/home/models/modelo.dart';
import 'package:dio/dio.dart';

class ApiServices {
  
  final Dio dio = Dio();
  Future<Map<String, dynamic>> createUser({ required nombre, required cedula}) async{
    try {
      
      final Response = await dio.post("https://jsonplaceholder.typicode.com/posts",
      data:{
        "nombre": nombre,
        "cedula": cedula,
      },
      options: Options(
        headers:{
          'Content-type': "application/json",}
      ));
      if (Response.statusCode != 201){
        throw Exception ("Error: ${Response.statusCode} ");
      }
      

      final info = Response.data;

      print(info);
      return{
        "nombre": info['nombre']?? nombre,
        "cedula": info['cedula']?? cedula,
      };
    } catch (e) {
      throw Exception ("Error al crear usuario:  $e");
    }
  }

  //método para obtener la información
  Future<UserInfo> getIformacion() async{
    try {
      final response = await dio.get("https://jsonplaceholder.typicode.com/users/1");
      if (response.statusCode != 200){
        throw Exception ("Error: ${response.statusCode} ");
      }

      final UserInfo getUser = UserInfo.fromJson(response.data);
      return getUser;

    } catch (e) {
      throw Exception ("Error al obtener la información:  $e");
    }
  }
}

