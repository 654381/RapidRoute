import '../models/language_state.dart';

/// Simple in-app localization for English, Hindi and Marathi.
///
/// Usage:  final l = AppL10n.of(context);
///         Text(l.myCart)
///
/// No delegate / code-generation needed.  Rebuilds automatically because
/// [LanguageState.setLanguage] calls notifyListeners() → [MyApp] rebuilds
/// the entire [MaterialApp] subtree with the new locale.
class AppL10n {
  final String _lang; // 'en' | 'hi' | 'mr'

  AppL10n._(this._lang);

  /// Returns the [AppL10n] for the currently selected language.
  // ignore: use_build_context_synchronously
  static AppL10n get current => AppL10n._(languageState.locale.languageCode);

  String _s(String en, String hi, String mr) {
    switch (_lang) {
      case 'hi':
        return hi;
      case 'mr':
        return mr;
      default:
        return en;
    }
  }

  // ─────────────────────────────────────────────
  // Bottom Navigation
  // ─────────────────────────────────────────────
  String get navHome => _s('Home', 'होम', 'होम');
  String get navServices => _s('Services', 'सेवाएं', 'सेवा');
  String get navCart => _s('Cart', 'कार्ट', 'कार्ट');
  String get navProfile => _s('Profile', 'प्रोफ़ाइल', 'प्रोफाइल');

  // ─────────────────────────────────────────────
  // Home Screen
  // ─────────────────────────────────────────────
  String get deliveringTo => _s('Delivering to', 'यहाँ डिलीवरी', 'येथे डिलिव्हरी');
  String get shopByCategory =>
      _s('Shop by Category', 'श्रेणी के अनुसार खरीदें', 'वर्गानुसार खरेदी');
  String get featuredProducts =>
      _s('Featured Products', 'विशेष उत्पाद', 'विशेष उत्पादने');
  String get popularServices =>
      _s('Popular Services', 'लोकप्रिय सेवाएं', 'लोकप्रिय सेवा');
  String get seeAll => _s('See All', 'सभी देखें', 'सर्व पहा');

  // ─────────────────────────────────────────────
  // Cart Screen
  // ─────────────────────────────────────────────
  String get myCart => _s('My Cart', 'मेरी कार्ट', 'माझी कार्ट');
  String get clearAll => _s('Clear All', 'सब हटाएं', 'सर्व काढा');
  String get clearCart => _s('Clear Cart', 'कार्ट साफ करें', 'कार्ट रिकामी करा');
  String get clearCartMsg =>
      _s('Are you sure you want to clear all items?',
          'क्या आप सभी आइटम हटाना चाहते हैं?',
          'तुम्हाला सर्व वस्तू काढायच्या आहेत का?');
  String get cancel => _s('Cancel', 'रद्द करें', 'रद्द करा');
  String get clear => _s('Clear', 'हटाएं', 'काढा');
  String get emptyCart =>
      _s('Your cart is empty', 'आपकी कार्ट खाली है', 'तुमची कार्ट रिकामी आहे');
  String get addItemsToStart =>
      _s('Add items to get started', 'शुरू करने के लिए आइटम जोड़ें', 'सुरुवातीसाठी वस्तू जोडा');
  String get startShopping =>
      _s('Start Shopping', 'खरीदारी शुरू करें', 'खरेदी सुरू करा');
  String get orderSummary =>
      _s('Order Summary', 'ऑर्डर सारांश', 'ऑर्डर सारांश');
  String get subtotal => _s('Subtotal', 'उप-योग', 'उप-एकूण');
  String get deliveryFee =>
      _s('Delivery Fee', 'डिलीवरी शुल्क', 'डिलिव्हरी शुल्क');
  String get total => _s('Total', 'कुल', 'एकूण');
  String get proceedToCheckout =>
      _s('Proceed to Checkout', 'चेकआउट करें', 'चेकआउट करा');

  // ─────────────────────────────────────────────
  // Checkout Screen
  // ─────────────────────────────────────────────
  String get checkout => _s('Checkout', 'चेकआउट', 'चेकआउट');
  String get deliveryAddress =>
      _s('Delivery Address', 'डिलीवरी पता', 'डिलिव्हरी पत्ता');
  String get fullName => _s('Full Name', 'पूरा नाम', 'पूर्ण नाव');
  String get phoneNumber => _s('Phone Number', 'फोन नंबर', 'फोन नंबर');
  String get address => _s('Address', 'पता', 'पत्ता');
  String get city => _s('City', 'शहर', 'शहर');
  String get pincode => _s('Pincode', 'पिन कोड', 'पिन कोड');
  String get paymentMethod =>
      _s('Payment Method', 'भुगतान विधि', 'पेमेंट पद्धत');
  String get cashOnDelivery =>
      _s('Cash on Delivery', 'कैश ऑन डिलीवरी', 'रोख डिलिव्हरीवर');
  String get codSubtitle =>
      _s('Pay when your order arrives', 'ऑर्डर आने पर भुगतान करें', 'ऑर्डर आल्यावर पैसे द्या');
  String get upiPayment => _s('UPI Payment', 'UPI भुगतान', 'UPI पेमेंट');
  String get upiSubtitle =>
      _s('Pay using UPI apps', 'UPI ऐप से भुगतान करें', 'UPI ऐपद्वारे पेमेंट');
  String get creditDebitCard =>
      _s('Credit/Debit Card', 'क्रेडिट/डेबिट कार्ड', 'क्रेडिट/डेबिट कार्ड');
  String get cardSubtitle =>
      _s('Pay using your card', 'अपने कार्ड से भुगतान करें', 'तुमच्या कार्डद्वारे पेमेंट');
  String get placeOrder => _s('Place Order', 'ऑर्डर करें', 'ऑर्डर द्या');
  String get items => _s('Items', 'आइटम', 'वस्तू');
  String get enterYourName =>
      _s('Enter your full name', 'अपना पूरा नाम दर्ज करें', 'तुमचे पूर्ण नाव द्या');
  String get enterPhone =>
      _s('Enter your phone number', 'फोन नंबर दर्ज करें', 'फोन नंबर द्या');
  String get enterAddress =>
      _s('House no., Building, Street, Area', 'मकान नं., बिल्डिंग, सड़क, क्षेत्र', 'घर क्र., इमारत, रस्ता, परिसर');
  String get enterCity => _s('City', 'शहर', 'शहर');
  String get enterPincode => _s('Pincode', 'पिन कोड', 'पिन कोड');

  // ─────────────────────────────────────────────
  // Profile Screen
  // ─────────────────────────────────────────────
  String get myAccount => _s('My Account', 'मेरा खाता', 'माझे खाते');
  String get myActivity => _s('My Activity', 'मेरी गतिविधि', 'माझी क्रिया');
  String get settings => _s('Settings', 'सेटिंग्स', 'सेटिंग्ज');
  String get support => _s('Support', 'सहायता', 'मदत');
  String get editProfile =>
      _s('Edit Profile', 'प्रोफ़ाइल संपादित करें', 'प्रोफाइल संपादित करा');
  String get paymentMethods =>
      _s('Payment Methods', 'भुगतान विधि', 'पेमेंट पद्धती');
  String get myOrders => _s('My Orders', 'मेरे ऑर्डर', 'माझे ऑर्डर');
  String get myBookings =>
      _s('My Bookings', 'मेरी बुकिंग', 'माझ्या बुकिंग');
  String get wishlist => _s('Wishlist', 'विशलिस्ट', 'विश लिस्ट');
  String get language => _s('Language', 'भाषा', 'भाषा');
  String get aboutUs =>
      _s('About Us', 'हमारे बारे में', 'आमच्याबद्दल');
  String get helpFaq => _s('Help & FAQ', 'सहायता और FAQ', 'मदत आणि FAQ');
  String get contactUs => _s('Contact Us', 'संपर्क करें', 'संपर्क करा');
  String get logout => _s('Logout', 'लॉगआउट', 'लॉगआउट');
  String get lightMode => _s('Light Mode', 'लाइट मोड', 'लाइट मोड');
  String get darkMode => _s('Dark Mode', 'डार्क मोड', 'डार्क मोड');
  String get inCart => _s('In Cart', 'कार्ट में', 'कार्टमध्ये');
  String get noDetailsAdded =>
      _s('No details added', 'कोई विवरण नहीं', 'कोणते तपशील नाही');

