import 'package:get/get.dart';
import '../model/product_model.dart';
import '../service/product_service.dart';

class HomeController extends GetxController {
  HomeController({ProductService? productService})
      : _productService = productService ?? ProductService();

  final ProductService _productService;

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = 'All'.obs;
  final RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxList<ProductModel> filteredProducts = <ProductModel>[].obs;
  final RxInt currentPage = 1.obs;

  final int pageSize = 6;
  List<ProductModel> _matchedProducts = <ProductModel>[];

  bool get hasMoreProducts {
    return filteredProducts.length < _matchedProducts.length;
  }

  List<String> get categories {
    final productCategories =
        allProducts.map((product) => product.category).toSet().toList();
    productCategories.sort();
    return ['All', ...productCategories];
  }

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      allProducts.value = await _productService.getProducts();
      _applyFilters();
    } catch (error) {
      errorMessage.value = error.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void updateSearchQuery(String value) {
    searchQuery.value = value;
    _applyFilters(resetPage: true);
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
    _applyFilters(resetPage: true);
  }

  void clearFilters() {
    searchQuery.value = '';
    selectedCategory.value = 'All';
    _applyFilters(resetPage: true);
  }

  void loadMoreProducts() {
    if (!hasMoreProducts) {
      return;
    }

    currentPage.value++;
    _showCurrentPageProducts();
  }

  void _applyFilters({bool resetPage = true}) {
    if (resetPage) {
      currentPage.value = 1;
    }

    final query = searchQuery.value.trim().toLowerCase();
    final category = selectedCategory.value;

    _matchedProducts = allProducts.where((product) {
      final matchesSearch = query.isEmpty ||
          product.title.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query);
      final matchesCategory = category == 'All' || product.category == category;

      return matchesSearch && matchesCategory;
    }).toList();

    _showCurrentPageProducts();
  }

  void _showCurrentPageProducts() {
    final visibleCount = currentPage.value * pageSize;

    if (visibleCount >= _matchedProducts.length) {
      filteredProducts.value = _matchedProducts;
      return;
    }

    filteredProducts.value = _matchedProducts.take(visibleCount).toList();
  }
}
