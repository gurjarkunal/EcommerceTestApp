import 'package:get/get.dart';

import '../../home/model/product_model.dart';
import '../service/product_details_service.dart';

class ProductDetailsController extends GetxController {
  ProductDetailsController({
    required this.productId,
    ProductDetailsService? productDetailsService,
  }) : _productDetailsService = productDetailsService ?? ProductDetailsService();

  final int productId;
  final ProductDetailsService _productDetailsService;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<ProductModel> product = Rxn<ProductModel>();

  @override
  void onInit() {
    super.onInit();
    fetchProductDetails();
  }

  Future<void> fetchProductDetails() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      product.value = await _productDetailsService.getProductDetails(productId);
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }
}