  // ─────────────────────────────────────────────
  // Login Screen
  // ─────────────────────────────────────────────
  String get welcome => _s('Welcome!', 'स्वागत है!', 'स्वागत आहे!');
  String get enterDetailsToStart =>
      _s('Enter your details to get started', 'शुरू करने के लिए जानकारी दर्ज करें', 'सुरुवातीसाठी तपशील द्या');
  String get email => _s('Email', 'ईमेल', 'ईमेल');
  String get password => _s('Password', 'पासवर्ड', 'पासवर्ड');
  String get forgotPassword =>
      _s('Forgot Password?', 'पासवर्ड भूल गए?', 'पासवर्ड विसरलात?');
  String get loginBtn => _s('Login', 'लॉगिन', 'लॉगिन');
  String get noAccount =>
      _s("Don't have an account?", 'खाता नहीं है?', 'खाते नाही?');
  String get signUpBtn => _s('Sign Up', 'साइन अप करें', 'साइन अप करा');
  String get fastFreshLogin =>
      _s('Fast & Fresh — Login to continue', 'तेज़ और ताज़ा — जारी रखने के लिए लॉगिन करें', 'वेगवान आणि ताजे — लॉगिन करा');

  // ─────────────────────────────────────────────
  // Signup Screen
  // ─────────────────────────────────────────────
  String get createAccount =>
      _s('Create Account', 'खाता बनाएं', 'खाते तयार करा');
  String get joinToday =>
      _s('Join us today!', 'आज हमसे जुड़ें!', 'आजच सामील व्हा!');
  String get confirmPassword =>
      _s('Confirm Password', 'पासवर्ड की पुष्टि करें', 'पासवर्ड पुष्टी करा');
  String get alreadyAccount =>
      _s('Already have an account?', 'पहले से खाता है?', 'आधीच खाते आहे?');

  // ─────────────────────────────────────────────
  // Services Screen
  // ─────────────────────────────────────────────
  String get servicesTitle => _s('Services', 'सेवाएं', 'सेवा');
  String get popularProvidersNearYou =>
      _s('Popular Providers Near You', 'आपके पास लोकप्रिय प्रदाता', 'तुमच्याजवळील लोकप्रिय प्रदाता');
  String get bookBtn => _s('Book', 'बुक करें', 'बुक करा');

  // ─────────────────────────────────────────────
  // Booking Screen
  // ─────────────────────────────────────────────
  String get bookService =>
      _s('Book Service', 'सेवा बुक करें', 'सेवा बुक करा');
  String get selectService =>
      _s('Select Service', 'सेवा चुनें', 'सेवा निवडा');
  String get selectDate => _s('Select Date', 'तारीख चुनें', 'तारीख निवडा');
  String get selectTimeSlot =>
      _s('Select Time Slot', 'समय स्लॉट चुनें', 'वेळ निवडा');
  String get confirmBooking =>
      _s('Confirm Booking', 'बुकिंग पुष्टि करें', 'बुकिंग पुष्टी करा');
  String get specialInstructions =>
      _s('Special Instructions', 'विशेष निर्देश', 'विशेष सूचना');
  String get addNoteOptional =>
      _s('Add a note (optional)', 'नोट जोड़ें (वैकल्पिक)', 'नोट जोडा (पर्यायी)');
  String get bookingConfirmed =>
      _s('Booking Confirmed!', 'बुकिंग पुष्टि हो गई!', 'बुकिंग पुष्टी झाली!');

  // ─────────────────────────────────────────────
  // My Orders Screen
  // ─────────────────────────────────────────────
  String get noOrdersYet =>
      _s('No orders yet', 'अभी तक कोई ऑर्डर नहीं', 'अजून कोणते ऑर्डर नाही');
  String get startOrderingMsg =>
      _s('Place your first order to see it here', 'यहाँ देखने के लिए पहला ऑर्डर दें', 'येथे पाहण्यासाठी पहिला ऑर्डर करा');
  String get shopNow =>
      _s('Shop Now', 'अभी खरीदें', 'आत्ता खरेदी करा');
  String get viewBill => _s('View Bill', 'बिल देखें', 'बिल पहा');
  String get trackOrderBtn =>
      _s('Track Order', 'ऑर्डर ट्रैक करें', 'ऑर्डर ट्रॅक करा');

  // ─────────────────────────────────────────────
  // Order Track Screen
  // ─────────────────────────────────────────────
  String get trackOrderTitle =>
      _s('Track Order', 'ऑर्डर ट्रैक करें', 'ऑर्डर ट्रॅक करा');
  String get orderStatus =>
      _s('Order Status', 'ऑर्डर स्थिति', 'ऑर्डर स्थिती');
  String get estimatedDelivery =>
      _s('Estimated Delivery', 'अनुमानित डिलीवरी', 'अनुमानित डिलिव्हरी');
  String get needHelp => _s('Need Help?', 'सहायता चाहिए?', 'मदत हवी आहे?');
  String get chatNow => _s('Chat Now', 'चैट करें', 'चॅट करा');
  String get currentBadge => _s('Current', 'वर्तमान', 'सध्याचे');
  String get contactSupportMsg =>
      _s('Contact our support team anytime.', 'कभी भी हमारी सहायता टीम से संपर्क करें।', 'कधीही आमच्या मदत टीमशी संपर्क करा.');
  String get noAddressProvided =>
      _s('No address provided', 'कोई पता नहीं', 'पत्ता उपलब्ध नाही');

  // ─────────────────────────────────────────────
  // My Bookings Screen
  // ─────────────────────────────────────────────
  String get myBookingsTitle =>
      _s('My Bookings', 'मेरी बुकिंग', 'माझ्या बुकिंग');
  String get noBookingsYet =>
      _s('No bookings yet', 'अभी तक कोई बुकिंग नहीं', 'अजून कोणती बुकिंग नाही');
  String get bookAServiceMsg =>
      _s('Book a service to get started', 'शुरू करने के लिए सेवा बुक करें', 'सुरुवातीसाठी सेवा बुक करा');
  String get exploreServices =>
      _s('Explore Services', 'सेवाएं देखें', 'सेवा पहा');

  // ─────────────────────────────────────────────
  // Language Screen
  // ─────────────────────────────────────────────
  String get languageTitle => _s('Language', 'भाषा', 'भाषा');
  String get chooseLanguage =>
      _s('Choose your preferred language', 'अपनी पसंदीदा भाषा चुनें', 'तुमची आवडती भाषा निवडा');
  String get applyBtn => _s('Apply', 'लागू करें', 'लागू करा');

  // ─────────────────────────────────────────────
  // General / Shared
  // ─────────────────────────────────────────────
  String get addToCart =>
      _s('Add to Cart', 'कार्ट में जोड़ें', 'कार्टमध्ये जोडा');
  String get addedToCart =>
      _s('added to cart', 'कार्ट में जोड़ा गया', 'कार्टमध्ये जोडले');
  String get search => _s('Search', 'खोजें', 'शोधा');
  String get notifications =>
      _s('Notifications', 'सूचनाएं', 'सूचना');
  String get comingSoon =>
      _s('This feature is coming soon. Stay tuned!', 'यह सुविधा जल्द आ रही है!', 'हे वैशिष्ट्य लवकरच येत आहे!');
  String get requiredField =>
      _s('This field is required', 'यह फ़ील्ड आवश्यक है', 'हे फील्ड आवश्यक आहे');
  String get inCartLabel =>
      _s('in cart', 'कार्ट में', 'कार्टमध्ये');
  String get continueShoppingBtn =>
      _s('Continue Shopping', 'खरीदारी जारी रखें', 'खरेदी सुरू ठेवा');
  String get orderConfirmed =>
      _s('🎉 Order Confirmed!', '🎉 ऑर्डर पुष्टि हो गई!', '🎉 ऑर्डर पुष्टी झाली!');
  String get orderConfirmedMsg =>
      _s('Your order has been placed successfully. You will receive a confirmation shortly.',
          'आपका ऑर्डर सफलतापूर्वक दर्ज हो गया है।',
          'तुमचा ऑर्डर यशस्वीरित्या दिला गेला आहे.');

  // OrderStatus labels
  String get statusConfirmed =>
      _s('Order Confirmed', 'ऑर्डर पुष्टि', 'ऑर्डर पुष्टी');
  String get statusPacked => _s('Packed', 'पैक किया गया', 'पॅक केले');
  String get statusShipped =>
      _s('Shipped', 'भेजा गया', 'पाठवले');
  String get statusOutForDelivery =>
      _s('Out for Delivery', 'डिलीवरी के लिए निकला', 'डिलिव्हरीसाठी निघाले');
  String get statusDelivered =>
      _s('Delivered', 'डिलीवर हो गया', 'डिलिव्हर झाले');

