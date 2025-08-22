
import 'package:dartz/dartz.dart';
import 'package:zamzami/classes/statusrequest.dart';
import 'package:zamzami/functions/checkinternet.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, int>> postData(String linkurl, Map data) async {
    print(
        'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa');

    try {
      if (await checkInternet()) {
        

        var responce = await http.get(Uri.parse(linkurl));
        
        if (responce.statusCode == 200 || responce.statusCode == 201) {
          print(
            'reeeessssssssspppppppppppppppppppppppppppppppppppppppppppppppppppppppp${responce.body}');
          // Map responsebody = jsonDecode(responce.body);

          return Right(responce.statusCode);
        } else {
          return Left(StatusRequest.serverfailure);
        }
      } else {
        return Left(StatusRequest.offlinefailure);
      }
    } catch (e) {
      print('eeeeeeeeeeeeeeeeeeeeeeeee${e}');
      return Left(StatusRequest.failure);
    }
  }
}
