/// Dữ liệu món ăn theo mùa, tháng, thời tiết – chia theo 3 miền Bắc, Trung, Nam.
///
/// Mùa ở Việt Nam:
/// - Miền Bắc: 4 mùa rõ rệt (Xuân, Hạ, Thu, Đông)
/// - Miền Trung: Mùa khô (1–8), Mùa mưa (9–12)
/// - Miền Nam: Mùa khô (11–4), Mùa mưa (5–10)
library;

class SeasonalDish {
  final String name;
  final String description;
  final String category; // 'main', 'soup', 'snack', 'drink', 'dessert'
  final String region; // 'north', 'central', 'south'
  final List<int> months; // Các tháng phù hợp (1-12)
  final List<String> weather; // 'hot', 'cold', 'rainy', 'cool', 'humid'
  final String? tempRange; // Mô tả nhiệt độ phù hợp, ví dụ: '<20°C', '>30°C'
  final String icon;
  final List<String>? ingredients; // Nguyên liệu
  final List<String>? steps; // Các bước nấu
  final String? servings; // Khẩu phần (ví dụ: '4 người')
  final String? prepTime; // Thời gian chuẩn bị
  final String? cookTime; // Thời gian nấu

  const SeasonalDish({
    required this.name,
    required this.description,
    required this.category,
    required this.region,
    required this.months,
    required this.weather,
    this.tempRange,
    required this.icon,
    this.ingredients,
    this.steps,
    this.servings,
    this.prepTime,
    this.cookTime,
  });
}


// ============================================================
// HÀM TIỆN ÍCH
// ============================================================

/// Xác định mùa theo tháng và vùng miền
String getSeasonName(int month, String region) {
  if (region == 'north') {
    if (month >= 2 && month <= 4) return 'Mùa Xuân';
    if (month >= 5 && month <= 7) return 'Mùa Hạ';
    if (month >= 8 && month <= 10) return 'Mùa Thu';
    return 'Mùa Đông';
  } else if (region == 'central') {
    if (month >= 1 && month <= 8) return 'Mùa Khô';
    return 'Mùa Mưa';
  } else {
    if (month >= 11 || month <= 4) return 'Mùa Khô';
    return 'Mùa Mưa';
  }
}

/// Gợi ý thời tiết dựa trên tháng và vùng miền
List<String> estimateWeather(int month, String region) {
  if (region == 'north') {
    if (month == 12 || month == 1 || month == 2) return ['cold'];
    if (month >= 3 && month <= 4) return ['cool'];
    if (month >= 5 && month <= 9) return ['hot', 'humid'];
    return ['cool'];
  } else if (region == 'central') {
    if (month >= 9 && month <= 12) return ['rainy', 'cold'];
    if (month >= 5 && month <= 8) return ['hot'];
    return ['cool'];
  } else {
    if (month >= 5 && month <= 10) return ['rainy', 'humid'];
    return ['hot'];
  }
}

/// Ước lượng nhiệt độ trung bình (°C) theo tháng và vùng miền
int estimateTemperature(int month, String region) {
  if (region == 'north') {
    const temps = [0, 17, 18, 21, 25, 29, 32, 33, 32, 29, 26, 22, 18];
    return temps[month];
  } else if (region == 'central') {
    const temps = [0, 21, 23, 25, 28, 30, 33, 34, 34, 30, 27, 24, 22];
    return temps[month];
  } else {
    const temps = [0, 27, 28, 30, 32, 31, 30, 29, 29, 28, 28, 27, 27];
    return temps[month];
  }
}

/// Mô tả thời tiết bằng tiếng Việt
String weatherDescription(List<String> weather, int temp) {
  final parts = <String>[];
  for (var w in weather) {
    switch (w) {
      case 'hot':
        parts.add('Nóng');
        break;
      case 'cold':
        parts.add('Lạnh');
        break;
      case 'rainy':
        parts.add('Mưa');
        break;
      case 'cool':
        parts.add('Mát mẻ');
        break;
      case 'humid':
        parts.add('Ẩm');
        break;
    }
  }
  return '${parts.join(", ")} • ~$temp°C';
}

/// Icon thời tiết
String weatherIcon(List<String> weather) {
  if (weather.contains('rainy')) return '🌧️';
  if (weather.contains('cold')) return '❄️';
  if (weather.contains('hot')) return '☀️';
  if (weather.contains('cool')) return '🌤️';
  if (weather.contains('humid')) return '🌫️';
  return '🌤️';
}

// ============================================================
// DỮ LIỆU MÓN ĂN THEO MÙA
// ============================================================