  // OrderStatus descriptions
  String get statusConfirmedDesc =>
      _s('Your order has been received and confirmed.',
          'आपका ऑर्डर प्राप्त और पुष्टि हो गया है।',
          'तुमचा ऑर्डर प्राप्त झाला आहे.');
  String get statusPackedDesc =>
      _s('Your items are being packed.',
          'आपके आइटम पैक किए जा रहे हैं।',
          'तुमच्या वस्तू पॅक केल्या जात आहेत.');
  String get statusShippedDesc =>
      _s('Your order is on its way.',
          'आपका ऑर्डर रास्ते में है।',
          'तुमचा ऑर्डर रस्त्यावर आहे.');
  String get statusOutForDeliveryDesc =>
      _s('Delivery agent is near your location.',
          'डिलीवरी एजेंट आपके पास है।',
          'डिलिव्हरी प्रतिनिधी तुमच्याजवळ आहे.');
  String get statusDeliveredDesc =>
      _s('Order delivered successfully!',
          'ऑर्डर सफलतापूर्वक डिलीवर हो गया!',
          'ऑर्डर यशस्वीरित्या डिलिव्हर झाला!');

  // Edit Profile
  String get saveChanges =>
      _s('Save Changes', 'बदलाव सहेजें', 'बदल जतन करा');
  String get editProfileTitle =>
      _s('Edit Profile', 'प्रोफ़ाइल संपादित करें', 'प्रोफाइल संपादित करा');

  // About Us
  String get aboutUsTitle =>
      _s('About Us', 'हमारे बारे में', 'आमच्याबद्दल');
  // Help FAQ
  String get helpFaqTitle =>
      _s('Help & FAQ', 'सहायता और FAQ', 'मदत आणि FAQ');
  // Contact Us
  String get contactUsTitle =>
      _s('Contact Us', 'संपर्क करें', 'संपर्क करा');

  // ─────────────────────────────────────────────
  // Extra / Screen-specific
  // ─────────────────────────────────────────────
  String get backToHome => _s('Back to Home', 'होम पर जाएं', 'होमवर परत जा');
  String get estimatedCost =>
      _s('Estimated Cost', 'अनुमानित लागत', 'अनुमानित खर्च');
  String get confirmed => _s('Confirmed', 'पुष्टि हुई', 'पुष्टी झाली');
  String get finished => _s('Finished', 'समाप्त', 'पूर्ण झाले');
  String get invoice => _s('Invoice', 'बिल', 'बिल');
  String get signIn => _s('Sign In', 'साइन इन', 'साइन इन');
  String get newToRapidRoute =>
      _s('New to Rapid Route? ', 'Rapid Route में नए हैं? ', 'Rapid Route साठी नवे आहात? ');
  String get selectAppLanguage =>
      _s('Select App Language', 'ऐप भाषा चुनें', 'ऐप भाषा निवडा');
  String get joinRapidRouteToday =>
      _s('Join Rapid Route today', 'आज Rapid Route से जुड़ें', 'आज Rapid Route मध्ये सामील व्हा');
  String get additionalNotes =>
      _s('Additional Notes', 'अतिरिक्त नोट', 'अतिरिक्त नोंद');
  String get describeRequirements =>
      _s('Describe your requirements...', 'अपनी आवश्यकताएं बताएं...', 'तुमच्या गरजा सांगा...');
  String get currentLanguageName => languageState.languageName;

  // ─────────────────────────────────────────────
  // About Us Screen
  // ─────────────────────────────────────────────
  String get aboutUsAppBarTitle => _s('About Us', 'हमारे बारे में', 'आमच्याबद्दल');
  String get aboutUsTagline => _s('Fast & Fresh — Delivered to your door', 'तेज़ और ताज़ा — आपके दरवाज़े तक', 'वेगवान आणि ताजे — तुमच्या दारापर्यंत');
  String get aboutUsHappyUsers => _s('Happy Users', 'खुश ग्राहक', 'आनंदी ग्राहक');
  String get aboutUsProducts => _s('Products', 'उत्पाद', 'उत्पादने');
  String get aboutUsAvgDelivery => _s('Avg. Delivery', 'औसत डिलीवरी', 'सरासरी डिलिव्हरी');
  String get aboutUsOurStory => _s('Our Story', 'हमारी कहानी', 'आमची कथा');
  String get aboutUsOurStoryContent => _s(
    'Rapid Route was founded in 2023 with a simple mission — make everyday shopping fast, reliable, and convenient. What started as a small grocery delivery service in one city has grown into a full-service platform offering groceries, vegetables, dairy, and home services.',
    'Rapid Route की स्थापना 2023 में एक सरल मिशन के साथ की गई — रोज़मर्रा की खरीदारी को तेज़, विश्वसनीय और सुविधाजनक बनाना। एक छोटी किराना डिलीवरी सेवा से शुरू होकर यह अब एक पूर्ण-सेवा प्लेटफ़ॉर्म बन गया है।',
    'Rapid Route ची स्थापना 2023 मध्ये एका साध्या ध्येयाने झाली — रोजचे खरेदी जलद, विश्वसनीय आणि सोयीस्कर बनवणे. एका लहान किराणा डिलिव्हरी सेवेपासून सुरुवात होऊन आता संपूर्ण सेवा प्लॅटफॉर्म बनले आहे.',
  );
  String get aboutUsOurMission => _s('Our Mission', 'हमारा मिशन', 'आमचे ध्येय');
  String get aboutUsOurMissionContent => _s(
    'To empower every household with instant access to fresh products and reliable home services — saving time so you can focus on what matters most.',
    'हर घर को ताज़े उत्पादों और विश्वसनीय घरेलू सेवाओं तक त्वरित पहुँच प्रदान करना — समय बचाएं ताकि आप जो सबसे महत्वपूर्ण है उस पर ध्यान दे सकें।',
    'प्रत्येक घराला ताज्या उत्पादांचा आणि विश्वासार्ह घरगुती सेवांचा त्वरित प्रवेश देणे — वेळ वाचवा जेणेकरून तुम्ही महत्त्वाच्या गोष्टींवर लक्ष केंद्रित करू शकता.',
  );
  String get aboutUsOurVision => _s('Our Vision', 'हमारी दृष्टि', 'आमची दृष्टी');
  String get aboutUsOurVisionContent => _s(
    'To become the most trusted quick-commerce platform in India, connecting local vendors and skilled service professionals with millions of households.',
    'भारत में सबसे भरोसेमंद क्विक-कॉमर्स प्लेटफ़ॉर्म बनना, स्थानीय विक्रेताओं और कुशल सेवा पेशेवरों को लाखों घरों से जोड़ना।',
    'भारतातील सर्वात विश्वासार्ह क्विक-कॉमर्स प्लॅटफॉर्म बनणे, स्थानिक विक्रेते आणि कुशल सेवा व्यावसायिकांना लाखो घरांशी जोडणे.',
  );
  String get aboutUsWhyChooseUs => _s('Why Choose Us', 'हमें क्यों चुनें', 'आम्हाला का निवडा');
  String get aboutUs30MinDelivery => _s('30-Minute Delivery', '30 मिनट डिलीवरी', '30 मिनिट डिलिव्हरी');
  String get aboutUs30MinDeliveryDesc => _s('Lightning fast delivery on all orders', 'सभी ऑर्डर पर तेज़ डिलीवरी', 'सर्व ऑर्डरवर जलद डिलिव्हरी');
  String get aboutUsQualityAssured => _s('Quality Assured', 'गुणवत्ता सुनिश्चित', 'गुणवत्ता आश्वस्त');
  String get aboutUsQualityAssuredDesc => _s('Freshness checked on every product', 'हर उत्पाद पर ताज़गी जाँची जाती है', 'प्रत्येक उत्पादावर ताजेपणा तपासला जातो');
  String get aboutUs247Support => _s('24/7 Support', '24/7 सहायता', '24/7 मदत');
  String get aboutUs247SupportDesc => _s('We are here whenever you need us', 'जब भी आपको ज़रूरत हो हम यहाँ हैं', 'जेव्हाही गरज असेल आम्ही येथे आहोत');
  String get aboutUsBestPrices => _s('Best Prices', 'सर्वोत्तम मूल्य', 'सर्वोत्तम किमती');
  String get aboutUsBestPricesDesc => _s('Competitive pricing with no hidden charges', 'कोई छुपे शुल्क नहीं', 'कोणतेही छुपे शुल्क नाही');
  String get aboutUsEcoFriendly => _s('Eco Friendly', 'पर्यावरण अनुकूल', 'पर्यावरण स्नेही');
  String get aboutUsEcoFriendlyDesc => _s('Sustainable packaging and green delivery', 'टिकाऊ पैकेजिंग और हरित डिलीवरी', 'शाश्वत पॅकेजिंग आणि हरित डिलिव्हरी');
  String get aboutUsFooter => _s('RapidRoute v1.0.0  •  © 2026 All Rights Reserved', 'RapidRoute v1.0.0  •  © 2026 सर्वाधिकार सुरक्षित', 'RapidRoute v1.0.0  •  © 2026 सर्व हक्क राखीव');

