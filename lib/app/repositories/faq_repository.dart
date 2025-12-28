import 'package:get/get.dart';

import '../models/faq_category_model.dart';
import '../models/faq_model.dart';
import '../providers/laravel_provider.dart';

class FaqRepository {
  late LaravelApiClient _laravelApiClient = Get.find<LaravelApiClient>();

  FaqRepository() {
  }

  Future<List<FaqCategory>> getFaqCategories() {
    return _laravelApiClient.getFaqCategories();
  }

  Future<List<Faq>> getFaqs(String categoryId) {
    return _laravelApiClient.getFaqs(categoryId);
  }
}