final List<SeasonalDish> allSeasonalDishes = [
  // ========================================
  //  MIỀN BẮC
  // ========================================

  // --- MÙA ĐÔNG (Tháng 11, 12, 1, 2) - Lạnh ---
  const SeasonalDish(
    name: 'Phở bò',
    description: 'Nước dùng xương bò ninh 12 tiếng, bánh phở mềm, thịt tái/chín. '
        'Món quốc hồn quốc túy, đặc biệt hợp sáng đông lạnh.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 10, 11, 12],
    weather: ['cold', 'cool'],
    tempRange: '<25°C',
    icon: '🍜',
  ),
  const SeasonalDish(
    name: 'Bún thang',
    description: 'Bún nước dùng gà trong, tôm khô, trứng tráng, giò lụa thái chỉ. '
        'Tinh tế, nhẹ nhàng – đặc trưng Hà Nội.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4],
    weather: ['cool', 'cold'],
    icon: '🍲',
  ),
  const SeasonalDish(
    name: 'Lẩu riêu cua',
    description: 'Nước riêu cua đồng chua cay, ăn kèm bún, rau sống, đậu phụ rán, '
        'giò sống. Thích hợp ăn quây quần ngày lạnh.',
    category: 'main',
    region: 'north',
    months: [10, 11, 12, 1, 2],
    weather: ['cold'],
    tempRange: '<20°C',
    icon: '🫕',
  ),
  const SeasonalDish(
    name: 'Chả cá Lã Vọng',
    description: 'Cá lăng tẩm nghệ nướng trên than, ăn kèm bún, rau thì là, hành lá, '
        'đậu phộng rang, mắm tôm.',
    category: 'main',
    region: 'north',
    months: [1, 2, 11, 12],
    weather: ['cold'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Thịt nấu đông',
    description: 'Chân giò, tai heo, nấm hương hầm nhừ rồi để đông lại. '
        'Ăn với dưa hành – chỉ có mùa đông mới ngon.',
    category: 'main',
    region: 'north',
    months: [11, 12, 1, 2],
    weather: ['cold'],
    tempRange: '<18°C',
    icon: '🥶',
  ),
  const SeasonalDish(
    name: 'Bánh cuốn Thanh Trì',
    description: 'Bánh tráng mỏng mướt, nhân thịt nấm, chấm nước mắm chua ngọt. '
        'Ăn sáng kinh điển Hà Nội.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🥟',
  ),

  // --- MÙA XUÂN (Tháng 2, 3, 4) - Mát mẻ ---
  const SeasonalDish(
    name: 'Bún ốc',
    description: 'Ốc luộc/xào trong nước dùng cà chua chua cay. '
        'Xuân ấm là mùa ốc béo nhất.',
    category: 'main',
    region: 'north',
    months: [2, 3, 4, 5],
    weather: ['cool'],
    icon: '🐌',
  ),
  const SeasonalDish(
    name: 'Nem cuốn (Gỏi cuốn miền Bắc)',
    description: 'Bánh đa nem cuốn giò, rau sống, bún. Mát mẻ, hợp ngày xuân se lạnh.',
    category: 'snack',
    region: 'north',
    months: [2, 3, 4, 5],
    weather: ['cool'],
    icon: '🌯',
  ),

  // --- MÙA HÈ (Tháng 5, 6, 7, 8, 9) - Nóng ---
  const SeasonalDish(
    name: 'Bún chả Hà Nội',
    description: 'Chả thịt lợn nướng than hoa, bún tươi, rau sống, nước chấm chua ngọt. '
        'Hương vị mùa hè Hà Nội.',
    category: 'main',
    region: 'north',
    months: [4, 5, 6, 7, 8, 9],
    weather: ['hot', 'humid'],
    icon: '🥩',
  ),
  const SeasonalDish(
    name: 'Bún đậu mắm tôm',
    description: 'Bún lá, đậu phụ rán giòn, chả cốm, mắm tôm Gia Thiều. '
        'Món hè phố cổ không thể thiếu.',
    category: 'main',
    region: 'north',
    months: [4, 5, 6, 7, 8, 9],
    weather: ['hot'],
    icon: '🫘',
  ),
  const SeasonalDish(
    name: 'Chè sắn / Chè đậu đen',
    description: 'Chè mát lạnh giải nhiệt mùa hè. Sắn dẻo nước cốt dừa hoặc đậu đen đường phèn.',
    category: 'dessert',
    region: 'north',
    months: [5, 6, 7, 8, 9],
    weather: ['hot'],
    tempRange: '>28°C',
    icon: '🍧',
  ),
  const SeasonalDish(
    name: 'Nộm (Gỏi) đu đủ',
    description: 'Đu đủ xanh bào mỏng trộn rau răm, đậu phộng, nước mắm chua ngọt. '
        'Thanh mát giải nhiệt.',
    category: 'snack',
    region: 'north',
    months: [5, 6, 7, 8],
    weather: ['hot', 'humid'],
    icon: '🥗',
  ),
  const SeasonalDish(
    name: 'Trà đá / Trà chanh',
    description: 'Trà xanh đá lạnh hoặc trà chanh – giải khát kinh điển vỉa hè Hà Nội mùa hè.',
    category: 'drink',
    region: 'north',
    months: [5, 6, 7, 8, 9],
    weather: ['hot'],
    icon: '🧊',
  ),

  // --- MÙA THU (Tháng 8, 9, 10) - Mát ---
  const SeasonalDish(
    name: 'Cốm Làng Vòng',
    description: 'Cốm nếp non rang thơm, gói lá sen. Ăn cùng chuối tiêu trứng cuốc. '
        'Hương vị đặc trưng mùa thu Hà Nội.',
    category: 'snack',
    region: 'north',
    months: [8, 9, 10, 11],
    weather: ['cool'],
    icon: '🌾',
  ),
  const SeasonalDish(
    name: 'Chả rươi',
    description: 'Rươi (giun biển) trộn trứng, thì là, vỏ quýt chiên giòn. '
        'Chỉ có từ tháng 9-11 khi rươi vào mùa.',
    category: 'main',
    region: 'north',
    months: [9, 10, 11],
    weather: ['cool', 'cold'],
    icon: '🍳',
  ),

  // ========================================
  //  MIỀN TRUNG
  // ========================================

  // --- MÙA KHÔ (Tháng 1-8) ---
  const SeasonalDish(
    name: 'Mì Quảng',
    description: 'Mì sợi vàng nghệ, nước dùng sánh, tôm, thịt, trứng cút, đậu phộng. '
        'Đặc sản Đà Nẵng - Quảng Nam.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🍜',
  ),
  const SeasonalDish(
    name: 'Bún bò Huế',
    description: 'Nước dùng xương heo, bò, sả, ruốc, ớt đỏ au. Bò tái, giò heo, chả cua. '
        'Cay nồng đặc trưng cung đình.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'rainy', 'hot'],
    icon: '🌶️',
  ),
  const SeasonalDish(
    name: 'Bánh bèo, bánh nậm, bánh lọc',
    description: 'Bộ ba bánh Huế: bèo (nhân tôm), nậm (nhân tôm thịt gói lá chuối), '
        'lọc (bột trong nhân tôm thịt). Thanh nhẹ buổi chiều.',
    category: 'snack',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8],
    weather: ['cool', 'hot'],
    icon: '🫔',
  ),
  const SeasonalDish(
    name: 'Cao lầu Hội An',
    description: 'Mì sợi dày dai, nước ít, thịt xá xíu, rau sống, crouton giòn. '
        'Nước ngâm mì từ tro cây Cù Lao Chàm.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6],
    weather: ['cool', 'hot'],
    icon: '🥡',
  ),
  const SeasonalDish(
    name: 'Cơm hến Huế',
    description: 'Cơm nguội trộn hến xào, rau sống, đậu phộng, mắm ruốc, ớt. '
        'Bình dân nhưng tinh tế.',
    category: 'main',
    region: 'central',
    months: [3, 4, 5, 6, 7, 8],
    weather: ['hot'],
    icon: '🐚',
  ),
  const SeasonalDish(
    name: 'Nem lụi Huế',
    description: 'Thịt heo xay quấn sả nướng than, cuốn bánh tráng rau sống, '
        'chấm nước lèo đậu phộng.',
    category: 'snack',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cool', 'hot'],
    icon: '🥢',
  ),

  // --- MÙA MƯA (Tháng 9-12) ---
  const SeasonalDish(
    name: 'Cháo lòng / Cháo vịt',
    description: 'Cháo nóng hổi ăn kèm lòng heo hoặc vịt luộc. '
        'Ấm bụng ngày mưa lạnh miền Trung.',
    category: 'main',
    region: 'central',
    months: [9, 10, 11, 12, 1, 2],
    weather: ['rainy', 'cold'],
    tempRange: '<25°C',
    icon: '🥣',
  ),
  const SeasonalDish(
    name: 'Bánh canh cá lóc',
    description: 'Bánh canh bột gạo dày, nước dùng cá lóc ngọt lừ. '
        'Ấm áp cho mùa mưa miền Trung.',
    category: 'main',
    region: 'central',
    months: [9, 10, 11, 12],
    weather: ['rainy', 'cold'],
    icon: '🍲',
  ),
  const SeasonalDish(
    name: 'Chè bắp Huế',
    description: 'Bắp (ngô) nấu nước cốt dừa, đường, bột năng. '
        'Ngọt dịu, thơm mùi dừa – ăn nóng hay lạnh đều được.',
    category: 'dessert',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🌽',
  ),

  // ========================================
  //  MIỀN NAM
  // ========================================

  // --- MÙA KHÔ (Tháng 11-4) - Nóng ---
  const SeasonalDish(
    name: 'Hủ tiếu Nam Vang',
    description: 'Hủ tiếu nước dùng xương heo trong, tôm, thịt, gan. '
        'Ăn sáng phổ biến nhất Sài Gòn.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid'],
    icon: '🍜',
  ),
  const SeasonalDish(
    name: 'Cơm tấm sườn bì chả',
    description: 'Gạo tấm tơi, sườn nướng than, bì (da heo trộn thính), '
        'chả trứng hấp. Mắm ớt tỏi. Bữa sáng Sài Gòn.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🍚',
  ),
  const SeasonalDish(
    name: 'Gỏi cuốn tôm thịt',
    description: 'Bánh tráng cuốn tôm luộc, thịt heo, bún, rau sống. '
        'Chấm nước tương đậu phộng. Thanh mát giải nhiệt.',
    category: 'snack',
    region: 'south',
    months: [1, 2, 3, 4, 11, 12],
    weather: ['hot'],
    tempRange: '>30°C',
    icon: '🌯',
  ),
  const SeasonalDish(
    name: 'Bánh mì Sài Gòn',
    description: 'Ổ bánh mì giòn, nhân pate, chả, đồ chua, dưa leo, rau mùi, ớt. '
        'Món ăn đường phố nổi tiếng thế giới.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🥖',
  ),
  const SeasonalDish(
    name: 'Bò lá lốt',
    description: 'Thịt bò xay cuốn lá lốt nướng than. Thơm nức mũi, '
        'ăn kèm bánh hỏi hoặc bún, rau sống.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool'],
    icon: '🥬',
  ),
  const SeasonalDish(
    name: 'Chè ba màu',
    description: 'Đậu đỏ, đậu xanh, rau câu, nước cốt dừa, đá bào. '
        'Giải nhiệt mùa khô Sài Gòn.',
    category: 'dessert',
    region: 'south',
    months: [1, 2, 3, 4, 11, 12],
    weather: ['hot'],
    tempRange: '>30°C',
    icon: '🍨',
  ),
  const SeasonalDish(
    name: 'Nước mía / Nước dừa',
    description: 'Nước mía ép tươi hoặc dừa tươi – giải khát mùa nóng Sài Gòn.',
    category: 'drink',
    region: 'south',
    months: [1, 2, 3, 4, 5, 11, 12],
    weather: ['hot'],
    icon: '🥥',
  ),

  // --- MÙA MƯA (Tháng 5-10) - Ẩm ---
  const SeasonalDish(
    name: 'Lẩu mắm miền Tây',
    description: 'Nước lẩu mắm cá linh/cá sặc nấu sánh, rau đồng (bông điên điển, '
        'rau nhút, bông súng), tôm, cá, mực.',
    category: 'main',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy', 'humid'],
    icon: '🫕',
  ),
  const SeasonalDish(
    name: 'Canh chua cá lóc',
    description: 'Canh me chua, thơm, giá, bạc hà, cá lóc đồng. '
        'Đặc trưng miền Tây mùa nước nổi.',
    category: 'soup',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy', 'humid'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Cá kho tộ',
    description: 'Cá lóc hoặc cá basa kho mặn ngọt trong nồi đất, nước màu dừa. '
        'Ăn kèm cơm trắng, canh rau.',
    category: 'main',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy'],
    icon: '🏺',
  ),
  const SeasonalDish(
    name: 'Bánh xèo miền Nam',
    description: 'Vỏ bột gạo nghệ giòn rụm, nhân tôm, thịt, giá đỗ. '
        'Cuốn rau rừng, chấm nước mắm chua ngọt.',
    category: 'main',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy'],
    icon: '🥞',
  ),
  const SeasonalDish(
    name: 'Cháo lòng Sài Gòn',
    description: 'Cháo gạo nhuyễn nóng, lòng heo giòn sần sật. '
        'Ăn kèm quẩy, hành phi. Ấm bụng ngày mưa.',
    category: 'main',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy'],
    tempRange: '<28°C',
    icon: '🥣',
  ),
  const SeasonalDish(
    name: 'Bò kho bánh mì',
    description: 'Thịt bò hầm cà rốt, khoai tây, sả, quế. Chan cùng bánh mì hoặc bún. '
        'Đậm đà cho ngày mưa.',
    category: 'main',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['rainy', 'cool'],
    icon: '🥘',
  ),
  const SeasonalDish(
    name: 'Sữa đậu nành nóng',
    description: 'Sữa đậu nành tươi uống nóng, thơm ngọt. '
        'Ăn kèm quẩy (giò chéo quẩy) buổi sáng mưa.',
    category: 'drink',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy'],
    icon: '☕',
  ),

  // ========================================
  //  MÓN ĂN CHUNG (PHỔ BIẾN CẢ 3 MIỀN)
  // ========================================
  const SeasonalDish(
    name: 'Phở gà',
    description: 'Nước dùng gà trong ngọt, bánh phở mềm, thịt gà xé. '
        'Nhẹ nhàng, hợp khi thời tiết mát mẻ.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 9, 10, 11, 12],
    weather: ['cool', 'cold'],
    icon: '🐔',
  ),
  const SeasonalDish(
    name: 'Bún riêu cua',
    description: 'Riêu cua đồng, cà chua, đậu phụ, mắm tôm. '
        'Chua cay ấm bụng – phổ biến cả ba miền.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 9, 10, 11, 12],
    weather: ['cool', 'cold'],
    icon: '🦀',
  ),

  // ============================================================
  // MÓN ĂN HÀNG NGÀY – NẤU TẠI NHÀ
  // ============================================================

  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  //  MIỀN BẮC – MÓN CƠM NHÀ
  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  // --- Món kho ---
  const SeasonalDish(
    name: 'Thịt kho tàu (miền Bắc)',
    description: 'Thịt ba chỉ kho nước mắm, nước hàng (đường thắng), trứng cút hoặc trứng gà. '
        'Ăn với cơm trắng, dưa cải muối.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🥘',
  ),
  const SeasonalDish(
    name: 'Cá kho riềng',
    description: 'Cá trắm hoặc cá chép kho với riềng, nghệ, nước mắm. '
        'Đặc trưng miền Bắc, thơm riềng dân dã.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Cá kho làng Vũ Đại',
    description: 'Cá trắm đen kho trong nồi đất, nước chè xanh, riềng, galangal. '
        'Kho lửa nhỏ cả ngày – đặc sản Hà Nam.',
    category: 'main',
    region: 'north',
    months: [10, 11, 12, 1, 2],
    weather: ['cold'],
    icon: '🏺',
  ),
  const SeasonalDish(
    name: 'Đậu phụ kho',
    description: 'Đậu phụ rán vàng kho nước mắm, hành lá. Bình dân, rẻ tiền, dễ nấu.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🧈',
  ),
  const SeasonalDish(
    name: 'Thịt bò kho gừng',
    description: 'Thịt bò xào kho với gừng tươi, nước mắm, tiêu. '
        'Đậm vị, ấm bụng ngày lạnh.',
    category: 'main',
    region: 'north',
    months: [10, 11, 12, 1, 2, 3],
    weather: ['cold', 'cool'],
    icon: '🥩',
  ),

  // --- Canh ---
  const SeasonalDish(
    name: 'Canh cua mồng tơi',
    description: 'Cua đồng giã nấu với mồng tơi, mướp. Nước canh ngọt tự nhiên. '
        'Món canh mùa hè miền Bắc kinh điển.',
    category: 'soup',
    region: 'north',
    months: [5, 6, 7, 8, 9],
    weather: ['hot', 'humid'],
    icon: '🦀',
  ),
  const SeasonalDish(
    name: 'Canh rau muống luộc',
    description: 'Rau muống luộc vắt chanh, chấm nước mắm tỏi ớt. '
        'Nước rau muống xanh mát – món hàng ngày bình dị nhất.',
    category: 'soup',
    region: 'north',
    months: [5, 6, 7, 8, 9],
    weather: ['hot', 'humid'],
    icon: '🥬',
  ),
  const SeasonalDish(
    name: 'Canh bí đao nấu xương',
    description: 'Bí đao nấu xương heo, nước trong ngọt mát. '
        'Giải nhiệt mùa hè.',
    category: 'soup',
    region: 'north',
    months: [5, 6, 7, 8, 9],
    weather: ['hot'],
    icon: '🥒',
  ),
  const SeasonalDish(
    name: 'Canh cải cúc thịt bằm',
    description: 'Cải cúc (tần ô) nấu thịt bằm, nước canh trong ngọt thơm. '
        'Hợp mùa đông se lạnh.',
    category: 'soup',
    region: 'north',
    months: [10, 11, 12, 1, 2, 3],
    weather: ['cold', 'cool'],
    icon: '🥗',
  ),
  const SeasonalDish(
    name: 'Canh sườn nấu su su',
    description: 'Sườn non nấu su su, cà rốt. Nước ngọt xương, '
        'rau su su giòn mát – rất phổ biến bữa cơm Bắc.',
    category: 'soup',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🥣',
  ),
  const SeasonalDish(
    name: 'Riêu cá',
    description: 'Cá quả giã nhuyễn nấu với cà chua, thì là. '
        'Nước riêu thơm ngọt, ăn bún hoặc cơm.',
    category: 'soup',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🐟',
  ),

  // --- Xào ---
  const SeasonalDish(
    name: 'Rau muống xào tỏi',
    description: 'Rau muống xào lửa lớn với tỏi băm, nước mắm. '
        'Giòn xanh, thơm tỏi – món xào "quốc dân" miền Bắc.',
    category: 'main',
    region: 'north',
    months: [4, 5, 6, 7, 8, 9],
    weather: ['hot', 'humid'],
    icon: '🥬',
  ),
  const SeasonalDish(
    name: 'Thịt bò xào cần tỏi',
    description: 'Bò thái mỏng xào cần tây, tỏi, tiêu. '
        'Lửa lớn, xào nhanh để bò mềm không dai.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🥩',
  ),
  const SeasonalDish(
    name: 'Đậu phụ sốt cà chua',
    description: 'Đậu phụ rán vàng, sốt cà chua cùng hành lá. '
        'Bữa cơm chay bình dân, ngon miệng.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🍅',
  ),
  const SeasonalDish(
    name: 'Trứng chiên (Trứng rán)',
    description: 'Trứng gà đánh tan rán vàng giòn cạnh, mềm trong. '
        'Có thể thêm hành lá, cà chua, nấm.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🍳',
  ),
  const SeasonalDish(
    name: 'Trứng đúc thịt',
    description: 'Trứng gà trộn thịt băm, mộc nhĩ, hành tây, rán chín vàng. '
        'Cắt miếng ăn cơm – nhanh gọn bổ dưỡng.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🥚',
  ),
  const SeasonalDish(
    name: 'Giá đỗ xào thịt bò',
    description: 'Giá đỗ xào lửa lớn với thịt bò thái lát, hành lá. '
        'Nhanh, giòn, bổ dưỡng.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🌱',
  ),

  // --- Luộc / Hấp ---
  const SeasonalDish(
    name: 'Gà luộc lá chanh',
    description: 'Gà ta luộc chín, da vàng ươm, chấm muối tiêu chanh lá chanh thái chỉ. '
        'Thịt ngọt, da giòn – chuẩn bữa cơm gia đình.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🐔',
  ),
  const SeasonalDish(
    name: 'Tôm / Cua luộc',
    description: 'Tôm sú hoặc cua luộc nước muối gừng. Chấm muối tiêu chanh. '
        'Giữ nguyên vị ngọt tự nhiên.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🦐',
  ),

  // --- Món khác ---
  const SeasonalDish(
    name: 'Cà pháo muối',
    description: 'Cà pháo muối mặn hoặc muối xổi, ăn kèm cơm canh. '
        'Dân dã miền Bắc, giòn giòn vị mắm.',
    category: 'snack',
    region: 'north',
    months: [5, 6, 7, 8, 9],
    weather: ['hot', 'humid'],
    icon: '🍆',
  ),
  const SeasonalDish(
    name: 'Dưa cải muối',
    description: 'Cải bẹ xanh muối chua tự nhiên. Ăn kèm thịt luộc, '
        'cá kho – không thể thiếu bữa cơm mùa đông.',
    category: 'snack',
    region: 'north',
    months: [10, 11, 12, 1, 2],
    weather: ['cold'],
    icon: '🥬',
  ),
  const SeasonalDish(
    name: 'Thịt luộc chấm mắm',
    description: 'Thịt ba chỉ hoặc thịt nạc vai luộc, thái mỏng. '
        'Chấm mắm tôm hoặc mắm chanh tỏi ớt.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🥓',
  ),
  const SeasonalDish(
    name: 'Miến xào lòng gà',
    description: 'Miến dong xào với lòng gà (mề, tim, gan), nấm mèo, hành lá. '
        'Nhanh gọn, thơm quấn.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot'],
    icon: '🍝',
  ),
  const SeasonalDish(
    name: 'Thịt rang cháy cạnh',
    description: 'Thịt ba chỉ thái miếng rang với nước mắm, đường, tỏi. '
        'Cháy cạnh thơm phức, ngọt mặn vừa.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cold', 'cool', 'hot', 'humid'],
    icon: '🍖',
  ),
  const SeasonalDish(
    name: 'Mướp đắng nhồi thịt',
    description: 'Mướp đắng (khổ qua) xắt khúc, nhồi thịt heo xay, nấu canh. '
        'Thanh nhiệt, giải độc mùa hè.',
    category: 'soup',
    region: 'north',
    months: [5, 6, 7, 8],
    weather: ['hot', 'humid'],
    icon: '🥒',
  ),

  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  //  MIỀN TRUNG – MÓN CƠM NHÀ
  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  // --- Món kho ---
  const SeasonalDish(
    name: 'Cá nục kho',
    description: 'Cá nục tươi kho mặn ngọt với nước mắm, ớt, tiêu. '
        'Cơm nhà xứ biển miền Trung.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy', 'cold'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Thịt heo kho tộ',
    description: 'Thịt ba chỉ kho nồi đất với nước mắm, nước hàng. '
        'Ăn cơm trắng nóng.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy', 'cold'],
    icon: '🥘',
  ),
  const SeasonalDish(
    name: 'Cá bống kho tiêu',
    description: 'Cá bống kho mặn với tiêu đen nhiều. '
        'Đặc trưng xứ Quảng, ăn cơm ngon vô cùng.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🐡',
  ),

  // --- Canh ---
  const SeasonalDish(
    name: 'Canh rau tập tàng',
    description: 'Hỗn hợp đọt rau tự nhiên (rau sam, rau dền, mồng tơi, rau má) '
        'nấu canh tôm hoặc thịt bằm. Mát bổ.',
    category: 'soup',
    region: 'central',
    months: [4, 5, 6, 7, 8],
    weather: ['hot'],
    icon: '🌿',
  ),
  const SeasonalDish(
    name: 'Canh hến nấu bầu',
    description: 'Hến xào nấu với bầu, nước canh ngọt thanh tự nhiên. '
        'Giải nhiệt mùa nóng miền Trung.',
    category: 'soup',
    region: 'central',
    months: [4, 5, 6, 7, 8],
    weather: ['hot'],
    icon: '🐚',
  ),
  const SeasonalDish(
    name: 'Canh mướp nấu tôm',
    description: 'Mướp hương nấu tôm tươi, nước canh ngọt thanh. '
        'Nhẹ nhàng, dễ ăn cho bữa cơm hè.',
    category: 'soup',
    region: 'central',
    months: [5, 6, 7, 8],
    weather: ['hot'],
    icon: '🥒',
  ),

  // --- Xào ---
  const SeasonalDish(
    name: 'Bông bí xào tỏi',
    description: 'Bông bí non xào tỏi lửa lớn, giòn ngọt. '
        'Rau nhà vườn miền Trung quanh năm.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool'],
    icon: '🌸',
  ),
  const SeasonalDish(
    name: 'Mực xào hành tây',
    description: 'Mực tươi xào hành tây, ớt chuông, nước mắm. '
        'Vùng biển miền Trung hải sản tươi sống.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🦑',
  ),

  // --- Khác ---
  const SeasonalDish(
    name: 'Trứng vịt lộn',
    description: 'Trứng vịt lộn luộc ăn kèm rau răm, muối tiêu chanh. '
        'Ăn nhẹ buổi tối. Phổ biến cả 3 miền.',
    category: 'snack',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy', 'cold'],
    icon: '🥚',
  ),
  const SeasonalDish(
    name: 'Tôm rim mặn ngọt',
    description: 'Tôm tươi rim nước mắm, đường, tỏi, tiêu. '
        'Ngọt mặn đậm đà ăn cơm.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🦐',
  ),
  const SeasonalDish(
    name: 'Đậu que xào thịt bò',
    description: 'Đậu que (đậu cô ve) xào thịt bò tỏi. '
        'Xanh giòn, bổ dưỡng cho bữa cơm nhà.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool'],
    icon: '🫛',
  ),
  const SeasonalDish(
    name: 'Gà kho gừng',
    description: 'Gà ta chặt miếng kho gừng tươi, nước mắm, đường. '
        'Ấm bụng, thơm gừng – rất hợp mùa mưa.',
    category: 'main',
    region: 'central',
    months: [9, 10, 11, 12, 1, 2],
    weather: ['rainy', 'cold'],
    icon: '🐔',
  ),
  const SeasonalDish(
    name: 'Thịt xào lăn',
    description: 'Thịt ba chỉ xào với sả, nghệ, nước cốt dừa, ớt. '
        'Đặc trưng xứ Quảng, đậm đà.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🍖',
  ),
  const SeasonalDish(
    name: 'Cá chiên xù',
    description: 'Cá phi lê tẩm bột chiên giòn, chấm tương ớt. '
        'Trẻ em miền Trung rất thích.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🐟',
  ),

  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  //  MIỀN NAM – MÓN CƠM NHÀ
  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

  // --- Món kho ---
  const SeasonalDish(
    name: 'Thịt kho trứng nước dừa',
    description: 'Thịt ba chỉ kho trứng vịt trong nước dừa tươi. Mềm, ngọt, béo. '
        'Món "quốc dân" cơm nhà miền Nam.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🥘',
  ),
  const SeasonalDish(
    name: 'Cá lóc kho tiêu',
    description: 'Cá lóc đồng kho mặn ngọt tiêu đen. '
        'Cơm nhà miền Tây, ăn kèm rau sống.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Tôm kho tàu',
    description: 'Tôm sú kho mặn ngọt nước mắm, đường, tỏi. '
        'Vỏ tôm giòn, thịt ngọt đậm.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🦐',
  ),
  const SeasonalDish(
    name: 'Sườn non kho mắm',
    description: 'Sườn non heo kho nước mắm, tỏi, đường, tiêu. '
        'Ngọt mặn đậm đà, ăn cơm trắng.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🍖',
  ),

  // --- Canh ---
  const SeasonalDish(
    name: 'Canh chua cá kèo',
    description: 'Canh chua me, giá, bạc hà, rau om nấu cá kèo tươi. '
        'Đặc sản đồng bằng sông Cửu Long.',
    category: 'soup',
    region: 'south',
    months: [5, 6, 7, 8, 9, 10],
    weather: ['rainy', 'humid'],
    icon: '🥣',
  ),
  const SeasonalDish(
    name: 'Canh bầu nấu tôm',
    description: 'Bầu nấu tôm tươi, nước ngọt thanh mát. '
        'Hạ nhiệt cho mùa khô nóng miền Nam.',
    category: 'soup',
    region: 'south',
    months: [1, 2, 3, 4, 11, 12],
    weather: ['hot'],
    icon: '🫛',
  ),
  const SeasonalDish(
    name: 'Canh bí đỏ nấu tôm khô',
    description: 'Bí đỏ nấu tôm khô, ngọt bùi, thơm tôm. '
        'Bổ dưỡng quanh năm.',
    category: 'soup',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🎃',
  ),
  const SeasonalDish(
    name: 'Canh khổ qua nhồi thịt',
    description: 'Mướp đắng nhồi thịt heo xay, nấu canh nước trong. '
        '"Ăn khổ trước, ngọt sau" – triết lý Nam Bộ.',
    category: 'soup',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid'],
    icon: '🥒',
  ),

  // --- Xào ---
  const SeasonalDish(
    name: 'Rau muống xào tỏi (miền Nam)',
    description: 'Rau muống xào tỏi, dầu hào. '
        'Giòn xanh, béo nhẹ kiểu Nam Bộ.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🥬',
  ),
  const SeasonalDish(
    name: 'Bông thiên lý xào thịt bò',
    description: 'Bông thiên lý (bông lý) xào thịt bò, tỏi. '
        'Hương thơm nhẹ, giòn mát đặc trưng Nam Bộ.',
    category: 'main',
    region: 'south',
    months: [3, 4, 5, 6, 7, 8],
    weather: ['hot', 'humid'],
    icon: '🌼',
  ),
  const SeasonalDish(
    name: 'Mướp xào trứng',
    description: 'Mướp hương xào trứng gà, hành lá. Nhanh gọn, ngọt thanh, nhẹ bụng.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🥒',
  ),
  const SeasonalDish(
    name: 'Đậu bắp xào tỏi',
    description: 'Đậu bắp (okra) xào tỏi, nhớt nhẹ, giòn ngọt. '
        'Rau quen thuộc bữa cơm miền Nam.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid'],
    icon: '🌿',
  ),

  // --- Luộc / Hấp / Nướng ---
  const SeasonalDish(
    name: 'Cá lóc nướng trui',
    description: 'Cá lóc đồng nướng nguyên con trên rơm rạ. '
        'Cuốn bánh tráng rau sống, chấm mắm nêm. Đậm chất miền Tây.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🔥',
  ),
  const SeasonalDish(
    name: 'Gà nướng muối ớt',
    description: 'Gà ta nướng muối ớt, da giòn vàng, thịt mềm thấm vị. '
        'Ăn kèm xôi hoặc cơm.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🍗',
  ),
  const SeasonalDish(
    name: 'Thịt luộc cuốn bánh tráng',
    description: 'Thịt ba chỉ luộc thái mỏng, cuốn bánh tráng rau sống, chấm mắm nêm. '
        'Bữa cơm miền Nam giản dị.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid'],
    icon: '🥓',
  ),

  // --- Khác ---
  const SeasonalDish(
    name: 'Kho quẹt',
    description: 'Nước mắm, đường, tỏi, hành thắng sánh trong nồi đất. '
        'Chấm rau luộc, dưa leo. Bình dân nhưng gây nghiện.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🫕',
  ),
  const SeasonalDish(
    name: 'Cá chiên mắm tỏi',
    description: 'Cá phi lê chiên giòn, rưới mắm tỏi ớt chua ngọt. '
        'Đơn giản mà ngon.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Đậu hũ chiên sả ớt',
    description: 'Đậu hũ non chiên giòn, xào sả ớt. Chay mà đưa cơm.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🧈',
  ),
  const SeasonalDish(
    name: 'Bắp cải cuốn thịt hấp',
    description: 'Bắp cải cuốn thịt heo xay, hấp chín. Chấm nước mắm tỏi ớt. '
        'Nhẹ nhàng, lành mạnh.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🥬',
  ),
  const SeasonalDish(
    name: 'Sườn xào chua ngọt',
    description: 'Sườn non chiên xào cùng tương cà, giấm, đường, dưa leo, cà chua, dứa. '
        'Trẻ em rất thích.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🍖',
  ),
  const SeasonalDish(
    name: 'Cơm chiên dương châu',
    description: 'Cơm nguội chiên với trứng, lạp xưởng, tôm, đậu Hà Lan, cà rốt. '
        'Bữa tối nhanh gọn cho cả nhà.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🍚',
  ),
  const SeasonalDish(
    name: 'Bún mắm',
    description: 'Nước dùng mắm cá linh đậm đà, bún tươi, tôm, mực, thịt quay, chả cá. '
        'Đặc sản miền Tây sông nước.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'humid', 'rainy'],
    icon: '🍜',
  ),

  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  //  MÓN TRÁNG MIỆNG & ĐỒ UỐNG – CẢ 3 MIỀN
  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  const SeasonalDish(
    name: 'Chè đậu xanh',
    description: 'Đậu xanh nấu nhừ với đường, nước cốt dừa. '
        'Ăn nóng mùa đông, ăn lạnh mùa hè.',
    category: 'dessert',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy', 'humid'],
    icon: '🍮',
  ),
  const SeasonalDish(
    name: 'Rau má đậu xanh',
    description: 'Rau má xay sinh tố với đậu xanh, đá, đường. '
        'Giải nhiệt, thanh lọc cơ thể mùa nóng.',
    category: 'drink',
    region: 'south',
    months: [3, 4, 5, 6, 7, 8],
    weather: ['hot', 'humid'],
    tempRange: '>30°C',
    icon: '🥤',
  ),
  const SeasonalDish(
    name: 'Sinh tố bơ',
    description: 'Bơ sáp xay đá, sữa đặc. Béo ngậy, ngọt mát. '
        'Tráng miệng mùa bơ chín (tháng 5-8).',
    category: 'drink',
    region: 'south',
    months: [5, 6, 7, 8],
    weather: ['hot', 'humid'],
    icon: '🥑',
  ),
  const SeasonalDish(
    name: 'Chè bưởi',
    description: 'Cùi bưởi tách sợi nấu đường, nước cốt dừa, bột báng. '
        'Tráng miệng miền Bắc quanh năm.',
    category: 'dessert',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool'],
    icon: '🍊',
  ),
  const SeasonalDish(
    name: 'Sữa chua nếp cẩm',
    description: 'Sữa chua tự làm phủ nếp cẩm (nếp than) lên men. '
        'Chua ngọt, bổ dưỡng – đặc trưng Hà Nội.',
    category: 'dessert',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'cold'],
    icon: '🍦',
  ),
  const SeasonalDish(
    name: 'Chè Huế (chè 36 kiểu)',
    description: 'Huế nổi tiếng với hàng chục loại chè: chè khoai dẻo, chè bột lọc heo quay, '
        'chè đậu ván, chè hạt sen long nhãn...',
    category: 'dessert',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy', 'cold'],
    icon: '🍧',
  ),
  const SeasonalDish(
    name: 'Thịt lợn quay',
    description: 'Thịt heo quay giòn bì, mỡ màng, thơm mùi ngũ vị hương. '
        'Ăn kèm kiệu muối, dưa hành hoặc bánh hỏi.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🐖',
  ),
  const SeasonalDish(
    name: 'Vịt quay',
    description: 'Vịt quay lá mắc mật hoặc ngũ vị hương, da giòn, thịt ngọt. '
        'Món ăn đãi tiệc hoặc cơm gia đình phổ biến.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🦆',
  ),
  const SeasonalDish(
    name: 'Cá rán (Cá chiên)',
    description: 'Cá chép, cá rô hoặc cá điêu hồng chiên vàng giòn. '
        'Chấm nước mắm gừng hoặc mắm tỏi ớt.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🐟',
  ),
  const SeasonalDish(
    name: 'Cá hấp gừng hành',
    description: 'Cá hấp cùng gừng, hành lá, nấm mèo. '
        'Thanh đạm, giữ nguyên vị ngọt của cá.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cool', 'rainy'],
    icon: '🥣',
  ),
  const SeasonalDish(
    name: 'Sườn nướng mật ong',
    description: 'Sườn non nướng mật ong, thơm phức, màu sắc bắt mắt. '
        'Món khoái khẩu của cả người lớn và trẻ em.',
    category: 'main',
    region: 'north',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['cool', 'hot', 'rainy'],
    icon: '🍖',
  ),
  // Miền Trung
  const SeasonalDish(
    name: 'Thịt lợn quay',
    description: 'Thịt heo quay giòn bì. Ăn kèm dưa hường, kiệu muối đặc trưng miền Trung.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🐖',
  ),
  const SeasonalDish(
    name: 'Cá rán (Cá chiên)',
    description: 'Cá biển hoặc cá sông chiên giòn, chấm mắm tỏi ớt cay nồng.',
    category: 'main',
    region: 'central',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🐟',
  ),
  // Miền Nam
  const SeasonalDish(
    name: 'Thịt lợn quay',
    description: 'Thịt heo quay giòn bì. Ăn kèm bánh hỏi, rau sống, nước mắm pha.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🐖',
  ),
  const SeasonalDish(
    name: 'Vịt quay Sài Gòn',
    description: 'Vịt quay kiểu Hoa, da bóng đỏ, thịt thơm mềm. Ăn kèm bánh mì hoặc mì.',
    category: 'main',
    region: 'south',
    months: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    weather: ['hot', 'cold', 'cool', 'rainy'],
    icon: '🦆',
  ),
];

/// Lọc món ăn phù hợp theo tháng và vùng miền
List<SeasonalDish> getDishesByMonthAndRegion(int month, String region) {
  return allSeasonalDishes.where((dish) {
    return dish.months.contains(month) && dish.region == region;
  }).toList();
}

/// Lọc món ăn phù hợp theo thời tiết
List<SeasonalDish> getDishesByWeather(int month, String region) {
  final currentWeather = estimateWeather(month, region);
  return allSeasonalDishes.where((dish) {
    if (dish.region != region) return false;
    if (!dish.months.contains(month)) return false;
    return dish.weather.any((w) => currentWeather.contains(w));
  }).toList();
}

/// Lấy tất cả món ăn phù hợp cho ngày hôm nay theo vùng miền
List<SeasonalDish> getTodayDishes(String region) {
  final month = DateTime.now().month;
  return getDishesByMonthAndRegion(month, region);
}