  // ─────────────────────────────────────────────
  // Help & FAQ Screen
  // ─────────────────────────────────────────────
  String get faqTitle => _s('Help & FAQ', 'सहायता और FAQ', 'मदत आणि FAQ');
  String get faqHowCanWeHelp => _s('How can we help you?', 'हम आपकी कैसे मदद कर सकते हैं?', 'आम्ही तुम्हाला कशी मदत करू शकतो?');
  String get faqSearchHint => _s('Search questions...', 'प्रश्न खोजें...', 'प्रश्न शोधा...');
  String get faqNoResults => _s('No results found', 'कोई परिणाम नहीं मिला', 'कोणते निकाल नाही');
  String get faqNoResultsHint => _s('Try a different keyword or category.', 'कोई भिन्न कीवर्ड या श्रेणी आज़माएं।', 'वेगळा शब्द किंवा वर्ग वापरा.');
  String get faqStillNeedHelp => _s('Still need help?', 'अभी भी सहायता चाहिए?', 'अजूनही मदत हवी आहे?');
  String get faqSupportTeam => _s('Contact our 24/7 support team.', '24/7 सहायता टीम से संपर्क करें।', '24/7 मदत टीमशी संपर्क करा.');
  String get faqChat => _s('Chat', 'चैट', 'चॅट');
  // FAQ categories
  String get faqCatAll => _s('All', 'सभी', 'सर्व');
  String get faqCatOrders => _s('Orders', 'ऑर्डर', 'ऑर्डर');
  String get faqCatPayments => _s('Payments', 'भुगतान', 'पेमेंट');
  String get faqCatDelivery => _s('Delivery', 'डिलीवरी', 'डिलिव्हरी');
  String get faqCatAccount => _s('Account', 'खाता', 'खाते');
  String get faqCatServices => _s('Services', 'सेवाएं', 'सेवा');
  // FAQ Q&A (14 items)
  String get faqQ1 => _s('How do I place an order?', 'मैं ऑर्डर कैसे दें?', 'मी ऑर्डर कसा द्यावा?');
  String get faqA1 => _s('Browse products on the Home or Category screen, tap "Add to Cart" on items you want, then go to Cart and tap "Checkout". Fill in your delivery details and choose a payment method to complete your order.', 'होम या कैटेगरी स्क्रीन पर उत्पाद ब्राउज़ करें, "कार्ट में जोड़ें" पर टैप करें, फिर कार्ट में जाएं और "चेकआउट" पर टैप करें। डिलीवरी विवरण भरें और भुगतान विधि चुनें।', 'होम किंवा कॅटेगरी स्क्रीनवर उत्पादे ब्राउझ करा, "कार्टमध्ये जोडा" टॅप करा, कार्टमध्ये जा आणि "चेकआउट" टॅप करा. डिलिव्हरी तपशील भरा आणि पेमेंट पद्धत निवडा.');
  String get faqQ2 => _s('Can I cancel my order?', 'क्या मैं ऑर्डर रद्द कर सकता हूँ?', 'मी ऑर्डर रद्द करू शकतो का?');
  String get faqA2 => _s('You can cancel your order within 5 minutes of placing it by going to My Orders and tapping "Cancel Order". After that, please contact our support team for assistance.', 'ऑर्डर देने के 5 मिनट के भीतर My Orders में जाकर "Cancel Order" टैप करके रद्द कर सकते हैं।', 'ऑर्डर दिल्यानंतर 5 मिनिटांच्या आत My Orders मध्ये जाऊन "Cancel Order" टॅप करा.');
  String get faqQ3 => _s('How do I track my order?', 'मैं अपना ऑर्डर कैसे ट्रैक करूं?', 'मी माझा ऑर्डर कसा ट्रॅक करू?');
  String get faqA3 => _s('Go to Profile → My Orders, then tap on any order and select "Track Order" to see real-time status updates including confirmation, packing, shipping, and delivery.', 'Profile → My Orders पर जाएं, किसी ऑर्डर पर टैप करें और "Track Order" चुनें।', 'Profile → My Orders वर जा, कोणत्याही ऑर्डरवर टॅप करा आणि "Track Order" निवडा.');
  String get faqQ4 => _s('What payment methods are accepted?', 'कौन से भुगतान तरीके स्वीकार किए जाते हैं?', 'कोणत्या पेमेंट पद्धती स्वीकारल्या जातात?');
  String get faqA4 => _s('We accept UPI (GPay, PhonePe, Paytm, BHIM), Credit/Debit Cards (Visa, Mastercard, RuPay), and Cash on Delivery (COD). All digital transactions are secured and encrypted.', 'हम UPI, क्रेडिट/डेबिट कार्ड और कैश ऑन डिलीवरी स्वीकार करते हैं।', 'आम्ही UPI, क्रेडिट/डेबिट कार्ड आणि कॅश ऑन डिलिव्हरी स्वीकारतो.');
  String get faqQ5 => _s('Is it safe to pay online on Rapid Route?', 'Rapid Route पर ऑनलाइन भुगतान सुरक्षित है?', 'Rapid Route वर ऑनलाइन पेमेंट सुरक्षित आहे का?');
  String get faqA5 => _s('Yes! All online payments are secured with 256-bit SSL encryption. We do not store your card details. Payments are processed through PCI DSS compliant gateways.', 'हाँ! सभी ऑनलाइन भुगतान 256-बिट SSL एन्क्रिप्शन से सुरक्षित हैं।', 'हो! सर्व ऑनलाइन पेमेंट 256-बिट SSL एन्क्रिप्शनने सुरक्षित आहेत.');
  String get faqQ6 => _s('How do I get a refund?', 'मुझे रिफंड कैसे मिलेगा?', 'मला परतावा कसा मिळेल?');
  String get faqA6 => _s('Refunds are processed within 5–7 business days to your original payment method for cancelled orders or returned items. For COD orders, refunds are transferred to your bank account.', 'रद्द ऑर्डर के लिए 5-7 कार्यदिवसों में मूल भुगतान विधि पर रिफंड किया जाता है।', 'रद्द ऑर्डरसाठी 5-7 कामकाजाच्या दिवसांत मूळ पेमेंट पद्धतीवर परतावा दिला जातो.');
  String get faqQ7 => _s('How long does delivery take?', 'डिलीवरी में कितना समय लगता है?', 'डिलिव्हरीला किती वेळ लागतो?');
  String get faqA7 => _s('We deliver within 30 minutes for most grocery and vegetable orders. For service bookings, you can choose a convenient slot during checkout.', 'हम अधिकांश किराना ऑर्डर के लिए 30 मिनट के भीतर डिलीवरी करते हैं।', 'आम्ही बहुतांश किराणा ऑर्डरसाठी 30 मिनिटांत डिलिव्हरी करतो.');
  String get faqQ8 => _s('What is the delivery charge?', 'डिलीवरी शुल्क क्या है?', 'डिलिव्हरी शुल्क काय आहे?');
  String get faqA8 => _s('Delivery charges are ₹40 per order. Free delivery is available on orders above ₹499. Service bookings may have separate visit charges.', 'डिलीवरी शुल्क प्रति ऑर्डर ₹40 है। ₹499 से अधिक के ऑर्डर पर मुफ्त डिलीवरी उपलब्ध है।', 'प्रति ऑर्डर डिलिव्हरी शुल्क ₹40 आहे. ₹499 पेक्षा जास्त ऑर्डरवर मोफत डिलिव्हरी.');
  String get faqQ9 => _s('Do you deliver to my area?', 'क्या आप मेरे क्षेत्र में डिलीवरी करते हैं?', 'तुम्ही माझ्या परिसरात डिलिव्हरी करता का?');
  String get faqA9 => _s('We currently serve selected pin codes. You can check availability by entering your delivery address at checkout. We are rapidly expanding to new areas every week!', 'हम वर्तमान में चुनिंदा पिन कोड में सेवा प्रदान करते हैं। चेकआउट पर पता दर्ज करके उपलब्धता जाँचें।', 'सध्या निवडक पिन कोडमध्ये सेवा दिली जाते. चेकआउटवर पत्ता टाकून उपलब्धता तपासा.');
  String get faqQ10 => _s('How do I create an account?', 'मैं खाता कैसे बनाऊं?', 'मी खाते कसे तयार करू?');
  String get faqA10 => _s('Tap "Create Account" on the login screen, fill in your name, phone number, email, and address, then set a password. Your account will be ready immediately after signup.', '"Create Account" पर टैप करें, नाम, फोन, ईमेल और पता भरें, फिर पासवर्ड सेट करें।', '"Create Account" टॅप करा, नाव, फोन, ईमेल आणि पत्ता भरा, नंतर पासवर्ड सेट करा.');
  String get faqQ11 => _s('Can I change my phone number?', 'क्या मैं अपना फोन नंबर बदल सकता हूँ?', 'मी माझा फोन नंबर बदलू शकतो का?');
  String get faqA11 => _s('Yes. Go to Profile → Edit Profile and update your phone number. A verification OTP will be sent to your new number for confirmation.', 'हाँ। Profile → Edit Profile पर जाएं और फोन नंबर अपडेट करें।', 'होय. Profile → Edit Profile वर जा आणि फोन नंबर अपडेट करा.');
  String get faqQ12 => _s('How do I change my language?', 'मैं भाषा कैसे बदलूं?', 'मी भाषा कशी बदलू?');
  String get faqA12 => _s('Go to Profile → Settings → Language and select your preferred language. The app supports English, Hindi, and Marathi.', 'Profile → Settings → Language पर जाएं और भाषा चुनें।', 'Profile → Settings → Language वर जा आणि भाषा निवडा.');
  String get faqQ13 => _s('How do I book a home service?', 'मैं होम सर्विस कैसे बुक करूं?', 'मी होम सर्विस कसे बुक करू?');
  String get faqA13 => _s('Tap "Services" on the bottom navigation, choose a service category, select a provider, and tap "Book Now". Choose your preferred date and time slot.', '"Services" पर टैप करें, श्रेणी चुनें, प्रदाता चुनें और "Book Now" पर टैप करें।', '"Services" टॅप करा, वर्ग निवडा, प्रदाता निवडा आणि "Book Now" टॅप करा.');
  String get faqQ14 => _s('Are service professionals verified?', 'क्या सेवा पेशेवर सत्यापित हैं?', 'सेवा तज्ञ सत्यापित आहेत का?');
  String get faqA14 => _s('Yes. All service professionals on Rapid Route are background-verified, trained, and carry photo ID. You can view ratings and reviews before booking.', 'हाँ। Rapid Route के सभी पेशेवर बैकग्राउंड-वेरिफाइड हैं।', 'होय. Rapid Route वरील सर्व तज्ञ बॅकग्राउंड-व्हेरिफाइड आहेत.');

