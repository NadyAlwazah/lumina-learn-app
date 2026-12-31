
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/view/transaction/transaction_model/transaction_model.dart';
import 'package:lumina/view/transaction/transaction_data/transactions_data.dart';

class TransactionsController extends GetxController {
  // Original transactions list
  final List<TransactionModel> _allTransactions =
      TransactionsData.transactions;

  // Displayed transactions
  final RxList<TransactionModel> transactions =
      <TransactionModel>[].obs;

  // Search state
  final RxBool isSearching = false.obs;
  final RxString searchQuery = ''.obs;
  final TextEditingController searchTextController =
    TextEditingController();

  @override
  void onInit() {
    super.onInit();
    transactions.assignAll(_allTransactions);
  }

  // Search transactions by title or category
  void searchTransactions(String query) {
    searchQuery.value = query;

    if (query.trim().isEmpty) {
      transactions.assignAll(_allTransactions);
      return;
    }

    final result = _allTransactions.where((transaction) {
      final title = transaction.title.toLowerCase();
      final category = transaction.category.toLowerCase();
      final searchText = query.trim().toLowerCase();

      return title.contains(searchText) ||
          category.contains(searchText);
    }).toList();

    transactions.assignAll(result);
  }

  // Toggle search field
  void toggleSearch() {
  isSearching.toggle();

  if (!isSearching.value) {
    searchTextController.clear();
    searchQuery.value = '';
    transactions.assignAll(_allTransactions);
  }
}
}
