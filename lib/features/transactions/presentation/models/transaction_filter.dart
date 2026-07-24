import '../../../../core/constants/app_strings.dart';

/// UI filter for the activity screen tabs.
enum TransactionFilter {
  all,
  income,
  expense;

  String get label => switch (this) {
        TransactionFilter.all => AppStrings.all,
        TransactionFilter.income => AppStrings.income,
        TransactionFilter.expense => AppStrings.expense,
      };
}
