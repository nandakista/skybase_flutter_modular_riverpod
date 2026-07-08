enum OtpSendType {
  email('EMAIL'),
  wa('WA');

  final String value;

  const OtpSendType(this.value);

  static OtpSendType fromString(String value) {
    return switch (value) {
      'EMAIL' => OtpSendType.email,
      'WA' => OtpSendType.wa,
      _ => OtpSendType.email,
    };
  }
}
