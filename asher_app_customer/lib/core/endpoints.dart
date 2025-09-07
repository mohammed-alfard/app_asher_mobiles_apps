import 'dart:io';

class Endpoints {
  static String baseUrl = Platform.isIOS
      ? 'https://172.20.10.3:7170'
      : 'https://172.20.10.3:7170';
  static const String authenticate = '/User/Authenticate';
  static const String generateOTP = '/User/GenerateOTP';
  static const String agreeToTermsAndPoliciesBasedOnRoleAsync =
      '/User/AgreeToTermsAndPoliciesBasedOnRole';
  static const String completeUserDate = '/User/CompleteUserDate';
  static const String getUserData = '/User/LoadUserData';
  static const String getCities = '/Ad/GetCities';
  static const String getHomeScrennForMobileApp =
      '/Ad/GetHomeScrennForMobileApp';
  static String getAdForCustomerById(String id) =>
      '/Ad/GetAdForCustomerById/$id';
  static const String getAllAds = '/Ad/GetAllAds';
  static const String addAd = '/Ad/AddAds';
  static const String getAllAdForOwner = '/Ad/GetAllAdForOwner';
  static String getOneAdForOwner(String id) => '/Ad/GetOneAdForOwner/$id';
  static const String changeAdStatus = '/Ad/ChangeAdStatus';
  static const String getBesyDateByAdId = '/Ad/GetBesyDateByAdId';
  static const String addBookedDateByProvider = '/Ad/AddBookedDateByProvider';
  static String deleteBesyDate(String id) => '/Ad/DeleteBesyDate/$id';
  static const String chatHub = '/chathub';
  static const String getUserChatRooms = '/Chat/GetUserRooms';
  static const String getMessagesRoom = '/Chat/GetMessagesRoom';
  static const String chatSendMessage = '/Chat/SendMessage';

  static const String createBooking = '/Ad/CreateBooking';
  static const String refreshToken = '/User/RefreshToken';

  static const String getBookingsCustomer = '/Ad/GetBookingsCustomer';
  static String detectionChatRoomId(String providerId) =>
      '/Chat/DetectionChatRoomId/$providerId';
  static const String registerAdReview = '/Ad/RegisterAdReview';
  static const String getWalletInformation = '/Finance/GetWalletInformation';
  static const String getProviderGuests = '/Ad/GetProviderGuests';
}
