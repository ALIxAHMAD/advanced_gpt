import 'package:advanced_gpt/features/promets/data/models/promet.dart';

import '../../../../core/util/helper/id.dart';

abstract class PrometsLocalDataSource {
  // list all saved promets in data source
  Future<PrometsModel> listPromets();
  // get a specific promet from our data source by its id
  Future<PrometModel> getPromet(String id);
  // delete a specific promet from our data source by its id
  Future<void> deletePromet(String id);
  // update a specific promet in our data source by its id
  Future<void> updatePromet(
    String id,
    String system,
    String user,
    String assistant,
  );
  // create a new promet in data source with name and return its id
  Future<Id> createPromet(
    String system,
    String user,
    String assistant,
  );
}
