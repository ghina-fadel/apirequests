import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DataScreen extends StatefulWidget{
  const DataScreen({super.key});

  @override
  State<DataScreen> createState(){
    return _DataScreen();
  }
}

class _DataScreen extends State<DataScreen>{

  String? data;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async{
    final endpoint = '/posts';
    final baseurl = 'https://jsonplaceholder.typicode.com';
    final parselUrl = Uri.parse(baseurl+endpoint);
    //final url = Uri.https('https://jsonplaceholder.typicode.com/posts');
    final response = await http.get(parselUrl);

    print(response.statusCode);
    if(response.statusCode == 200){
      setState(() {
        data = response.body;
        isLoading = false;
      });
    }
    else{
      setState(() {
        data = "Error: ${response.statusCode}";
        isLoading = false;
      });
    }
  }


  @override
  Widget build(context){
    return Scaffold(
      body: Center(
        child: isLoading 
        ? const CircularProgressIndicator()
        : SingleChildScrollView(
          child: Text(data ?? "No Data"),
        ),
      ),
    );
  }
}