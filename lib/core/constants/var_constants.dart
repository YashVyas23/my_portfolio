class VarConstants {
  static double height = 0.0;
  static double width = 0.0;
  static String? appName;
  static String? packageName;
  static String? version;
  static String? buildNumber;
  static String? shareResult;
  static bool? showLoader;

  static List<String> alphabates = [
    'Aa',
    'Bb',
    'Cc',
    'Dd',
    'Ee',
    'Ff',
    'Gg',
    'Hh',
    'Ii',
    'Jj',
    'Kk',
    'Ll',
    'Mm',
    'Nn',
    'Oo',
    'Pp',
    'Qq',
    'Rr',
    'Ss',
    'Tt',
    'Uu',
    'Vv',
    'Ww',
    'Xx',
    'Yy',
    'Zz'
  ];
}

String getFileType(String url) {
  final ext = url.split('.').last;
  if (ext == 'svg') {
    return 'svg';
  }
  if (ext == 'png' || ext == 'jpg' || ext == 'jpeg' || ext == 'webp') {
    return 'image';
  }
  return ext;
}

List getAlphabetsByIndex(int index) {
  const alphabets = [
    'a',
    'b',
    'c',
    'd',
    'e',
    'f',
    'g',
    'h',
    'i',
    'j',
    'k',
    'l',
    'm',
    'n',
    'o',
    'p',
    'q',
    'r',
    's',
    't',
    'u',
    'v',
    'w',
    'x',
    'y',
    'z'
  ];

  int start = index * 4;
  int end = start + 4;

  if (start >= alphabets.length) {}

  end = end > alphabets.length ? alphabets.length : end;

  return alphabets.sublist(start, end);
}

List getNumbersByRange(String range) {
  // if (range == '1-10') {
  return [
    {
      'number': 1,
      'en': 'One',
      'he': 'वन',
      'hi': 'एक',
    },
    {
      'number': 2,
      'en': 'Two',
      'he': 'टू',
      'hi': 'दो',
    },
    {
      'number': 3,
      'en': 'Three',
      'he': 'थ्री',
      'hi': 'तीन',
    },
    {
      'number': 4,
      'en': 'Four',
      'he': 'फोर',
      'hi': 'चार',
    },
    {
      'number': 5,
      'en': 'Five',
      'he': 'फाइव',
      'hi': 'पांच',
    },
    {
      'number': 6,
      'en': 'Six',
      'he': 'सिक्स',
      'hi': 'छह',
    },
    {
      'number': 7,
      'en': 'Seven',
      'he': 'सेवेन',
      'hi': 'सात',
    },
    {
      'number': 8,
      'en': 'Eight',
      'he': 'एट',
      'hi': 'आठ',
    },
    {
      'number': 9,
      'en': 'Nine',
      'he': 'नाइन',
      'hi': 'नौ',
    },
    {
      'number': 10,
      'en': 'Ten',
      'he': 'टेन',
      'hi': 'दस',
    },
  ];
  // }
  // if (range == '11-20') {
  //   return List.generate(10, (index) => index + 11);
  // }
  // if (range == '21-30') {
  //   return List.generate(10, (index) => index + 21);
  // }
  // return [];
}