  // ─────────────────────────────────────────────
  // Contact Us Screen
  // ─────────────────────────────────────────────
  String get contactUsAppBarTitle => _s('Contact Us', 'संपर्क करें', 'संपर्क करा');
  String get contactUsHeadline => _s("We'd love to hear from you!", 'हम आपसे सुनना चाहते हैं!', 'आम्हाला तुमच्याकडून ऐकायला आवडेल!');
  String get contactUsSubtitle => _s('Our team responds within 24 hours.', 'हमारी टीम 24 घंटे के भीतर जवाब देती है।', 'आमची टीम 24 तासांत प्रतिसाद देते.');
  String get contactCallUs => _s('Call Us', 'हमें कॉल करें', 'आम्हाला कॉल करा');
  String get contactEmailUs => _s('Email Us', 'ईमेल करें', 'ईमेल करा');
  String get contactLiveChat => _s('Live Chat', 'लाइव चैट', 'लाइव चॅट');
  String get contactLiveChatAvail => _s('Available 24/7', '24/7 उपलब्ध', '24/7 उपलब्ध');
  String get contactOfficeHours => _s('Office Hours', 'कार्यालय समय', 'कार्यालय वेळ');
  String get contactOfficeHoursVal => _s('Mon–Sat 9AM–6PM', 'सोम–शनि 9AM–6PM', 'सोम–शनि 9AM–6PM');
  String get contactSendMessage => _s('Send us a Message', 'हमें संदेश भेजें', 'आम्हाला संदेश पाठवा');
  String get contactTopic => _s('Topic', 'विषय', 'विषय');
  String get contactSubject => _s('Subject', 'विषय शीर्षक', 'विषय');
  String get contactMessage => _s('Message', 'संदेश', 'संदेश');
  String get contactSendBtn => _s('Send Message', 'संदेश भेजें', 'संदेश पाठवा');
  String get contactMsgSent => _s('Message Sent!', 'संदेश भेजा गया!', 'संदेश पाठवला!');
  String get contactMsgSentBody => _s('Thank you for reaching out. Our team will respond within 24 hours.', 'संपर्क करने के लिए धन्यवाद। हमारी टीम 24 घंटे में जवाब देगी।', 'संपर्क केल्याबद्दल धन्यवाद. आमची टीम 24 तासांत उत्तर देईल.');
  String get contactTopicGeneral => _s('General Enquiry', 'सामान्य पूछताछ', 'सामान्य विचारणा');
  String get contactTopicOrder => _s('Order Issue', 'ऑर्डर समस्या', 'ऑर्डर समस्या');
  String get contactTopicPayment => _s('Payment Problem', 'भुगतान समस्या', 'पेमेंट समस्या');
  String get contactTopicRefund => _s('Refund Request', 'रिफंड अनुरोध', 'परतावा विनंती');
  String get contactTopicComplaint => _s('Service Complaint', 'सेवा शिकायत', 'सेवा तक्रार');
  String get contactTopicSuggestion => _s('Suggestions', 'सुझाव', 'सूचना');
  String get contactTopicOther => _s('Other', 'अन्य', 'इतर');

  // ─────────────────────────────────────────────
  // Provider Detail / Service Card
  // ─────────────────────────────────────────────
  String get bookNow => _s('Book Now', 'अभी बुक करें', 'आत्ता बुक करा');
  String get rating => _s('Rating', 'रेटिंग', 'रेटिंग');
  String get reviews => _s('Reviews', 'समीक्षाएं', 'समीक्षा');
  String get experience => _s('Experience', 'अनुभव', 'अनुभव');
  String get location => _s('Location', 'स्थान', 'स्थान');
  String get skillsAndServices => _s('Skills & Services', 'कौशल और सेवाएं', 'कौशल आणि सेवा');
  String get seeAllReviews => _s('See all', 'सभी देखें', 'सर्व पहा');
  String get startingFrom => _s('Starting from', 'से शुरू', 'पासून सुरू');

  // ─────────────────────────────────────────────
  // Edit Profile Screen
  // ─────────────────────────────────────────────
  String get editProfileTitle2 => _s('Edit Profile', 'प्रोफ़ाइल संपादित करें', 'प्रोफाइल संपादित करा');
  String get profileSaved => _s('Profile updated successfully!', 'प्रोफ़ाइल सफलतापूर्वक अपडेट की गई!', 'प्रोफाइल यशस्वीरित्या अपडेट झाली!');

  // ─────────────────────────────────────────────
  // Banner titles & subtitles
  // ─────────────────────────────────────────────
  String get bannerGroceryTitle => _s('Fresh Groceries', 'ताज़े किराना', 'ताजे किराणा');
  String get bannerGrocerySubtitle => _s('Get 20% off on first order', 'पहले ऑर्डर पर 20% छूट पाएं', 'पहिल्या ऑर्डरवर 20% सूट मिळवा');
  String get bannerServicesTitle => _s('Home Services', 'होम सर्विसेज', 'होम सर्विसेज');
  String get bannerServicesSubtitle => _s('Expert professionals at your doorstep', 'विशेषज्ञ पेशेवर आपके दरवाज़े पर', 'तज्ञ व्यावसायिक तुमच्या दारी');
  String get bannerVegetablesTitle => _s('Fresh Vegetables', 'ताज़ी सब्जियाँ', 'ताज्या भाज्या');
  String get bannerVegetablesSubtitle => _s('Farm fresh veggies delivered daily', 'प्रतिदिन ताज़ी सब्जियाँ डिलीवर होती हैं', 'दररोज शेतातील ताज्या भाज्या डिलिव्हर');
  String get ok => _s('OK', 'ठीक है', 'ठीक आहे');

