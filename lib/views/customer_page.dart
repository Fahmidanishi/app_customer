import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/customer_controller.dart';

class CustomerPage extends StatelessWidget {
  CustomerPage({super.key});

  final CustomerController controller = Get.put(CustomerController());
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent - 200) {
        controller.fetchCustomers(loadMore: true);
      }
    });

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Customers"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Obx(() {
        // 🔹 Initial loading
        if (controller.loading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // 🔹 Error state
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text(
              controller.errorMessage.value,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          );
        }

        // 🔹 Empty state
        if (controller.customers.isEmpty) {
          return const Center(
            child: Text(
              "No customers found",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        // 🔹 Customer list + pagination
        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.all(10),
          itemCount: controller.customers.length +
              (controller.loadingMore.value ? 1 : 0),
          itemBuilder: (context, index) {
            if (index >= controller.customers.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            final customer = controller.customers[index];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.blue.shade100,
                  backgroundImage: customer.imagePath != null
                      ? NetworkImage(
                      "https://www.pqstec.com/InvoiceApps/${customer.imagePath}")
                      : null,
                  child: customer.imagePath == null
                      ? const Icon(Icons.person,
                      color: Colors.blue, size: 28)
                      : null,
                ),
                title: Text(
                  customer.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if ((customer.email ?? '').isNotEmpty)
                      Text("📧 ${customer.email}"),
                    if ((customer.phone ?? '').isNotEmpty)
                      Text("📞 ${customer.phone}"),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
