import 'package:get/get.dart';
import '../models/customer.dart';
import '../services/customer_service.dart';

class CustomerController extends GetxController {
  var customers = <Customer>[].obs;
  var loading = false.obs;
  var loadingMore = false.obs;
  var page = 1.obs;
  var hasMore = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCustomers();
  }

  Future<void> fetchCustomers({bool loadMore = false}) async {
    if (loadMore) {
      if (loadingMore.value || !hasMore.value) return;
      loadingMore.value = true;
    } else {
      loading.value = true;
      customers.clear();
      page.value = 1;
      hasMore.value = true;
    }

    errorMessage.value = '';

    try {
      final data = await CustomerService.fetchCustomers(page.value);

      if (data.isEmpty) {
        hasMore.value = false;
      } else {
        customers.addAll(data);
        page.value++;
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      loading.value = false;
      loadingMore.value = false;
    }
  }
}
