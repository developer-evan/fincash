/// User-facing copy — keeps strings out of widgets for easy i18n later.
abstract final class AppStrings {
  static const String appName = 'FinCash';
  static const String appTagline = 'Your money, simplified';

  // Balance card
  static const String totalBalance = 'Total Balance';
  static const String hideBalance = 'Hide balance';
  static const String showBalance = 'Show balance';

  // Buttons
  static const String send = 'Send';
  static const String receive = 'Receive';
  static const String topUp = 'Top Up';
  static const String more = 'More';
  static const String notifications = 'Notifications';
  static const String continueLabel = 'Continue';
  static const String confirm = 'Confirm';
  static const String cancel = 'Cancel';
  static const String skip = 'Skip';
  static const String getStarted = 'Get Started';

  // Onboarding
  static const String onboardingTitle1 = 'Banking,\nreimagined';
  static const String onboardingDesc1 =
      'A cleaner way to spend, save, and send. FinCash brings your money into one calm place.';
  static const String onboardingTitle2 = 'Send & receive\ninstantly';
  static const String onboardingDesc2 =
      'Transfer money to friends, pay bills, and receive funds — all in a few taps.';
  static const String onboardingTitle3 = 'Track every\npenny';
  static const String onboardingDesc3 =
      'See where your money goes with clear transaction history and wallet balances.';

  // Auth
  static const String login = 'Log In';
  static const String register = 'Sign Up';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String fullName = 'Full Name';
  static const String phone = 'Phone Number';
  static const String forgotPassword = 'Forgot Password?';
  static const String welcomeBack = 'Welcome back';
  static const String signInSubtitle = 'Sign in to continue';
  static const String createAccount = 'Create account';
  static const String registerSubtitle = 'Join FinCash and manage your money in one place';
  static const String resetPassword = 'Reset password';
  static const String resetPasswordSubtitle =
      'Enter your email and we\'ll send you reset instructions';
  static const String resetPasswordSuccess =
      'If an account exists for that email, reset instructions have been sent.';
  static const String demoHint = 'Demo: demo@fincash.com / password123';
  static const String noAccount = 'Don\'t have an account?';
  static const String hasAccount = 'Already have an account?';
  static const String sendResetLink = 'Send Reset Link';

  // Validation messages
  static const String emailRequired = 'Email is required';
  static const String emailInvalid = 'Enter a valid email address';
  static const String passwordRequired = 'Password is required';
  static const String passwordTooShort = 'Password must be at least 8 characters';
  static const String fullNameRequired = 'Full name is required';
  static const String phoneRequired = 'Phone number is required';
  static const String passwordsDoNotMatch = 'Passwords do not match';
  static const String confirmPasswordRequired = 'Please confirm your password';

  // Transactions
  static const String activity = 'Activity';
  static const String all = 'All';
  static const String income = 'Income';
  static const String expense = 'Expense';
  static const String today = 'Today';
  static const String yesterday = 'Yesterday';
  static const String earlier = 'Earlier';
  static const String transactionDetails = 'Transaction Details';
  static const String status = 'Status';
  static const String wallet = 'Wallet';
  static const String date = 'Date';
  static const String recentTransactions = 'Recent Transactions';
  static const String seeAll = 'See all';
  static const String noTransactions = 'No transactions yet';

  // Home
  static const String goodMorning = 'Good morning';
  static const String goodAfternoon = 'Good afternoon';
  static const String goodEvening = 'Good evening';

  // Wallet
  static const String myWallets = 'My Wallets';
  static const String yourWallets = 'Your Wallets';
  static const String walletDetails = 'Wallet Details';
  static const String availableBalance = 'Available Balance';
  static const String walletActivity = 'Wallet Activity';
  static const String noWalletActivity = 'No activity in this wallet yet';

  // Send money
  static const String sendMoney = 'Send Money';
  static const String selectRecipient = 'Select Recipient';
  static const String searchRecipients = 'Search recipients';
  static const String amount = 'Amount';
  static const String note = 'Note (optional)';
  static const String payFrom = 'Pay from';
  static const String reviewTransfer = 'Review Transfer';
  static const String transferSuccess = 'Transfer Successful!';
  static const String transferSuccessMessage = 'Your money has been sent successfully.';
  static const String done = 'Done';
  static const String insufficientFunds = 'Insufficient funds in this wallet';

  // Receive money
  static const String receiveMoney = 'Receive Money';
  static const String receiveMoneySubtitle =
      'Share your account details or QR code to get paid';
  static const String accountDetails = 'Account Details';
  static const String accountNumber = 'Account Number';
  static const String copy = 'Copy';
  static const String copyAllDetails = 'Copy All Details';
  static const String copiedToClipboard = 'Copied';
  static const String allDetailsCopied = 'All account details copied';
  static const String qrPlaceholderHint = 'Scan this code to pay you';
}