  // ─────────────────────────────────────────────
  // Search Screen
  // ─────────────────────────────────────────────
  String get searchHint => _s('Search products, services...', 'उत्पाद, सेवाएं खोजें...', 'उत्पादने, सेवा शोधा...');
  String get searchAll => _s('All', 'सभी', 'सर्व');
  String get searchGrocery => _s('Grocery', 'किराना', 'किराणा');
  String get searchVegetables => _s('Vegetables', 'सब्जियाँ', 'भाज्या');
  String get searchFruits => _s('Fruits', 'फल', 'फळे');
  String get searchDairy => _s('Dairy', 'डेयरी', 'दुग्धजन्य');
  String get searchServicesFilter => _s('Services', 'सेवाएं', 'सेवा');
  String get searchEmptyTitle => _s('Search for products & services', 'उत्पाद और सेवाएं खोजें', 'उत्पादने आणि सेवा शोधा');
  String get searchEmptySubtitle => _s('Find groceries, electricians, plumbers and more', 'किराना, इलेक्ट्रीशियन, प्लंबर और अधिक खोजें', 'किराणा, इलेक्ट्रिशियन, प्लंबर आणि बरेच काही शोधा');
  String get searchNoResultsHint => _s('Try searching with different keywords', 'अलग कीवर्ड से खोजें', 'वेगळ्या शब्दांनी शोधा');
  String get searchResultsFound => _s('results found', 'परिणाम मिले', 'निकाल मिळाले');

  // ─────────────────────────────────────────────
  // Bill / Invoice Screen
  // ─────────────────────────────────────────────
  String get billTagline => _s('Fast & Fresh Delivery', 'तेज़ और ताज़ा डिलीवरी', 'जलद आणि ताजी डिलिव्हरी');
  String get billDate => _s('Date', 'तारीख', 'तारीख');
  String get billTime => _s('Time', 'समय', 'वेळ');
  String get billPayment => _s('Payment', 'भुगतान', 'पेमेंट');
  String get billDeliveryAddress => _s('Delivery Address', 'डिलीवरी पता', 'डिलिव्हरी पत्ता');
  String get billNotSpecified => _s('Not specified', 'निर्दिष्ट नहीं', 'निर्दिष्ट नाही');
  String get billOrderItems => _s('Order Items', 'ऑर्डर आइटम', 'ऑर्डर आयटम');
  String get billItemLabel => _s('Item', 'वस्तु', 'वस्तू');
  String get billQty => _s('Qty', 'मात्रा', 'प्रमाण');
  String get billPrice => _s('Price', 'मूल्य', 'किंमत');
  String get billTaxIncluded => _s('Included', 'शामिल', 'समाविष्ट');
  String get billGrandTotal => _s('Grand Total', 'कुल योग', 'एकूण बेरीज');
  String get billThankYou => _s('Thank you for shopping with Rapid Route!', 'Rapid Route के साथ शॉपिंग के लिए धन्यवाद!', 'Rapid Route सोबत खरेदी केल्याबद्दल धन्यवाद!');
  String get billKeepRecord => _s('Keep this invoice for your records.', 'इस बिल को अपने रिकॉर्ड के लिए सुरक्षित रखें।', 'हे बिल तुमच्या नोंदींसाठी ठेवा.');
  String get billInvoiceShared => _s('Invoice shared!', 'बिल शेयर किया!', 'बिल शेअर केले!');

  // ─────────────────────────────────────────────
  // Payment Methods Screen
  // ─────────────────────────────────────────────
  String get selectPaymentType =>
      _s('Select Payment Type', 'भुगतान का प्रकार चुनें', 'पेमेंट प्रकार निवडा');
  String get paymentTypeCard => _s('Card', 'कार्ड', 'कार्ड');
  String get paymentTypeUpi => _s('UPI', 'UPI', 'UPI');
  String get paymentTypeCod => _s('COD', 'COD', 'COD');
  String get cardNumber => _s('Card Number', 'कार्ड नंबर', 'कार्ड नंबर');
  String get cardHolderName =>
      _s('Card Holder Name', 'कार्डधारक का नाम', 'कार्डधारकाचे नाव');
  String get savePaymentMethodBtn =>
      _s('Save Payment Method', 'भुगतान विधि सहेजें', 'पेमेंट पद्धत जतन करा');
  String get selectCodBtn => _s('Select COD', 'COD चुनें', 'COD निवडा');
  String get paymentMethodSavedMsg =>
      _s('Payment method saved successfully!', 'भुगतान विधि सफलतापूर्वक सहेजी गई!', 'पेमेंट पद्धत यशस्वीरित्या जतन झाली!');
  String get codSelectedMsg =>
      _s('Cash on Delivery selected!', 'कैश ऑन डिलीवरी चुनी गई!', 'कॅश ऑन डिलिव्हरी निवडली!');
  String get enterUpiIdTitle => _s('Enter UPI ID', 'UPI ID दर्ज करें', 'UPI ID टाका');
  String get upiIdHint =>
      _s('UPI ID (e.g. name@upi)', 'UPI ID (जैसे name@upi)', 'UPI ID (उदा. name@upi)');
  String get cardNumberError =>
      _s('Enter a valid 16-digit card number', 'वैध 16-अंकीय कार्ड नंबर दर्ज करें', 'वैध 16-अंकी कार्ड नंबर टाका');
  String get cardHolderNameError =>
      _s('Enter card holder name', 'कार्डधारक का नाम दर्ज करें', 'कार्डधारकाचे नाव टाका');
  String get expiryError => _s('Invalid expiry', 'अमान्य समाप्ति तिथि', 'अवैध समाप्ती तारीख');
  String get cvvError => _s('Invalid CVV', 'अमान्य CVV', 'अवैध CVV');
  String get upiIdError =>
      _s('Enter your UPI ID', 'अपना UPI ID दर्ज करें', 'तुमचा UPI ID टाका');
  String get upiIdFormatError =>
      _s('Enter a valid UPI ID', 'वैध UPI ID दर्ज करें', 'वैध UPI ID टाका');
  String get savedCardLabel => _s('Saved Card', 'सहेजा गया कार्ड', 'जतन केलेले कार्ड');
  String get savedUpiLabel => _s('Saved UPI', 'सहेजा गया UPI', 'जतन केलेला UPI');
  String get noSavedPayment =>
      _s('No saved payment method', 'कोई सहेजी गई भुगतान विधि नहीं', 'कोणती जतन केलेली पेमेंट पद्धत नाही');
  String get useSavedAddress =>
      _s('Use saved address', 'सहेजा गया पता उपयोग करें', 'जतन केलेला पत्ता वापरा');
  String get savedAddressLabel => _s('Saved Address', 'सहेजा गया पता', 'जतन केलेला पत्ता');
  String get codDeliveryInfo =>
      _s('Pay with cash when your order is delivered to your doorstep.',
          'ऑर्डर डिलीवर होने पर नकद भुगतान करें।',
          'ऑर्डर डिलिव्हर झाल्यावर रोख पेमेंट करा.');

  // ─────────────────────────────────────────────
  // Product Names & Descriptions
  // ─────────────────────────────────────────────

