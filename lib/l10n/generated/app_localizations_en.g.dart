// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.g.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppL10nEn extends AppL10n {
  AppL10nEn([String locale = 'en']) : super(locale);

  @override
  String aFeeOfFeeWillBe(Object fee) {
    return 'A fee of $fee will be deducted from your account.';
  }

  @override
  String get aPepPoliticallyExposedPersonIs =>
      'A PEP (Politically Exposed Person) is someone who currently holds or has held an important public position, which gives them influence over public funds or decisions. This includes family members and close associates of such persons.';

  @override
  String get aPepPoliticallyExposedPersonIs2 =>
      'A PEP (Politically Exposed Person) is someone who currently holds or has held an important public position, which gives them influence over public funds or decisions.';

  @override
  String get aboutApp => 'About App';

  @override
  String get aboutRemitaPayments => 'About Remita Payments';

  @override
  String get account => 'Account';

  @override
  String accountAccountnumber(Object accountNumber) {
    return 'Account: $accountNumber';
  }

  @override
  String get accountCreated => 'Account Created!';

  @override
  String get accountCreatedAndVerified =>
      'Your account has been successfully created and verified';

  @override
  String get accountDetails => 'Account Details';

  @override
  String get accountDetailsCopied => 'Account details copied';

  @override
  String get accountLimits => 'Account Limits';

  @override
  String get accountLinked => 'Account Linked!';

  @override
  String get accountName => 'Account Name';

  @override
  String accountNoPrefix(Object number) {
    return 'Account No. $number';
  }

  @override
  String get accountNumber => 'Account Number';

  @override
  String get accountNumberCopied => 'Account number copied';

  @override
  String get accountNumberRequired => 'Account number is required';

  @override
  String get accountTiers => 'Account Tiers';

  @override
  String get accountUnderReview => 'Account Under Review';

  @override
  String accountnumberBank(Object accountNumber, Object bank) {
    return '$accountNumber • $bank';
  }

  @override
  String get active => 'Active';

  @override
  String get addMoney => 'Add Money';

  @override
  String get addMoneyDesc => 'Top up wallet';

  @override
  String get addMoneyToWallet => 'Add Money to Wallet';

  @override
  String get address => 'Address';

  @override
  String get affordableIntercityTrips => 'Affordable intercity trips';

  @override
  String agencyDescription(Object agency, Object description) {
    return '$agency · $description';
  }

  @override
  String get agreeToTerms =>
      'By continuing, you agree to our Terms of Service and Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get aidAndDonations => 'Aid & donations';

  @override
  String get airtime => 'Airtime';

  @override
  String get airtimeAndDataBundles => 'Airtime & data bundles';

  @override
  String get airtimeDesc => 'Top up phone';

  @override
  String get airtimePurchase => 'Airtime Purchase';

  @override
  String get airtimeToCash => 'Airtime to Cash';

  @override
  String get airtimeToCashDesc => 'Convert airtime';

  @override
  String get allDone => 'All Done!';

  @override
  String get allNetworks => 'All networks';

  @override
  String get allRequirementsCompleted => 'All requirements completed';

  @override
  String get alreadyBankWithRima => 'Already bank with Rima?';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get amount => 'Amount';

  @override
  String amount2(Object amount) {
    return '₦$amount';
  }

  @override
  String get amountRequired => 'Amount is required';

  @override
  String amountcontrollerAirtime(Object _amountController) {
    return '₦$_amountController airtime';
  }

  @override
  String get anOtpWillBeSentTo =>
      'An OTP will be sent to your registered phone number to reset your transaction PIN.';

  @override
  String get applyForLoan => 'Apply for Loan';

  @override
  String get applyNow => 'Apply Now';

  @override
  String get approvePaymentsWithoutTypingYourPin =>
      'Approve payments without typing your PIN';

  @override
  String get approxValueOf85gOfGold =>
      ' (approx. value of 85g of gold). Zakat rate: 2.5%.';

  @override
  String get areYouAPoliticallyExposedPerson =>
      'Are you a Politically Exposed Person?';

  @override
  String get areYouAPoliticallyExposedPerson2 =>
      'Are you a Politically Exposed Person or a family member/close associate of a PEP?';

  @override
  String get areYouSureYouWantTo =>
      'Are you sure you want to log out of your RimaPay account?';

  @override
  String get areYouSureYouWantTo2 =>
      'Are you sure you want to logout from your RimaPay account?';

  @override
  String get authenticating => 'Authenticating...';

  @override
  String get authorizedAndNregulatedBy => 'AUTHORIZED AND\nREGULATED BY';

  @override
  String get autoRollover => 'Auto-Rollover';

  @override
  String get automaticallyRenewAtMaturity => 'Automatically renew at maturity';

  @override
  String get available => 'Available';

  @override
  String get availableBalance => 'Available Balance';

  @override
  String get availableEvents => 'Available Events';

  @override
  String get axaGroupSubsidiaryInNigeria => 'AXA Group subsidiary in Nigeria';

  @override
  String get back => 'Back';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get backToSignIn => 'Back to Sign In';

  @override
  String get balance20000Per50000 => '₦50,000 balance • ₦20,000 per txn';

  @override
  String get balanceCap => 'Balance Cap';

  @override
  String get balanceCap300000 => 'Balance cap: ₦300,000';

  @override
  String get balanceCap5000000After =>
      'Balance cap: ₦5,000,000 (after approval)';

  @override
  String get bank => 'Bank';

  @override
  String get bankAccount => 'Bank Account';

  @override
  String get bankDeposit => 'Bank Deposit';

  @override
  String get bankDepositLabel => 'Bank deposit';

  @override
  String get bankName => 'Bank Name';

  @override
  String get bankTransfer => 'Bank Transfer';

  @override
  String get beneficiarySaved => 'Beneficiary saved successfully';

  @override
  String get betting => 'Betting';

  @override
  String get bettingDesc => 'Sports & lottery';

  @override
  String get billPaidSuccessfully => 'Bill Paid Successfully';

  @override
  String get biometricAuth => 'Biometric Authentication';

  @override
  String get biometricForTransactions => 'Biometric for Transactions';

  @override
  String get biometricLogin => 'Biometric Login';

  @override
  String get biometrics => 'Biometrics';

  @override
  String get blockRequestNew => 'Block & Request New';

  @override
  String get bookFlights => 'Book flights';

  @override
  String get bookFlights2 => 'Book Flights';

  @override
  String get bookInterCityTravel => 'Book inter-city travel';

  @override
  String get builtWithInNigeria => 'Built with ❤️ in Nigeria';

  @override
  String get bulkTransfer => 'Bulk Transfer';

  @override
  String get busTickets => 'Bus tickets';

  @override
  String get busTickets2 => 'Bus Tickets';

  @override
  String get businessAccount => 'Business Account';

  @override
  String get businessAnalytics => 'Business Analytics';

  @override
  String get businessBalance => 'Business Balance';

  @override
  String get businessPremisesPhoto => 'Business Premises Photo';

  @override
  String get businessServices => 'Business Services';

  @override
  String get buyAirtimeAndDataBundles => 'Buy airtime and data bundles';

  @override
  String get buyNow => 'Buy Now';

  @override
  String get bvn => 'BVN';

  @override
  String bvnGetbvnlabel(Object _getBvnLabel) {
    return 'BVN $_getBvnLabel';
  }

  @override
  String get bvnVerification => 'BVN Verification';

  @override
  String get ca => 'CA';

  @override
  String get cableProviders => 'DStv, GOtv, etc.';

  @override
  String get cableTV => 'Cable TV';

  @override
  String get cableTVDesc => 'Subscriptions';

  @override
  String get calculateAndPayYourZakat => 'Calculate and pay your Zakat';

  @override
  String get callOrChatWithUs => 'Call or chat with us';

  @override
  String get callUs => 'Call Us';

  @override
  String get cameraPreviewWillAppearHere => 'Camera preview will appear here';

  @override
  String get canNowUseDevice =>
      'You can now use this device to access your account.';

  @override
  String get cancel => 'Cancel';

  @override
  String get candidateRegistrationNumber => 'Candidate / Registration Number';

  @override
  String get captureSelfie => 'Capture Selfie';

  @override
  String cardFeeOfFeeWillBe(Object fee, Object deliveryDays) {
    return 'Card fee of $fee will be deducted from your account. Delivery in $deliveryDays working days.';
  }

  @override
  String get cardPayment => 'Card payment';

  @override
  String get cardRequestSubmittedSuccessfully =>
      'Card request submitted successfully!';

  @override
  String get cardSchemes => 'Visa, Mastercard, Verve';

  @override
  String get cards => 'Cards';

  @override
  String get cardsComingSoon => 'Cards coming soon';

  @override
  String get cashbackEarned => 'Cashback Earned';

  @override
  String get cbnLicensed => 'CBN licensed and regulated';

  @override
  String get cbnLicensedPensionFundAdministrator =>
      'CBN licensed pension fund administrator';

  @override
  String get cbnRegulatedTransactionLimits =>
      'CBN-regulated transaction limits';

  @override
  String get changeBiometric => 'Change Biometric';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get changeLanguageOneTap => 'Change your app language with one tap';

  @override
  String get changeLoginPin => 'Change Login PIN';

  @override
  String get changePassword => 'Change Password';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get changePin => 'Change PIN';

  @override
  String get changeTransactionPin => 'Change Transaction PIN';

  @override
  String get chooseANew4DigitPin => 'Choose a new 4-digit PIN';

  @override
  String get chooseAccountType =>
      'Choose the account type that fits your needs';

  @override
  String get chooseDataPlan => 'Choose Data Plan';

  @override
  String get chooseNetwork => 'Choose Network';

  @override
  String get choosePaymentMethod => 'Choose Payment Method';

  @override
  String get chooseProvider => 'Choose Provider';

  @override
  String get chooseTransportOperator => 'Choose Transport Operator';

  @override
  String get city => 'City';

  @override
  String get close => 'Close';

  @override
  String get codeSentToYourRegisteredPhone =>
      'Code sent to your registered phone number';

  @override
  String get comfortClassOnWheels => 'Comfort & class on wheels';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get comingSoon2 => 'Coming soon';

  @override
  String comingSoonFeature(Object label) {
    return '$label is coming soon!';
  }

  @override
  String get completeLowerTiersFirst => 'Complete lower tiers first';

  @override
  String get completeProfile => 'Complete Profile';

  @override
  String get completeRequiredDocumentsToActivateYour =>
      'Complete required documents to activate your account';

  @override
  String get completeYourProfile => 'Complete Your Profile';

  @override
  String get concertsShowsExperiences => 'Concerts, shows & experiences';

  @override
  String get confirm => 'Confirm';

  @override
  String confirmAndPay(Object amount) {
    return 'Confirm & Pay $amount';
  }

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get confirmPin => 'Confirm PIN';

  @override
  String get confirmRequest => 'Confirm Request';

  @override
  String get confirmTransaction => 'Confirm Transaction';

  @override
  String get confirmYourEmail => 'Confirm your email';

  @override
  String get confirmYourIdentity => 'Confirm Your Identity';

  @override
  String get confirmYourPin => 'Confirm your PIN';

  @override
  String get congratulations => 'Congratulations!';

  @override
  String get contacts => 'Contacts';

  @override
  String get continueArrow => 'Continue →';

  @override
  String get continueLabel => 'Continue';

  @override
  String get continueToAccount => 'Continue to Account';

  @override
  String get contributionType => 'Contribution Type';

  @override
  String get conversionRate500Airtime40080 =>
      '80% conversion rate · ₦500 airtime = ₦400 cash';

  @override
  String get convertAirtimeToWalletBalance =>
      'Convert airtime to wallet balance';

  @override
  String convertedamount(Object _convertedAmount) {
    return '₦$_convertedAmount';
  }

  @override
  String get convertsTo => 'converts to';

  @override
  String get cooperativeName => 'Nigerian Unity Cooperative';

  @override
  String get copyAll => 'Copy All';

  @override
  String get copyAllDetails => 'Copy All Details';

  @override
  String get corporateAccount => 'Corporate Account';

  @override
  String get corporateAccountDesc => 'For businesses and organizations';

  @override
  String get couldnTCreateTheReceiptPlease =>
      'Couldn\'t create the receipt. Please try again.';

  @override
  String get couldnTLoadTransactions => 'Couldn\'t load transactions';

  @override
  String get createAPin => 'Create a PIN';

  @override
  String get createAccount => 'Create Account';

  @override
  String get createInvoice => 'Create Invoice';

  @override
  String get createPassword => 'Create Password';

  @override
  String get createPasswordToSecure =>
      'Create a password to secure your account';

  @override
  String get createPin => 'Create PIN';

  @override
  String get createTransactionPin => 'Create Transaction PIN';

  @override
  String get createYourAccount => 'Create Your Account';

  @override
  String get currentAccount => 'Current Account';

  @override
  String get currentPlan => 'Current Plan';

  @override
  String get currentTier => 'Current Tier';

  @override
  String get currentTier2 => 'CURRENT TIER';

  @override
  String currentidxLength(Object currentIdx, Object length) {
    return '$currentIdx/$length';
  }

  @override
  String currentidxTotalsteps(Object currentIdx, Object _totalSteps) {
    return '$currentIdx/$_totalSteps';
  }

  @override
  String get customerCare => 'Customer Care';

  @override
  String get customerNumber => 'Customer Number';

  @override
  String get daily => 'Daily';

  @override
  String dailyLimit(Object amount) {
    return 'Daily limit: $amount';
  }

  @override
  String get dailyLimitUsage => 'Daily Limit Usage';

  @override
  String get dailyTransactionLimit => 'Daily Transaction Limit';

  @override
  String get dailyTransfers100000 => 'Daily transfers: ₦100,000';

  @override
  String get dailyTransfers1000000 => 'Daily transfers: ₦1,000,000';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get data => 'Data';

  @override
  String get dataBundle => 'Data Bundle';

  @override
  String get dataBundles => 'Data bundles';

  @override
  String get dataDesc => 'Buy plans';

  @override
  String get dataPurchase => 'Data Purchase';

  @override
  String get date => 'Date';

  @override
  String get dateAndTime => 'Date & Time';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get dateOfBirth2 => 'DATE OF BIRTH';

  @override
  String dayMonthYear(Object day, Object month, Object year) {
    return '$day/$month/$year';
  }

  @override
  String get days30 => '30 Days';

  @override
  String get days60 => '60 Days';

  @override
  String get days90 => '90 Days';

  @override
  String get debitCard => 'Debit Card';

  @override
  String get debitCreditCard => 'Debit / Credit Card';

  @override
  String get dedicatedAccountManager => 'Dedicated account manager';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccount2 => 'Delete Account?';

  @override
  String deliveryDeliverydaysDays(Object deliveryDays) {
    return 'Delivery: $deliveryDays days';
  }

  @override
  String get departure => 'Departure';

  @override
  String get depositCashAtBranch => 'Deposit cash at any bank branch';

  @override
  String get description => 'Description';

  @override
  String get destination => 'Destination';

  @override
  String get deviceLinkedPleaseLogIn =>
      'Device linked successfully. Please log in.';

  @override
  String get deviceLinkedSuccessfully => 'Device Linked Successfully';

  @override
  String get dialCodeFromPhone => 'Dial a code from your phone';

  @override
  String get didnTReceiveCode => 'Didn\'t receive code? ';

  @override
  String get didnTReceiveIt => 'Didn\'t receive it? ';

  @override
  String get directorsIdCards => 'Directors ID Cards';

  @override
  String get discoPayments => 'DISCO payments';

  @override
  String displaynameDisplayacct(Object displayName, Object displayAcct) {
    return '$displayName · $displayAcct';
  }

  @override
  String get dispute => 'Dispute';

  @override
  String get disputeSubmitted =>
      'Dispute submitted. Our team will review it shortly.';

  @override
  String get documentType => 'Document Type';

  @override
  String get documentsSubmitted => 'Documents Submitted!';

  @override
  String get domesticFlightsAtBestPrices => 'Domestic flights at best prices';

  @override
  String get donateApply => 'Donate / Apply';

  @override
  String get done => 'Done';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get downloadPdfReceipt => 'Download PDF Receipt';

  @override
  String get downloadReceipt => 'Download Receipt';

  @override
  String get driverSLicense => 'Driver\'s License';

  @override
  String get earnUpTo13PerAnnum => 'Earn up to 13% per annum';

  @override
  String get edit => 'Edit';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get education => 'Education';

  @override
  String get educationDesc => 'School fees & more';

  @override
  String get electricity => 'Electricity';

  @override
  String get electricityDesc => 'Pay bills';

  @override
  String get email => 'Email';

  @override
  String get emailAddress => 'EMAIL ADDRESS';

  @override
  String get emailNotifications => 'Email Notifications';

  @override
  String get emailOrPhone => 'Email or Phone';

  @override
  String get emailVerified => 'Email verified!';

  @override
  String get ensureGoodLighting => 'Ensure good lighting';

  @override
  String get enterAmount => 'Enter Amount';

  @override
  String get enterDescription => 'Enter description (optional)';

  @override
  String get enterEmail => 'Enter Email';

  @override
  String get enterLinkedPhone =>
      'Enter the phone number linked to your RimaPay account.';

  @override
  String get enterNickname => 'Enter nickname';

  @override
  String get enterOtp => 'Enter OTP';

  @override
  String get enterOtpCode => 'Enter OTP code';

  @override
  String get enterOtpSentToYourPhone => 'Enter OTP sent to your phone';

  @override
  String get enterPassword => 'Enter Password';

  @override
  String get enterPin => 'Enter PIN';

  @override
  String get enterResetNcode => 'Enter reset\ncode';

  @override
  String get enterRrn => 'Enter RRN';

  @override
  String get enterTheCodeSentToYour =>
      'Enter the code sent to your registered phone number.';

  @override
  String get enterTheEmailOrPhoneNumber =>
      'Enter the email or phone number on your account and we\'ll send a reset code.';

  @override
  String get enterTheOtp => 'Enter the OTP';

  @override
  String get enterTheVerificationTokenSentTo =>
      'Enter the verification token sent to your email address to activate your account.';

  @override
  String get enterTransactionPin => 'Enter Transaction PIN';

  @override
  String get enterValidTenDigitPhone => 'Enter a valid 10-digit phone number';

  @override
  String get enterVerificationCode => 'Enter verification code';

  @override
  String get enterVerificationCode2 => 'Enter Verification Code';

  @override
  String get enterYour4DigitPin => 'Enter your 4-digit PIN';

  @override
  String get enterYour4DigitPinTo =>
      'Enter your 4-digit PIN to authorize this transaction';

  @override
  String get enterYourBusinessEmailAddress =>
      'Enter your business email address';

  @override
  String get enterYourDetailsToGetStarted =>
      'Enter your details to get started';

  @override
  String enterYourRrnForS(Object s) {
    return 'Enter your RRN for $s';
  }

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String errorPickingFileE(Object e) {
    return 'Error picking file: $e';
  }

  @override
  String errorPickingImageE(Object e) {
    return 'Error picking image: $e';
  }

  @override
  String get eventTickets => 'Event Tickets';

  @override
  String get eventTicketsDesc => 'Movies & concerts';

  @override
  String get events => 'Events';

  @override
  String get examBodies => 'WAEC, JAMB, NECO';

  @override
  String get examBody => 'Exam Body';

  @override
  String get examType => 'Exam Type';

  @override
  String expiresAtOtpexpiresat(Object otpExpiresAt) {
    return 'Expires at $otpExpiresAt';
  }

  @override
  String get faceVerification => 'Face Verification';

  @override
  String get faceVerifiedSuccessfully => 'Face verified successfully!';

  @override
  String get failed => 'Failed';

  @override
  String get faqsAndSupport => 'FAQs and customer support';

  @override
  String get fee => 'Fee';

  @override
  String get feeApplies => 'Fee applies';

  @override
  String feeFee(Object fee) {
    return 'Fee: $fee';
  }

  @override
  String get filterTransactions => 'Filter Transactions';

  @override
  String get finish => 'Finish';

  @override
  String get firstBankCustodian => 'First Bank Custodian';

  @override
  String get firstName => 'First Name';

  @override
  String get fixedDeposit => 'Fixed Deposit';

  @override
  String get fixedFee => 'Fixed Fee';

  @override
  String fixedamount(Object fixedAmount) {
    return '₦$fixedAmount';
  }

  @override
  String fixedamount2(Object _fixedAmount) {
    return '₦$_fixedAmount';
  }

  @override
  String get flights => 'Flights';

  @override
  String forgotIdtype(Object _idType) {
    return 'Forgot $_idType?';
  }

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get forgotPinResetHere => 'Forgot your PIN? Reset it here';

  @override
  String get freeInstant => 'Free · Instant';

  @override
  String get freeNoInternet => 'Free · No internet';

  @override
  String get freeOneToThreeHours => 'Free · 1–3 hours';

  @override
  String get frequentBeneficiaries => 'Frequent Beneficiaries';

  @override
  String get from => 'From';

  @override
  String get fullAddress => 'Full Address';

  @override
  String get fullName => 'Full Name';

  @override
  String get fundWallet => 'Fund Wallet';

  @override
  String get fundYourAccount => 'Fund your account';

  @override
  String get fundYourWallet => 'Fund your RimaPay wallet';

  @override
  String get fundsReflectInstantlyAfterTransfer =>
      'Funds reflect instantly after transfer';

  @override
  String get gender => 'Gender';

  @override
  String get gender2 => 'GENDER';

  @override
  String get generatePaymentLinks => 'Generate payment links';

  @override
  String get generateProfessionalInvoices => 'Generate professional invoices';

  @override
  String get getAlertsForTransactions => 'Get alerts for transactions';

  @override
  String get getLoansToday => 'Get Loans Today';

  @override
  String get getStarted => 'Get Started';

  @override
  String get go => 'Go';

  @override
  String get goHome => 'Go Home';

  @override
  String get goToDashboard => 'Go to Dashboard';

  @override
  String get goToHome => 'Go to Home';

  @override
  String get goodAfternoon => 'Good afternoon ✨';

  @override
  String get goodEvening => 'Good evening ✨';

  @override
  String get goodMorning => 'Good morning ✨';

  @override
  String get goodMorning2 => 'Good morning';

  @override
  String get gotIt => 'Got it';

  @override
  String get govPayments => 'Gov. Payments';

  @override
  String get government => 'Government';

  @override
  String get governmentDesc => 'Tax & permits';

  @override
  String get governmentId => 'Government ID';

  @override
  String get governmentIdDocument => 'Government ID Document';

  @override
  String get governmentInstitutionalPayments =>
      'Government & institutional payments';

  @override
  String get governmentIssuedId => 'Government-Issued ID';

  @override
  String get governmentService => 'Government Service';

  @override
  String get governmentServices => 'Government Services';

  @override
  String get govtPayments => 'Govt. payments';

  @override
  String get grants => 'Grants';

  @override
  String get grantsDonations => 'Grants & Donations';

  @override
  String get great => 'Great!';

  @override
  String get greetingAfternoon => 'Good Afternoon';

  @override
  String get greetingEvening => 'Good Evening';

  @override
  String get greetingMorning => 'Good Morning';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get hideLabel => 'Hide';

  @override
  String get holdOnAMoment => 'Hold on a moment ...';

  @override
  String get holdOnAMomentThisCan =>
      'Hold on a moment — this can take a few seconds.\nPlease don\'t close or refresh the page.';

  @override
  String get holdOnAMomentU2014This =>
      'Hold on a moment — this can take a few seconds.\nPlease don\'t close or refresh the page.';

  @override
  String get home => 'Home';

  @override
  String get iVeSentTheMoney => 'I\'ve Sent the Money';

  @override
  String get idVerification => 'ID Verification';

  @override
  String get instantTransfersToAnyBank => 'Instant transfers to any bank';

  @override
  String get institution => 'Institution';

  @override
  String insufficientBalanceIs(Object balance) {
    return 'Insufficient balance. Your wallet balance is $balance.';
  }

  @override
  String get insufficientFunds => 'Insufficient funds';

  @override
  String get insuredByNdic => 'Insured by NDIC';

  @override
  String get internationalPassport => 'International Passport';

  @override
  String get internet => 'Internet';

  @override
  String get internetProviders => 'Spectranet, Smile';

  @override
  String get internetServices => 'Internet Services';

  @override
  String get invalidAccountNumber => 'Invalid account number';

  @override
  String get invalidAmount => 'Invalid amount';

  @override
  String get invalidPhoneNumber => 'Invalid phone number';

  @override
  String get invalidPin => 'Invalid PIN. Please try again.';

  @override
  String get invoiceInv2024001 => 'Invoice #INV-2024-001';

  @override
  String itemfeeFee(Object itemFee) {
    return '+₦$itemFee fee';
  }

  @override
  String get kycVerification => 'KYC Verification';

  @override
  String labelCopied(String label) {
    return '$label copied';
  }

  @override
  String get language => 'Language';

  @override
  String get languageChanged => 'Language updated';

  @override
  String get largestPfaInNigeriaByAum => 'Largest PFA in Nigeria by AUM';

  @override
  String get lastName => 'Last Name';

  @override
  String get lastUsed => 'Last used';

  @override
  String get leadwayGroupPensionArm => 'Leadway Group pension arm';

  @override
  String length(Object length) {
    return '$length';
  }

  @override
  String lengthFlightsFoundCodeCode2(Object length, Object code, Object code2) {
    return '$length flights found · $code → $code2';
  }

  @override
  String lengthLength2(Object length, Object length2) {
    return '$length/$length2';
  }

  @override
  String get lga => 'LGA';

  @override
  String get licensedByCbn => 'Licensed by CBN';

  @override
  String get licensedByPencom => 'Licensed by PenCom';

  @override
  String get licensedByTheCbn => 'Licensed by the CBN';

  @override
  String get limitsAreSetInAccordanceWith =>
      'Limits are set in accordance with CBN regulations for microfinance banks. Upgrade your account tier to increase your limits.';

  @override
  String get linkAccount => 'Link Account';

  @override
  String get linkExistingAccount => 'Link existing account';

  @override
  String get linkExistingAccountTitle => 'Link Existing Account';

  @override
  String get linkThisDevice => 'Link this device';

  @override
  String get linkYourDevice => 'Link Your Device';

  @override
  String get linkedToCooperative => 'Linked to: Nigerian Unity Cooperative';

  @override
  String get loadingPaymentDetails => 'Loading payment details…';

  @override
  String get loadingPlans => 'Loading plans…';

  @override
  String get loadingProviders => 'Loading providers…';

  @override
  String get loanComingSoon => 'Loan application coming soon!';

  @override
  String loanPitch(Object amount) {
    return 'Get up to $amount at low interest. Quick approval.';
  }

  @override
  String get loanServicesAreNowAvailableIn =>
      'Loan services are now available in your RimaPay app. Apply for instant loans up to ₦500,000';

  @override
  String get loans => 'Loans';

  @override
  String get loansDesc => 'Quick approval';

  @override
  String get logOut => 'Log Out';

  @override
  String get logOut2 => 'Log Out?';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirmation => 'Logout Confirmation';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get markAsFavorite => 'Mark as Favorite';

  @override
  String get markRead => 'Mark read';

  @override
  String get max10TicketsPerOrder => 'Max 10 tickets per order';

  @override
  String get max4PerBooking => 'Max 4 per booking';

  @override
  String get meterNumber => 'Meter Number';

  @override
  String methodComingSoon(Object method) {
    return '$method coming soon';
  }

  @override
  String get min50Max50000 => 'Min: ₦50, Max: ₦50,000';

  @override
  String get minEightCharacters => 'Min 8 characters';

  @override
  String minMaxAmount(Object min, Object max) {
    return 'Min: $min, Max: $max';
  }

  @override
  String get minimum10000 => 'Minimum: ₦10,000';

  @override
  String minimumAmount(Object amount) {
    return 'Minimum amount is $amount';
  }

  @override
  String get minimumTransfer100 => 'Minimum transfer: ₦100';

  @override
  String get moneyOut => 'Money Out';

  @override
  String get moneyIn => 'Money In';

  @override
  String get mobileTopUp => 'Mobile Top-Up';

  @override
  String get modernFleetNationwide => 'Modern fleet nationwide';

  @override
  String get monFri8am8pmNsat9am => 'Mon – Fri: 8am – 8pm\nSat: 9am – 5pm';

  @override
  String get moneyReceived => 'Money Received';

  @override
  String get monthly => 'Monthly';

  @override
  String get monthlySubscription => 'Monthly subscription';

  @override
  String get monthlyTransactionLimit => 'Monthly Transaction Limit';

  @override
  String get months6 => '6 Months';

  @override
  String get more => 'More';

  @override
  String get moreInfo => 'More Info';

  @override
  String get moreServices => 'More Services';

  @override
  String get moreServicesDesc => 'All bill services';

  @override
  String get multipleTransfersAtOnce => 'Multiple transfers at once';

  @override
  String get mustBeAtLeast8Characters =>
      'Must be at least 8 characters with upper, lower, number & special char';

  @override
  String get myCard => 'My Card';

  @override
  String get myNumber => 'My Number';

  @override
  String get myToDos => 'My To-dos';

  @override
  String get needALoan => 'Need a Loan?';

  @override
  String get needTransactionPinToSend =>
      'You need to create a transaction PIN before you can send money.';

  @override
  String get network => 'Network';

  @override
  String get networkError => 'Network error. Please try again.';

  @override
  String get newDeviceLoginDetectedFromLagos =>
      'New device login detected from Lagos, Nigeria. If this wasn\'t you, please secure your account.';

  @override
  String get newFeatureAvailable => 'New Feature Available';

  @override
  String get newLabel => 'NEW';

  @override
  String get newPassword => 'New Password';

  @override
  String get newPhone => 'New phone?';

  @override
  String get newToRimaPay => 'New to RimaPay?';

  @override
  String get next => 'Next';

  @override
  String get nicknameOptional => 'Nickname (Optional)';

  @override
  String get nin => 'NIN';

  @override
  String ninGetninlabel(Object _getNinLabel) {
    return 'NIN $_getNinLabel';
  }

  @override
  String get ninSlip => 'NIN Slip';

  @override
  String get nisabThreshold => 'Nisab threshold: ';

  @override
  String get noPlansAvailable => 'No plans available';

  @override
  String get noPlansAvailableRetry => 'No plans available. Tap to retry.';

  @override
  String get noProvidersAvailable =>
      'No providers available right now. Tap to retry.';

  @override
  String get noTransactionsYet => 'No transactions yet';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get notifications => 'Notifications';

  @override
  String number(Object number) {
    return '$number...';
  }

  @override
  String get numberOfPassengers => 'Number of Passengers';

  @override
  String get numberOfTickets => 'Number of Tickets';

  @override
  String get openAnNaccount => 'Open an\nAccount';

  @override
  String get openUnderbankedAccount => 'Open Underbanked Account?';

  @override
  String get optional => 'Optional';

  @override
  String get or => 'or';

  @override
  String get otpSentToYourRegisteredNumber =>
      'OTP sent to your registered number';

  @override
  String get pageNotFound => 'Page Not Found';

  @override
  String get partOfFidelityBankGroup => 'Part of Fidelity Bank Group';

  @override
  String get passengers => 'Passengers';

  @override
  String passengers2(Object _passengers) {
    return '$_passengers';
  }

  @override
  String get password => 'Password';

  @override
  String get passwordChanged => 'Password Changed!';

  @override
  String get passwordChangedSuccessfully => 'Password Changed Successfully';

  @override
  String get passwordRequirements =>
      'Min 8 chars with uppercase, lowercase & number';

  @override
  String get passwordReset => 'Password reset!';

  @override
  String get payBills => 'Pay Bills';

  @override
  String get payBillsManageServices => 'Pay bills & manage services';

  @override
  String get payCableTvSubscriptions => 'Pay cable TV subscriptions';

  @override
  String get payElectricityBills => 'Pay electricity bills';

  @override
  String get payNow => 'Pay Now';

  @override
  String get payWithBiometrics => 'Pay with Biometrics';

  @override
  String payZakatZakatdue(Object _zakatDue) {
    return 'Pay Zakat ($_zakatDue)';
  }

  @override
  String get paymentAmount => 'Payment Amount';

  @override
  String get paymentCompleted => 'Payment Completed';

  @override
  String get paymentSuccessful => 'Payment Successful';

  @override
  String get paymentSuccessfulCelebrate => 'Payment Successful! 🎉';

  @override
  String get paymentsAreForwardedDirectlyToThe =>
      'Payments are forwarded directly to the relevant government agency';

  @override
  String get payroll => 'Payroll';

  @override
  String get pencomRegulatedContributions => 'PenCom regulated contributions';

  @override
  String get pending => 'Pending';

  @override
  String get pension => 'Pension';

  @override
  String get pensionDesc => 'Voluntary contributions';

  @override
  String get pensionFundAdministrator => 'Pension Fund Administrator';

  @override
  String get pepDeclaration => 'PEP Declaration';

  @override
  String get perDay => 'Per Day';

  @override
  String get perPerson => '/person';

  @override
  String get perTicket => '/ticket';

  @override
  String percent(Object percent) {
    return '$percent%';
  }

  @override
  String get personalAccount => 'Personal Account';

  @override
  String get personalAccountDesc =>
      'For individuals — send, receive & pay bills';

  @override
  String get phone => 'Phone';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneNumber2 => 'PHONE NUMBER';

  @override
  String get phoneTransfer => 'Phone Transfer';

  @override
  String get pinChanged => 'PIN changed!';

  @override
  String get pinChangedSuccessfully => 'PIN Changed Successfully';

  @override
  String get pinFourToEightDigits => 'PIN (4-8 digits)';

  @override
  String get pinReset => 'PIN reset!';

  @override
  String get placeFixedDeposit => 'Place Fixed Deposit';

  @override
  String get plan => 'Plan';

  @override
  String planBlurb(Object data, Object price, Object validity) {
    return 'Get $data for $price. Valid for $validity';
  }

  @override
  String get planDuration => 'Plan Duration';

  @override
  String get pleaseEnterAComplete10Digit =>
      'Please enter a complete 10-digit phone number';

  @override
  String get pleaseEnterYourAddress => 'Please enter your address';

  @override
  String get pleaseEnterYourLga => 'Please enter your LGA';

  @override
  String get pleaseHoldStill => 'Please hold still';

  @override
  String get pleaseProvideYourOwnBvnNin =>
      'Please provide your own BVN/NIN to verify your account opening application';

  @override
  String get pleaseReEnterYourDetailsTo =>
      'Please re-enter your details to confirm';

  @override
  String get pleaseSelectAnOption => 'Please select an option';

  @override
  String get pleaseSelectOccupationAndIncome =>
      'Please select occupation and income';

  @override
  String get pleaseSelectYourState => 'Please select your state';

  @override
  String get pleaseWaitWhileWeProcessYour =>
      'Please wait while we process your data purchase...';

  @override
  String get popular => 'Popular';

  @override
  String get positionYourFaceInTheOval => 'Position your face in the oval';

  @override
  String get postpaid => 'Postpaid';

  @override
  String get preferences => 'Preferences';

  @override
  String get premiumInterstateTravel => 'Premium interstate travel';

  @override
  String get prepaid => 'Prepaid';

  @override
  String price(Object price) {
    return '₦$price';
  }

  @override
  String priceperseatSeat(Object pricePerSeat) {
    return '₦$pricePerSeat/seat';
  }

  @override
  String get priorityCustomerSupport => 'Priority customer support';

  @override
  String priorityPriority2(Object priority, Object priority2) {
    return '$priority$priority2';
  }

  @override
  String get privacy => 'Privacy';

  @override
  String get proceed => 'Proceed';

  @override
  String get proceedArrow => 'Proceed →';

  @override
  String get processedSecurelyBy => 'Transaction processed securely by RimaPay';

  @override
  String get processing => 'Processing...';

  @override
  String get processingPayment => 'Processing Payment';

  @override
  String get profile => 'Profile';

  @override
  String get profileCompleted => 'Profile Completed!';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get proofOfAddress => 'Proof of Address';

  @override
  String get protected => 'PROTECTED';

  @override
  String get provideDetailsOfYourSourceOf =>
      'Provide details of your source of income';

  @override
  String get provideEitherBvnOrNinOnly =>
      '• Provide either BVN OR NIN (only one required)\n• Complete OTP verification';

  @override
  String get provideYourBvnOrNinIf =>
      'Provide your BVN or NIN if you have one. This step is optional for underbanked accounts.';

  @override
  String providernamePackages(Object providerName) {
    return '$providerName Packages';
  }

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get qualityPensionManagement => 'Quality pension management';

  @override
  String quantity(Object _quantity) {
    return '$_quantity';
  }

  @override
  String get questionsContactSupportRimapayCom =>
      'Questions? Contact support@rimabank.ng';

  @override
  String get quickAccessFutureTransfers => 'Quick access for future transfers';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get quickApprovalProcess => 'Quick approval process';

  @override
  String get quickSelectAmount => 'Quick Select Amount';

  @override
  String get quickServices => 'Quick Services';

  @override
  String rate(Object rate) {
    return '$rate%';
  }

  @override
  String ratePA(Object rate) {
    return '$rate% p.a.';
  }

  @override
  String get reEnterPassword => 'Re-enter your password';

  @override
  String get reEnterYour4DigitPin => 'Re-enter your 4-digit PIN to confirm';

  @override
  String get receipt => 'Receipt';

  @override
  String get receiptCopiedToClipboard => 'Receipt copied to clipboard';

  @override
  String get receiptDownloaded => 'Receipt downloaded successfully';

  @override
  String get receiptGeneratedNote =>
      'This receipt was generated by the RimaPay app. Keep the Transaction ID for any enquiry.';

  @override
  String get receiptShared => 'Receipt shared successfully';

  @override
  String get recent => 'Recent';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get recentPurchases => 'Recent Purchases';

  @override
  String get recentRecipients => 'Recent Recipients';

  @override
  String get recentTransactions => 'Recent Transactions';

  @override
  String get recipient => 'Recipient';

  @override
  String get reference => 'Reference';

  @override
  String get referenceCopiedToClipboard => 'Reference copied to clipboard';

  @override
  String get registerDeviceToAccount => 'Register this device to your account';

  @override
  String get registeredNumberCanTBeChanged =>
      'Registered number — can\'t be changed. Others find you by this.';

  @override
  String get regulatedByPencomContributionsAreTax =>
      'Regulated by PenCom · Contributions are tax deductible';

  @override
  String get religiousPayment => 'Religious payment';

  @override
  String get remita => 'Remita';

  @override
  String get repeat => 'Repeat';

  @override
  String get repeatTransaction => 'Repeat Transaction';

  @override
  String get replaceCard => 'Replace card';

  @override
  String get requestAPhysicalDebitCard => 'Request a physical debit card';

  @override
  String get requestCard => 'Request Card';

  @override
  String requestFailedStatuscode(Object statusCode) {
    return 'Request failed ($statusCode).';
  }

  @override
  String get requestPayment => 'Request Payment';

  @override
  String requestSelectedcard(Object _selectedCard) {
    return 'Request $_selectedCard?';
  }

  @override
  String get resendCode => 'Resend Code';

  @override
  String get resendCode2 => 'Resend code';

  @override
  String resendCodeIn(Object seconds) {
    return 'Resend code in $seconds s';
  }

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String get resetCode => 'Reset Code';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get resetTransactionPin => 'Reset Transaction PIN';

  @override
  String get resetYourNpassword => 'Reset your\npassword';

  @override
  String get residentialAddress => 'Residential Address';

  @override
  String get retrieveYourPaymentDetailsUsingThe =>
      'Retrieve your payment details using the Remita Retrieval Reference';

  @override
  String get retry => 'Retry';

  @override
  String get returnDate => 'Return Date';

  @override
  String get returnLabel => 'Return';

  @override
  String get reviewSubmit => 'Review & Submit';

  @override
  String get reviewTheDocumentsYouUploadedBefore =>
      'Review the documents you uploaded before submitting for verification.';

  @override
  String get rimaMfb => 'RIMA MFB';

  @override
  String get rimapayAccountOrPhone => 'RimaPay Account / Phone';

  @override
  String rimapayAccountcontroller(Object _accountController) {
    return 'RimaPay · $_accountController';
  }

  @override
  String rimapayReceiptReference(Object reference) {
    return 'RimaPay Receipt $reference';
  }

  @override
  String get rimapayV210 => 'RimaPay v2.1.0';

  @override
  String get route => 'Route';

  @override
  String get rsaPin => 'RSA PIN';

  @override
  String get safeReliableJourneys => 'Safe & reliable journeys';

  @override
  String get save => 'Save';

  @override
  String get saveBeneficiary => 'Save Beneficiary';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get savedBeneficiaries => 'Saved Beneficiaries';

  @override
  String get scanQRCode => 'Scan QR Code';

  @override
  String get scanToTransfer => 'Scan QR code to transfer';

  @override
  String get scheduledMaintenanceOnSunday2am4am =>
      'Scheduled maintenance on Sunday 2AM - 4AM. Some services may be temporarily unavailable.';

  @override
  String get searchAddress => 'Search Address';

  @override
  String get searchBanks => 'Search banks…';

  @override
  String get searchByNameType => 'Search by name, type...';

  @override
  String get searchFlights => 'Search Flights';

  @override
  String get searchPlans => 'Search plans...';

  @override
  String get searchServices => 'Search services...';

  @override
  String seatCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seats',
      one: '1 seat',
    );
    return '$_temp0';
  }

  @override
  String get seatNumber => 'Seat Number';

  @override
  String get secureTransaction => 'Secure & encrypted transaction';

  @override
  String get secureTransaction2 => 'Secure Transaction';

  @override
  String get secureWithFourDigitPin => 'Secure your account with a 4-digit PIN';

  @override
  String get security => 'Security';

  @override
  String get security2 => 'SECURITY';

  @override
  String get securityAlert => 'Security Alert';

  @override
  String get securitySettings => 'Security Settings';

  @override
  String get seeAll => 'See All';

  @override
  String get selectAccount => 'Select Account';

  @override
  String get selectAllSourcesOfRevenueFor =>
      'Select all sources of revenue for your business';

  @override
  String get selectBank => 'Select Bank';

  @override
  String get selectBankFirst => 'Please select a bank first';

  @override
  String get selectExamBody => 'Select Exam Body';

  @override
  String get selectExamType => 'Select Exam Type';

  @override
  String get selectIdType => 'Select ID type';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get selectNetwork => 'Select Network';

  @override
  String get selectNetworkFirst => 'Select a network first';

  @override
  String get selectPensionFundAdministrator =>
      'Select Pension Fund Administrator';

  @override
  String get selectPlan => 'Select Plan';

  @override
  String get selectProvider => 'Select Provider';

  @override
  String get selectProviderFirst => 'Select a provider first';

  @override
  String get selectService => 'Select Service';

  @override
  String get selectState => 'Select State';

  @override
  String get selectTransferMethod => 'Please select a transfer method';

  @override
  String get selectWhatBestDescribesYou => 'Select what best describes you';

  @override
  String selectedPassengersPriceTotalprice(
      Object _passengers, Object price, Object _totalPrice) {
    return 'Selected · $_passengers × ₦$price = ₦$_totalPrice';
  }

  @override
  String selectedbankBankaccountcontroller(
      Object _selectedBank, Object _bankAccountController) {
    return '$_selectedBank · $_bankAccountController';
  }

  @override
  String get sendMoney => 'Send Money';

  @override
  String get sendMoneyDesc => 'To friends & family';

  @override
  String get sendMoneyFaster => 'Send Money Faster';

  @override
  String get sendOtp => 'Send OTP';

  @override
  String get sendResetCode => 'Send Reset Code';

  @override
  String get sendVerificationCode => 'Send Verification Code';

  @override
  String get sentCodeToPhone => 'We sent a code to your phone';

  @override
  String get service => 'Service';

  @override
  String serviceRequiresTier(Object tier) {
    return 'This service requires $tier tier or higher.';
  }

  @override
  String get serviceUnavailable => 'Service temporarily unavailable';

  @override
  String get services => 'Services';

  @override
  String get setA4DigitPinFor => 'Set a 4-digit PIN for transactions';

  @override
  String get setANew4DigitPin => 'Set a new 4-digit PIN';

  @override
  String get setPin => 'Set PIN';

  @override
  String get setUpA4DigitTransaction => 'Set up a 4-digit transaction PIN';

  @override
  String get settings => 'Settings';

  @override
  String get share => 'Share';

  @override
  String get shareCode => 'Share Code';

  @override
  String get shareReceipt => 'Share Receipt';

  @override
  String get shareTheseDetailsToReceiveMoney =>
      'Share these details to receive money';

  @override
  String get signIn => 'Sign In';

  @override
  String get signInToYourAccount => 'Sign in to your RimaPay account';

  @override
  String get signInWithFingerprintOrFace => 'Sign in with fingerprint or face';

  @override
  String get signOutOfAccount => 'Sign out of your account';

  @override
  String get signUp => 'Sign Up';

  @override
  String get slide1Description =>
      'Built by Nigerians, for Nigerians. Experience financial freedom rooted in our rich culture and unwavering spirit of excellence.';

  @override
  String get slide1Subtitle => 'Nigerian Heritage';

  @override
  String get slide1Title => 'We are Indigenous,\nOpen for Us';

  @override
  String get slide2Description =>
      'From corporate professionals to market entrepreneurs - financial freedom for all Nigerians, everywhere.';

  @override
  String get slide2Subtitle => 'Every Nigerian';

  @override
  String get slide2Title => 'RimaPay is\nfor Everyone';

  @override
  String get slide3Description =>
      'Tap, pay, done. Experience the future of payments with instant, secure, and intuitive transactions.';

  @override
  String get slide3Subtitle => 'Effortless Experience';

  @override
  String get slide3Title => 'Payments Made\nSeamless';

  @override
  String get smartCardIucNumber => 'Smart Card / IUC Number';

  @override
  String get smartCardNumber => 'Smart Card Number';

  @override
  String get smsNotifications => 'SMS Notifications';

  @override
  String get sourceOfIncome => 'Source of Income';

  @override
  String get spectranetSmileMore => 'Spectranet, Smile & more';

  @override
  String get staffSalaryPayments => 'Staff salary payments';

  @override
  String get startSending => 'Start Sending';

  @override
  String get state => 'State';

  @override
  String get stationeryPurchase => 'Stationery purchase';

  @override
  String get status => 'Status';

  @override
  String get submitForVerification => 'Submit for Verification';

  @override
  String get success => 'Success';

  @override
  String get successful => 'Successful';

  @override
  String get support => 'Support';

  @override
  String get supportACauseToday => 'Support a cause today';

  @override
  String get supportHours => 'Mon – Fri: 8am – 8pm\nSat: 9am – 5pm';

  @override
  String get switchLanguage => 'Switch to Hausa Language';

  @override
  String get switchLanguageAction => 'Switch to HA';

  @override
  String get switchToDarkTheme => 'Switch to dark theme';

  @override
  String get systemMaintenance => 'System Maintenance';

  @override
  String get takeAClearSelfieForIdentity =>
      'Take a clear selfie for identity verification.';

  @override
  String get takeAClearSelfieNoGlasses =>
      'Take a clear selfie — no glasses, good lighting, face centered.';

  @override
  String get takeAPhotoOfYourBusiness =>
      'Take a photo of your business location';

  @override
  String get takeASelfieToVerifyYour => 'Take a selfie to verify your identity';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get taxesAndFees => 'Taxes & fees';

  @override
  String get taxesLeviesOfficialPayments => 'Taxes, levies & official payments';

  @override
  String get tellUsAboutYourBusiness => 'Tell us about your business';

  @override
  String get tellUsAboutYourself => 'Tell us about yourself';

  @override
  String get thankYouForBankingWithRima =>
      'Thank you for banking with Rima MFB';

  @override
  String get thankYouForUsingRimapay => 'Thank you for using RimaPay';

  @override
  String get thePageYouAreLookingFor =>
      'The page you are looking for does not exist.';

  @override
  String get thisFeatureIsUnderDevelopmentNcheck =>
      'This feature is under development.\nCheck back soon!';

  @override
  String get thisWillPermanentlyDeleteYourAccount =>
      'This will permanently delete your account and all data. This action cannot be undone.';

  @override
  String ticketCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tickets',
      one: '1 ticket',
    );
    return '$_temp0';
  }

  @override
  String get ticketsAndConcerts => 'Tickets & concerts';

  @override
  String get tier1Requirements => 'Tier 1 Requirements';

  @override
  String get tier2IdentityVerification => 'Tier 2 · Identity Verification';

  @override
  String get tier2Requirements => 'Tier 2 Requirements';

  @override
  String get tier3Requirements => 'Tier 3 Requirements';

  @override
  String get tierBenefits => 'Tier Benefits';

  @override
  String tierIndex(Object index) {
    return 'Tier $index';
  }

  @override
  String get tierUpgrade => 'Tier Upgrade';

  @override
  String get time => 'Time';

  @override
  String get to => 'To';

  @override
  String get toOtherBanks => 'To Other Banks';

  @override
  String get toOtherBanksDesc => 'Send to any Nigerian bank account';

  @override
  String get toRimaPay => 'To RimaPay';

  @override
  String get toRimaPayDesc => 'Send to any RimaPay account instantly';

  @override
  String get today => 'Today';

  @override
  String get todaySIncome => 'Today\'s Income';

  @override
  String get todaySSpending => 'Today\'s Spending';

  @override
  String get topupSuccessful => 'Top-up Successful';

  @override
  String get total => 'Total';

  @override
  String get totalLimit => 'Total Limit';

  @override
  String totalSpent(Object total) {
    return '₦$total spent';
  }

  @override
  String get totalWealth => 'Total Wealth';

  @override
  String totalprice(Object _totalPrice) {
    return '₦$_totalPrice';
  }

  @override
  String get transaction => 'Transaction';

  @override
  String get transactionAmount => 'Transaction Amount';

  @override
  String get transactionDetails => 'Transaction Details';

  @override
  String get transactionFailed => 'Transaction failed';

  @override
  String get transactionHistory => 'Transaction History';

  @override
  String get transactionId => 'Transaction ID';

  @override
  String get transactionLimits => 'Transaction Limits';

  @override
  String get transactionPin => 'Transaction PIN';

  @override
  String transactionProcessedOk(Object type) {
    return 'Your $type has been processed successfully';
  }

  @override
  String get transactionReceipt => 'Transaction Receipt';

  @override
  String get transactionReference => 'Transaction Reference';

  @override
  String transactionStatusBody(Object type, Object status) {
    return 'Your $type transaction has been $status';
  }

  @override
  String transactionStatusTitle(Object status) {
    return 'Transaction $status';
  }

  @override
  String get transactionSuccessful => 'Transaction Successful';

  @override
  String get transactions => 'History';

  @override
  String get transfer => 'Transfer';

  @override
  String get transferFee => 'Transfer Fee';

  @override
  String get transferFromAnyBank => 'Transfer from any bank account';

  @override
  String get transferMoney => 'Transfer Money';

  @override
  String get transferSuccessful => 'Transfer Successful';

  @override
  String get transferSuccessfulCelebrate => 'Transfer Successful! 🎉';

  @override
  String get transferToBanksWallets => 'Transfer to banks & wallets';

  @override
  String get transferToContacts => 'Transfer to your contacts';

  @override
  String get transferToFundWallet => 'Transfer to fund your wallet';

  @override
  String get transferUsingPhone => 'Transfer using phone number';

  @override
  String get transfersAreAvailable247Including =>
      'Transfers are available 24/7 including weekends';

  @override
  String get transport => 'Transport';

  @override
  String get transportDesc => 'Bus & flight tickets';

  @override
  String get transportOperator => 'Transport Operator';

  @override
  String get travelDate => 'Travel Date';

  @override
  String get trustedPensionManagerSince2004 =>
      'Trusted pension manager since 2004';

  @override
  String get twoFactorAuth => 'Two-Factor Authentication';

  @override
  String get type => 'Type';

  @override
  String get underReview => 'Under Review';

  @override
  String get underbanked => 'Underbanked';

  @override
  String get underbankedAccount => 'Underbanked Account';

  @override
  String get underbankedDesc =>
      'Financial inclusion — micro-loans & savings groups';

  @override
  String get underbankingAccount => 'Underbanking Account';

  @override
  String get unlockHigherLimitsLong =>
      'Unlock higher limits, lower fees and more amazing features.';

  @override
  String get unlockHigherLimitsShort => 'Unlock higher limits & features';

  @override
  String get unlockMoreFeatures => 'Unlock more features and higher limits';

  @override
  String unreadcountUnread(Object unreadCount) {
    return '$unreadCount unread';
  }

  @override
  String get updateAccountPassword => 'Update your account password';

  @override
  String get updateLoginPin => 'Update your login PIN';

  @override
  String get updatePin => 'Update PIN';

  @override
  String get updateTransactionPin => 'Update your transaction PIN';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get upgradeAccount => 'Upgrade Account';

  @override
  String get upgradeAccountNow => 'Upgrade Now';

  @override
  String get upgradeSuccessful => 'Upgrade Successful!';

  @override
  String get upgradeTier => 'Upgrade Tier';

  @override
  String upgradeToInfo(Object info) {
    return 'Upgrade to $info';
  }

  @override
  String get upgradeToPremium => 'Upgrade to Premium';

  @override
  String get upgradeToStandard => 'Upgrade to Standard';

  @override
  String get upgradeToTier2 => 'Upgrade to Tier 2';

  @override
  String get upgradeToUnlock => 'Upgrade to Unlock';

  @override
  String get upgradeToUnlockHigherLimits => 'Upgrade to unlock higher limits';

  @override
  String upgradeToUnlockService(Object service) {
    return 'Upgrade to unlock $service';
  }

  @override
  String get upgradeYourAccount => 'Upgrade Your Account';

  @override
  String get uploadAClearPhotoOfYour =>
      '• Upload a clear photo of your government-issued ID\n• Provide address verification document';

  @override
  String get uploadAClearPhotoOrScan =>
      'Upload a clear photo or scan of your government-issued ID.';

  @override
  String get uploadADocumentShowingYourCurrent =>
      'Upload a document showing your current address, dated within the last 3 months.';

  @override
  String get uploadAddressProof => 'Upload address proof';

  @override
  String get uploadCacCertificate => 'Upload CAC Certificate';

  @override
  String get uploadDocument => 'Upload Document';

  @override
  String get uploadGovernmentIdPhoto => 'Upload government ID photo';

  @override
  String get uploadRecentUtilityBillForAddress =>
      'Upload recent utility bill for address verification';

  @override
  String get uploadValidIdCardsForAll =>
      'Upload valid ID cards for all directors';

  @override
  String get uploadYourCertificateOfIncorporation =>
      'Upload your Certificate of Incorporation';

  @override
  String get useAccountNumberToLink =>
      'Use your account number to link your existing RimaPay account.';

  @override
  String get useCurrentLocation => 'Use current location';

  @override
  String get useFaceId => 'Use Face ID';

  @override
  String get useFingerprint => 'Use Fingerprint';

  @override
  String get useFingerprintOrFaceId => 'Use fingerprint or Face ID';

  @override
  String get useYourRegisteredNameWhenTransferring =>
      'Use your registered name when transferring';

  @override
  String get userExampleCom => 'user@example.com';

  @override
  String get ussd => 'USSD';

  @override
  String get utilitiesServices => 'Utilities & services';

  @override
  String get utilityBill => 'Utility Bill';

  @override
  String get utilityBillBankStatementEtc =>
      'Utility bill, bank statement, etc.';

  @override
  String validForPeriod(Object period) {
    return 'Valid for $period';
  }

  @override
  String validForValidity(Object validity) {
    return 'Valid for $validity';
  }

  @override
  String get validateAccountFirst => 'Please validate account number first';

  @override
  String get verificationTypicallyTakes12Business =>
      'Verification typically takes 1–2 business days. You will be notified once complete.';

  @override
  String get verified => 'Verified';

  @override
  String get verify => 'Verify';

  @override
  String get verifyArrow => 'Verify →';

  @override
  String get verifyEmail => 'Verify Email';

  @override
  String get verifyExistingAccount =>
      'Verify your existing account to continue';

  @override
  String get verifyTransaction => 'Verify Transaction';

  @override
  String get verifyYourIdentityWithYourNin =>
      'Verify your identity with your NIN or BVN';

  @override
  String get verifyYourPhone => 'Verify Your Phone';

  @override
  String get verifying => 'Verifying...';

  @override
  String get verifyingYourFace => 'Verifying your face…';

  @override
  String get verifyingYourFacePlain => 'Verifying your face';

  @override
  String get viewAll => 'View all →';

  @override
  String get viewAll2 => 'View All';

  @override
  String get viewAllRecentPurchases => 'View All Recent Purchases';

  @override
  String get viewBusinessInsights => 'View business insights';

  @override
  String get viewTransactionLimits => 'View your transaction limits';

  @override
  String get voluntaryPension => 'Voluntary Pension';

  @override
  String get voterSCard => 'Voter\'s Card';

  @override
  String get waecJambNecoMore => 'WAEC, JAMB, NECO & more';

  @override
  String get walletBalance => 'Wallet Balance';

  @override
  String get walletTransfer => 'Wallet Transfer';

  @override
  String get weLlNotifyYouWhenFunds => 'We\'ll notify you when funds arrive';

  @override
  String get weLlSendAOneTime =>
      'We\'ll send a one-time code to confirm this change.';

  @override
  String get weLlSendAOneTime2 =>
      'We\'ll send a one-time code to your registered number to confirm the reset.';

  @override
  String weSentA6DigitCode(Object needsNin) {
    return 'We sent a 6-digit code to verify your $needsNin. Check your registered phone number.';
  }

  @override
  String weSentACodeTo234(Object _phoneDigits) {
    return 'We sent a code to +234 $_phoneDigits';
  }

  @override
  String get weekly => 'Weekly';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get welcomeCreateAccount => 'Create your account';

  @override
  String get welcomeHeadline => 'made for us\nby us';

  @override
  String get welcomeLogIn => 'Log in';

  @override
  String get welcomeNback => 'Welcome\nBack 👋';

  @override
  String get welcomeSignUp => 'Sign up';

  @override
  String get welcomeSubtitle =>
      'Safe, fast and reliable\nfinancial services\nbuilt for you.';

  @override
  String get welcomeToRimaPay => 'Welcome to RimaPay';

  @override
  String get welcomeToRimaPayCelebrate => 'Welcome to RimaPay! 🎉';

  @override
  String welcomeValidatedfirstname(Object validatedFirstName) {
    return 'Welcome, $validatedFirstName!';
  }

  @override
  String get welcomeWelcomeBack => 'Welcome back';

  @override
  String get wereHereToHelp => 'We\'re here to help you';

  @override
  String whatCopied(Object what) {
    return '$what copied';
  }

  @override
  String get whatIsYourPhoneNumber => 'What is your phone number?';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get whereDoYouLive => 'Where do you live?';

  @override
  String get whereIsYourBusinessLocated => 'Where is your business located?';

  @override
  String get whereToSendMoney => 'Where would you like to send money?';

  @override
  String get withoutBvnOrNinYourAccount =>
      'Without BVN or NIN, your account will have limited features:\n• ₦10,000 daily transaction limit\n• No international transfers\n• You can upgrade anytime by adding your BVN/NIN later';

  @override
  String get year1 => '1 Year';

  @override
  String get yearly => 'Yearly';

  @override
  String get yesContinue => 'Yes, Continue';

  @override
  String get youAreNowOnTheStandard =>
      'You are now on the Standard Tier.\nYour new limits are active immediately.';

  @override
  String get youCanReceiveTransfersUsingYour =>
      'You can receive transfers using your phone number or this account number';

  @override
  String get youEarned50CashbackFromYour =>
      'You earned ₦50 cashback from your electricity bill payment. Total cashback this month: ₦350';

  @override
  String get youHaveBeenVerified => 'You Have Been Verified!';

  @override
  String get youReAboutToOpenA =>
      'You\'re about to open a financial inclusion (underbanked) account. This account is designed for those without formal ID documents.';

  @override
  String get youReceived25000FromAdebayo =>
      'You received ₦25,000 from Adebayo Okafor with reference: Split dinner bill';

  @override
  String get yourAccountHasBeenCreatedSuccessfully =>
      'Your account has been created successfully.';

  @override
  String get yourAccountHasBeenSetUp =>
      'Your account has been set up successfully';

  @override
  String get yourAccountNumber => 'Your Account Number';

  @override
  String get yourAccountPasswordHasBeenUpdated =>
      'Your account password has been updated';

  @override
  String get yourAddressHasBeenSavedSuccessfully =>
      'Your address has been saved successfully.';

  @override
  String get yourAirtimePurchaseOf1000 =>
      'Your airtime purchase of ₦1,000 to 08012345678 was successful';

  @override
  String get yourBusinessAccountHasBeenCreated =>
      'Your business account has been created successfully.';

  @override
  String get yourBusinessAccountIsNowActive =>
      'Your business account is now active';

  @override
  String get yourCurrentTierBasic => 'Your Current Tier: Basic';

  @override
  String get yourDeclarationHasBeenSavedSuccessfully =>
      'Your declaration has been saved successfully.';

  @override
  String get yourDedicatedAccount => 'Your Dedicated Account';

  @override
  String get yourDepositsAre => 'YOUR DEPOSITS ARE ';

  @override
  String get yourDocumentsAreUnderReviewNwe =>
      'Your documents are under review.\nWe\'ll notify you within 1–2 business days.';

  @override
  String get yourEmailHasBeenConfirmed => 'Your email has been confirmed.';

  @override
  String get yourFundsAreInsuredByNdic =>
      'Your funds are insured by NDIC. Earn up to 13% per annum.';

  @override
  String get yourIdentityHasBeenConfirmedNwelcome =>
      'Your identity has been confirmed.\nWelcome to RimaPay!';

  @override
  String get yourIncomeDetailsHaveBeenSaved =>
      'Your income details have been saved successfully.';

  @override
  String yourNeedsninIsUsedSolelyFor(Object needsNin) {
    return 'Your $needsNin is used solely for identity verification and is encrypted.';
  }

  @override
  String get yourPasswordHasBeenUpdated => 'Your password has been updated';

  @override
  String get yourPasswordHasBeenUpdatedNsign =>
      'Your password has been updated.\nSign in with your new password.';

  @override
  String get yourPinIsEncryptedAndNever =>
      'Your PIN is encrypted and never stored for security.';

  @override
  String get yourProfileIsNowCompleteNwelcome =>
      'Your profile is now complete.\nWelcome to RimaPay!';

  @override
  String get yourProfileIsNowFullyComplete =>
      'Your profile is now fully complete.';

  @override
  String get yourRimapayAccountIsNowLinked =>
      'Your RimaPay account is now linked\nto this device.';

  @override
  String get yourTransactionPinHasBeenReset =>
      'Your transaction PIN has been reset.';

  @override
  String get yourTransactionPinHasBeenUpdated =>
      'Your transaction PIN has been updated.';

  @override
  String get yourTransactionPinHasBeenUpdated2 =>
      'Your transaction PIN has been updated';

  @override
  String yourTransactiontypeHasBeenProcessedSuccessfully(
      Object transactionType) {
    return 'Your $transactionType has been processed successfully';
  }

  @override
  String get yourWealthIsBelowTheNisab =>
      'Your wealth is below the Nisab threshold — Zakat is not yet due.';

  @override
  String get zakat => 'Zakat';

  @override
  String get zakatDue25 => 'Zakat Due (2.5%)';

  @override
  String get zakatReligious => 'Zakat / Religious';

  @override
  String saveNumberForFasterTopUps(String number) {
    return 'Save $number for faster top-ups next time?';
  }

  @override
  String get buyTab => 'Buy';

  @override
  String get historyTab => 'History';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get reversed => 'Reversed';

  @override
  String get provider => 'Provider';

  @override
  String get units => 'Units';

  @override
  String get meterType => 'Meter Type';

  @override
  String get copy => 'Copy';

  @override
  String get electricityToken => 'Token';

  @override
  String get tokenCopied => 'Token copied';

  @override
  String get tokenUnavailable =>
      'Token not shown yet. Contact support with the reference below.';

  @override
  String get postpaidNoToken => 'Postpaid — no token needed';

  @override
  String get noElectricityPurchasesYet => 'No electricity purchases yet';

  @override
  String get electricityHistoryEmptyHint =>
      'Every token you buy is saved here, so you can find it again any time.';

  @override
  String get buyElectricity => 'Buy Electricity';

  @override
  String get buyAgain => 'Buy Again';

  @override
  String get couldNotLoadHistory => 'Couldn\'t load your history';

  @override
  String get searchMeterOrReference => 'Search meter number or reference';

  @override
  String get noMatchingPurchases => 'No purchases match your search';

  @override
  String get lastToken => 'Your last token';

  @override
  String get endOfHistory => 'You\'ve reached the end';

  @override
  String get purchaseDetails => 'Purchase Details';

  @override
  String get copied => 'Copied';

  @override
  String get verifyingMeter => 'Verifying meter number…';

  @override
  String get verifyingSmartcard => 'Verifying smartcard number…';

  @override
  String get meterNotFound =>
      'We couldn\'t find this meter number. Check it and try again.';

  @override
  String get smartcardNotFound =>
      'We couldn\'t find this smartcard number. Check it and try again.';

  @override
  String get couldNotVerify => 'Couldn\'t verify right now';

  @override
  String get customerName => 'Customer';

  @override
  String get renew => 'Renew';

  @override
  String get package => 'Package';

  @override
  String get amountDue => 'Amount due';

  @override
  String get noCablePurchasesYet => 'No Cable TV payments yet';

  @override
  String get cableHistoryEmptyHint =>
      'Every subscription you pay for is saved here, so you can renew in one tap.';

  @override
  String get payCableTv => 'Pay Cable TV';

  @override
  String get searchSmartcardOrReference =>
      'Search smartcard number or reference';

  @override
  String get receiptPdf => 'PDF Receipt';

  @override
  String get receiptImage => 'Image Receipt';

  @override
  String get saveAsImage => 'Save as Image';

  @override
  String get shareReceiptAs => 'Share receipt as';

  @override
  String get receiptPdfHint => 'Best for email and printing';

  @override
  String get receiptImageHint => 'Best for WhatsApp and photos';

  @override
  String get promoNewTag => 'NEW';

  @override
  String get promoHausaTitle => 'RimaPay now speaks Hausa';

  @override
  String get promoHausaBody => 'Use every screen of the app in Hausa.';

  @override
  String get promoHausaCta => 'Switch to Hausa';

  @override
  String get promoTransferTitle => 'Send money to any bank';

  @override
  String get promoTransferBody =>
      'Fast transfers to all Nigerian banks, with the name checked first.';

  @override
  String get promoTransferCta => 'Send money';

  @override
  String get promoAirtimeTitle => 'Airtime & data in seconds';

  @override
  String get promoAirtimeBody => 'Top up MTN, Airtel, Glo and 9mobile anytime.';

  @override
  String get promoAirtimeCta => 'Buy now';

  @override
  String get promoReceiptTitle => 'Share your receipts';

  @override
  String get promoReceiptBody => 'Save or share any receipt as a PDF or image.';

  @override
  String get promoReceiptCta => 'View history';

  @override
  String get tierBasic => 'Basic Tier';

  @override
  String get tierStandard => 'Standard Tier';

  @override
  String get tierPremium => 'Premium Tier';

  @override
  String get accountTier => 'Account Tier';

  @override
  String get errGeneric =>
      'Something went wrong. Check your connection and try again.';

  @override
  String get errSessionExpired =>
      'Your session has expired. Please sign in with your password.';

  @override
  String get errBioNeedsPassword =>
      'Sign in with your password once to use biometric login.';

  @override
  String get errBioLoginFailed =>
      'Biometric login failed. Please sign in with your password.';

  @override
  String get errBioUnavailable =>
      'Biometric login isn\'t available on this device.';

  @override
  String get errBioNotEnrolled =>
      'Set up fingerprint or Face ID in your device settings first.';

  @override
  String get errBioToggleFailed =>
      'Couldn\'t update biometric settings. Please try again.';

  @override
  String balanceUpdatedAt(String time) {
    return 'Updated $time';
  }

  @override
  String get historyDelayNote =>
      'New transactions can take a little while to appear here.';

  @override
  String get hideBalance => 'Hide balance';

  @override
  String get showBalance => 'Show balance';

  @override
  String get copyAccountNumber => 'Copy account number';

  @override
  String get filterAll => 'All';

  @override
  String get filterIncome => 'Income';

  @override
  String get filterExpenses => 'Expenses';

  @override
  String get filterDateRange => 'Date range';

  @override
  String get noAirtimePurchasesYet => 'No airtime purchases yet';

  @override
  String get noDataPurchasesYet => 'No data purchases yet';

  @override
  String get mobileHistoryEmptyHint =>
      'Every top-up you make is saved here, so you can buy again in one tap.';

  @override
  String get buyAirtimeAction => 'Buy Airtime';

  @override
  String get buyDataAction => 'Buy Data';

  @override
  String get searchPhoneOrReference => 'Search phone number or reference';

  @override
  String get faceCheckTitle => 'Confirm it\'s you';

  @override
  String get faceCheckBody =>
      'For large transfers we check your face against your account photo. Look straight at the camera in good light.';

  @override
  String get faceCheckTake => 'Take selfie';

  @override
  String get faceCheckRetry => 'Try again';

  @override
  String get faceCheckStartCamera => 'Start camera';

  @override
  String get faceCheckNoMatch =>
      'Your face didn\'t match your account photo. Try again in better light.';

  @override
  String get faceCheckServiceError =>
      'We couldn\'t check your face right now. Please try again.';

  @override
  String get faceCheckNoCamera =>
      'Camera unavailable. Allow camera access to continue.';

  @override
  String get sessionExpiringTitle => 'Still there?';

  @override
  String sessionExpiringBody(int seconds) {
    return 'For your security, you\'ll be signed out in $seconds seconds.';
  }

  @override
  String get staySignedIn => 'Stay signed in';

  @override
  String get sessionExpired =>
      'You were signed out after 5 minutes of inactivity.';

  @override
  String get occupation => 'Occupation';

  @override
  String get whatWouldYouLikeToUpdate => 'What would you like to update?';

  @override
  String get identityDetailsLocked =>
      'Your name, phone number and email come from your BVN/NIN. Contact support to change them.';
}
