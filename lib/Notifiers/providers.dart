
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:tranction_app/Notifiers/api_service.dart';

List<SingleChildWidget> providers = [
  ChangeNotifierProvider(
    create: (context) => ApiService.instance,
    lazy: false,
  ),
  
];