  // Grocery
  String get prodBasmatiRice => _s('Basmati Rice', 'बासमती चावल', 'बासमती तांदूळ');
  String get prodBasmatiRiceDesc => _s(
    'Premium quality long grain basmati rice. Perfect for biryani and pulao.',
    'उत्तम गुणवत्ता के लंबे दाने वाले बासमती चावल। बिरयानी और पुलाव के लिए उत्तम।',
    'उत्तम दर्जाचे लांब दाण्याचे बासमती तांदूळ. बिर्याणी आणि पुलावसाठी उत्तम.',
  );
  String get prodToorDal => _s('Toor Dal', 'तूर दाल', 'तूर डाळ');
  String get prodToorDalDesc => _s(
    'High quality unpolished toor dal. Rich in protein and fiber.',
    'उत्तम गुणवत्ता की बिना पॉलिश तूर दाल। प्रोटीन और फाइबर से भरपूर।',
    'उत्तम दर्जाची बिनपॉलिश तूर डाळ. प्रोटीन आणि फायबरने भरपूर.',
  );
  String get prodWheatFlour => _s('Whole Wheat Flour', 'गेहूं का आटा', 'गव्हाचे पीठ');
  String get prodWheatFlourDesc => _s(
    'Fresh stone ground whole wheat flour for soft rotis.',
    'मुलायम रोटी के लिए ताजा पत्थर पर पिसा गेहूं का आटा।',
    'मऊ पोळ्यांसाठी ताजे दगडी चक्कीचे गव्हाचे पीठ.',
  );
  String get prodSunflowerOil => _s('Sunflower Oil', 'सूरजमुखी तेल', 'सूर्यफूल तेल');
  String get prodSunflowerOilDesc => _s(
    'Refined sunflower oil. Low cholesterol and heart healthy.',
    'शुद्ध सूरजमुखी तेल। कम कोलेस्ट्रॉल और हृदय के लिए स्वस्थ।',
    'परिष्कृत सूर्यफूल तेल. कमी कोलेस्ट्रॉल आणि हृदयासाठी निरोगी.',
  );
  String get prodSugar => _s('Sugar', 'चीनी', 'साखर');
  String get prodSugarDesc => _s(
    'Fine grain white sugar. Pure and natural sweetener for daily use.',
    'बारीक दाने वाली सफेद चीनी। रोज़ाना उपयोग के लिए शुद्ध और प्राकृतिक मिठास।',
    'बारीक दाण्याची पांढरी साखर. दैनंदिन वापरासाठी शुद्ध आणि नैसर्गिक गोडवा.',
  );
  String get prodSalt => _s('Iodized Salt', 'आयोडीन नमक', 'आयोडीनयुक्त मीठ');
  String get prodSaltDesc => _s(
    'Iodized crystal salt. Essential mineral for daily cooking.',
    'आयोडीन युक्त क्रिस्टल नमक। रोज़ाना खाना पकाने के लिए आवश्यक खनिज।',
    'आयोडीनयुक्त स्फटिक मीठ. दैनंदिन स्वयंपाकासाठी आवश्यक खनिज.',
  );
  String get prodMustardOil => _s('Mustard Oil', 'सरसों का तेल', 'मोहरीचे तेल');
  String get prodMustardOilDesc => _s(
    'Cold-pressed pure mustard oil. Ideal for pickles and traditional cooking.',
    'कोल्ड प्रेस्ड शुद्ध सरसों का तेल। अचार और पारंपरिक खाना पकाने के लिए आदर्श।',
    'कोल्ड-प्रेस्ड शुद्ध मोहरीचे तेल. लोणचे आणि पारंपारिक स्वयंपाकासाठी आदर्श.',
  );
  String get prodChanaDal => _s('Chana Dal', 'चना दाल', 'हरभरा डाळ');
  String get prodChanaDalDesc => _s(
    'Split chickpea dal. Great for halwa, dal, and savory snacks.',
    'विभाजित चना दाल। हलवा, दाल और नमकीन नाश्ते के लिए बढ़िया।',
    'विभाजित हरभरा डाळ. हलवा, डाळ आणि चवदार खाद्यपदार्थांसाठी उत्तम.',
  );

  // Vegetables
  String get prodTomatoes => _s('Fresh Tomatoes', 'ताजे टमाटर', 'ताजे टोमॅटो');
  String get prodTomatoesDesc => _s(
    'Farm fresh red tomatoes. Perfect for curries and salads.',
    'खेत से ताजे लाल टमाटर। करी और सलाद के लिए उत्तम।',
    'शेतातील ताजे लाल टोमॅटो. करी आणि सॅलडसाठी उत्तम.',
  );
  String get prodOnions => _s('Onions', 'प्याज', 'कांदा');
  String get prodOnionsDesc => _s(
    'Fresh Indian onions. Essential for every kitchen.',
    'ताजे भारतीय प्याज। हर रसोई के लिए अनिवार्य।',
    'ताजे भारतीय कांदे. प्रत्येक स्वयंपाकघरासाठी आवश्यक.',
  );
  String get prodPotatoes => _s('Potatoes', 'आलू', 'बटाटे');
  String get prodPotatoesDesc => _s(
    'Fresh farm potatoes. Great for curries, fries and everyday cooking.',
    'ताजे खेत के आलू। करी, फ्राई और रोज़ाना खाना पकाने के लिए बढ़िया।',
    'ताजे शेतातील बटाटे. करी, फ्राई आणि दैनंदिन स्वयंपाकासाठी उत्तम.',
  );
  String get prodGreenCapsicum => _s('Green Capsicum', 'हरी शिमला मिर्च', 'हिरवी सिमला मिरची');
  String get prodGreenCapsicumDesc => _s(
    'Crunchy green capsicum. Rich in vitamin C and adds colour to your dishes.',
    'कुरकुरी हरी शिमला मिर्च। विटामिन C से भरपूर और आपके व्यंजनों में रंग जोड़ती है।',
    'कुरकुरीत हिरवी सिमला मिरची. व्हिटॅमिन C ने भरपूर आणि जेवणाला रंग देते.',
  );
  String get prodGinger => _s('Ginger', 'अदरक', 'आले');
  String get prodGingerDesc => _s(
    'Fresh aromatic ginger. A must-have spice for chai, curries and marinades.',
    'ताजा सुगंधित अदरक। चाय, करी और मैरिनेड के लिए एक आवश्यक मसाला।',
    'ताजे सुगंधित आले. चहा, करी आणि मॅरिनेडसाठी आवश्यक मसाला.',
  );
  String get prodGarlic => _s('Garlic', 'लहसुन', 'लसूण');
  String get prodGarlicDesc => _s(
    'Fresh garlic bulbs. Adds bold flavour to any dish and has many health benefits.',
    'ताजे लहसुन की गांठें। किसी भी व्यंजन में तीखा स्वाद जोड़ता है और कई स्वास्थ्य लाभ हैं।',
    'ताजे लसणाचे गड. कोणत्याही पदार्थात चमकदार चव येते आणि आरोग्यासाठी फायदेशीर.',
  );
  String get prodGreenChilli => _s('Green Chilli', 'हरी मिर्च', 'हिरवी मिरची');
  String get prodGreenChilliDesc => _s(
    'Fresh green chillies. Adds the perfect kick of spice to your food.',
    'ताजी हरी मिर्च। आपके खाने में मसाले का परफेक्ट तड़का लगाती है।',
    'ताज्या हिरव्या मिरच्या. तुमच्या जेवणाला मसाल्याचा योग्य तडका देतात.',
  );
  String get prodCauliflower => _s('Cauliflower', 'फूलगोभी', 'फुलकोबी');
  String get prodCauliflowerDesc => _s(
    'Fresh white cauliflower. Versatile vegetable for curries, soups and stir-fries.',
    'ताजी सफेद फूलगोभी। करी, सूप और स्टर-फ्राई के लिए बहुमुखी सब्जी।',
    'ताजी पांढरी फुलकोबी. करी, सूप आणि स्टर-फ्राईसाठी बहुउपयोगी भाजी.',
  );

  // ── Fruit Products ──────────────────────────────────────────────────────────
  String get prodMango => _s('Alphonso Mango', 'अल्फान्सो आम', 'अल्फान्सो आंबा');
  String get prodMangoDesc => _s(
    'Sweet and juicy Alphonso mangoes, the king of fruits. Rich in vitamins A and C.',
    'मीठे और रसीले अल्फान्सो आम, फलों के राजा। विटामिन A और C से भरपूर।',
    'गोड आणि रसाळ अल्फान्सो आंबे, फळांचा राजा. व्हिटॅमिन A आणि C ने भरपूर.',
  );
  String get prodBanana => _s('Banana', 'केला', 'केळी');
  String get prodBananaDesc => _s(
    'Fresh and ripe yellow bananas. Great energy source, rich in potassium.',
    'ताजे और पके पीले केले। ऊर्जा का बढ़िया स्रोत, पोटैशियम से भरपूर।',
    'ताजी आणि पिकलेली पिवळी केळी. उर्जेचा उत्तम स्रोत, पोटॅशियमने समृद्ध.',
  );
  String get prodApple => _s('Red Apple', 'लाल सेब', 'लाल सफरचंद');
  String get prodAppleDesc => _s(
    'Crisp and sweet red apples imported from Himachal Pradesh. An apple a day keeps the doctor away!',
    'हिमाचल प्रदेश से आयातित कुरकुरे और मीठे लाल सेब। एक सेब रोज डॉक्टर को दूर रखता है!',
    'हिमाचल प्रदेशातून आयात केलेली कुरकुरीत आणि गोड लाल सफरचंदे.',
  );
  String get prodGrapes => _s('Green Grapes', 'हरे अंगूर', 'हिरवी द्राक्षे');
  String get prodGrapesDesc => _s(
    'Fresh and seedless green grapes. Sweet, crunchy and perfect for snacking.',
    'ताजे और बीजरहित हरे अंगूर। मीठे, कुरकुरे और स्नैकिंग के लिए परफेक्ट।',
    'ताजी आणि बी नसलेली हिरवी द्राक्षे. गोड, कुरकुरीत आणि स्नॅकिंगसाठी परफेक्ट.',
  );
  String get prodWatermelon => _s('Watermelon', 'तरबूज', 'टरबूज');
  String get prodWatermelonDesc => _s(
    'Fresh juicy watermelon, perfect for summer. High water content keeps you hydrated.',
    'ताज़ा और रसीला तरबूज, गर्मियों के लिए परफेक्ट। उच्च जल सामग्री आपको हाइड्रेटेड रखती है।',
    'ताजे रसाळ टरबूज, उन्हाळ्यासाठी परफेक्ट. उच्च पाण्याचे प्रमाण हायड्रेटेड ठेवते.',
  );
  String get prodPapaya => _s('Papaya', 'पपीता', 'पपई');
  String get prodPapayaDesc => _s(
    'Fresh ripe papaya, rich in vitamins and digestive enzymes. Great for digestion.',
    'ताजा पका पपीता, विटामिन और पाचक एंजाइम से भरपूर। पाचन के लिए बढ़िया।',
    'ताजी पिकलेली पपई, जीवनसत्त्वे आणि पाचक एन्झाइम्सनी समृद्ध. पचनासाठी उत्तम.',
  );
  String get prodOrange => _s('Orange', 'संतरा', 'संत्रा');
  String get prodOrangeDesc => _s(
    'Fresh and juicy oranges packed with Vitamin C. Great for immunity and skin.',
    'विटामिन C से भरपूर ताजे और रसीले संतरे। रोग प्रतिरोधक क्षमता और त्वचा के लिए बढ़िया।',
    'व्हिटॅमिन C ने भरपूर ताजी आणि रसाळ संत्री. रोगप्रतिकारशक्ती आणि त्वचेसाठी उत्तम.',
  );
  String get prodPomegranate => _s('Pomegranate', 'अनार', 'डाळिंब');
  String get prodPomegranateDesc => _s(
    'Fresh and ruby-red pomegranates. Rich in antioxidants, great for heart health.',
    'ताजे और गहरे लाल अनार। एंटीऑक्सीडेंट से भरपूर, हृदय स्वास्थ्य के लिए बढ़िया।',
    'ताजी आणि माणिक-लाल डाळिंबे. अँटिऑक्सिडंट्सनी समृद्ध, हृदयाच्या आरोग्यासाठी उत्तम.',
  );

