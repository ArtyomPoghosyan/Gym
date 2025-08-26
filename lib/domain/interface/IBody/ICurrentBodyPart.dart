import 'dart:async';

import '../../entities/body/current_body/current_body.dart';

abstract class ICurrentbodypart {
  FutureOr<CurrentBodyEntities> fetchCurrentBodyPart(String bodyPart,int page) {
    // TODO: implement fetchCurrentBodyPart
    throw UnimplementedError();
  }

  FutureOr<CurrentBodyEntities> fetchNextPage(String url) {
    throw UnimplementedError();
  }
}

