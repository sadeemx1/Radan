

bool isValidSaudiNum(String phoneNum) {
  return RegExp(r'^05[0-9]{8}$').hasMatch(phoneNum.trim());
}