  // ─────────────────────────────────────────────
  // Category Display Names
  // ─────────────────────────────────────────────
  String get catGrocery => _s('Grocery', 'किराना', 'किराणा');
  String get catVegetables => _s('Vegetables', 'सब्जियाँ', 'भाज्या');
  String get catFruits => _s('Fruits', 'फल', 'फळे');
  String get catElectrician => _s('Electrician', 'इलेक्ट्रीशियन', 'इलेक्ट्रिशियन');
  String get catPlumber => _s('Plumber', 'प्लंबर', 'प्लंबर');
  String get catCarpenter => _s('Carpenter', 'कारपेंटर', 'सुतार');
  String get catCleaning => _s('Cleaning', 'साफ-सफाई', 'सफाई');

  // ─────────────────────────────────────────────
  // Service Provider Professions
  // ─────────────────────────────────────────────
  String get profElectrician => _s('Electrician', 'इलेक्ट्रीशियन', 'इलेक्ट्रिशियन');
  String get profPlumber => _s('Plumber', 'प्लंबर', 'प्लंबर');
  String get profCarpenter => _s('Carpenter', 'कारपेंटर', 'सुतार');
  String get profCleaningExpert => _s('Cleaning Expert', 'सफाई विशेषज्ञ', 'सफाई तज्ञ');

  // ─────────────────────────────────────────────
  // Service Provider Skills
  // ─────────────────────────────────────────────
  String get skillWiring => _s('Wiring', 'तारें लगाना', 'वायरिंग');
  String get skillAcRepair => _s('AC Repair', 'एसी मरम्मत', 'एसी दुरुस्ती');
  String get skillFanInstallation => _s('Fan Installation', 'पंखा लगाना', 'पंखा बसवणे');
  String get skillSwitchboardRepair => _s('Switchboard Repair', 'स्विचबोर्ड मरम्मत', 'स्विचबोर्ड दुरुस्ती');
  String get skillLightInstallation => _s('Light Installation', 'लाइट लगाना', 'लाइट बसवणे');
  String get skillMcbRepair => _s('MCB Repair', 'MCB मरम्मत', 'MCB दुरुस्ती');
  String get skillCompleteHouseWiring => _s('Complete House Wiring', 'पूरे घर की वायरिंग', 'संपूर्ण घर वायरिंग');
  String get skillInverterInstallation => _s('Inverter Installation', 'इन्वर्टर लगाना', 'इन्व्हर्टर बसवणे');
  String get skillPipeFitting => _s('Pipe Fitting', 'पाइप फिटिंग', 'पाईप फिटिंग');
  String get skillLeakRepair => _s('Leak Repair', 'रिसाव मरम्मत', 'गळती दुरुस्ती');
  String get skillBathroomFitting => _s('Bathroom Fitting', 'बाथरूम फिटिंग', 'बाथरूम फिटिंग');
  String get skillWaterTank => _s('Water Tank', 'पानी की टंकी', 'पाण्याची टाकी');
  String get skillTapRepair => _s('Tap Repair', 'नल मरम्मत', 'नळ दुरुस्ती');
  String get skillDrainCleaning => _s('Drain Cleaning', 'नाली सफाई', 'नाली साफसफाई');
  String get skillFurnitureMaking => _s('Furniture Making', 'फर्नीचर बनाना', 'फर्निचर बनवणे');
  String get skillWardrobe => _s('Wardrobe', 'अलमारी', 'कपाट');
  String get skillKitchenCabinet => _s('Kitchen Cabinet', 'किचन कैबिनेट', 'किचन कॅबिनेट');
  String get skillDoorRepair => _s('Door Repair', 'दरवाजा मरम्मत', 'दरवाजा दुरुस्ती');
  String get skillFurnitureRepair => _s('Furniture Repair', 'फर्नीचर मरम्मत', 'फर्निचर दुरुस्ती');
  String get skillBedMaking => _s('Bed Making', 'बिस्तर बनाना', 'पलंग बनवणे');
  String get skillTableAndChair => _s('Table & Chair', 'मेज और कुर्सी', 'टेबल आणि खुर्ची');
  String get skillDeepCleaning => _s('Deep Cleaning', 'गहरी सफाई', 'डीप क्लीनिंग');
  String get skillKitchenCleaning => _s('Kitchen Cleaning', 'किचन सफाई', 'किचन साफसफाई');
  String get skillBathroomCleaning => _s('Bathroom Cleaning', 'बाथरूम सफाई', 'बाथरूम साफसफाई');
  String get skillSofaCleaning => _s('Sofa Cleaning', 'सोफा सफाई', 'सोफा साफसफाई');
  String get skillFullHouseCleaning => _s('Full House Cleaning', 'पूरे घर की सफाई', 'संपूर्ण घर साफसफाई');
  String get skillOfficeCleaning => _s('Office Cleaning', 'ऑफिस सफाई', 'ऑफिस साफसफाई');
  String get skillPostConstructionCleaning =>
      _s('Post-Construction Cleaning', 'निर्माण के बाद सफाई', 'बांधकामानंतर साफसफाई');

  // ─────────────────────────────────────────────
  // Services Screen UI
  // ─────────────────────────────────────────────
  String get searchProviders => _s('Search providers...', 'प्रदाता खोजें...', 'प्रदाता शोधा...');
  String get noProvidersAvailable =>
      _s('No service providers available', 'कोई सेवा प्रदाता उपलब्ध नहीं', 'कोणते सेवा प्रदाता उपलब्ध नाही');
  String get checkBackLater => _s('Check back later', 'बाद में जांचें', 'नंतर तपासा');
  String get yearsExpSuffix => _s('yrs exp', 'वर्ष अनुभव', 'वर्षे अनुभव');
  String get yearsShort => _s('yrs', 'वर्ष', 'वर्षे');
  String get perHrSuffix => _s('/hr', '/घंटा', '/तास');
  String get searchInCategory => _s('Search in', 'में खोजें', 'मध्ये शोधा');

  // ─────────────────────────────────────────────
  // Provider Detail Review Mock Data
  // ─────────────────────────────────────────────
  String get reviewerDisplayName => _s('Rahul Sharma', 'राहुल शर्मा', 'राहुल शर्मा');
  String get reviewPostedTime => _s('2 days ago', '2 दिन पहले', '2 दिवसांपूर्वी');
  String get reviewText => _s(
    'Excellent service! Very professional and completed the work on time. Highly recommended.',
    'बेहतरीन सेवा! बहुत पेशेवर और समय पर काम पूरा किया। अत्यधिक अनुशंसित।',
    'उत्कृष्ट सेवा! अत्यंत व्यावसायिक आणि वेळेत काम पूर्ण केले. अत्यंत शिफारसीय.',
  );
}
