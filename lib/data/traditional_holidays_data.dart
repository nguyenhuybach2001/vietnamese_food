import 'package:flutter/material.dart';
import '../models/traditional_holiday.dart';

/// Dữ liệu các ngày lễ truyền thống Việt Nam và món ăn đặc trưng theo vùng miền.
/// Ngày tính theo âm lịch (Lunar calendar) trừ khi ghi chú khác.
final List<TraditionalHoliday> vietnameseHolidays = [
  // ============================================================
  // TẾT NGUYÊN ĐÁN (Mùng 1 tháng Giêng)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Nguyên Đán',
    description: 'Tết cổ truyền - ngày lễ lớn nhất trong năm của người Việt. '
        'Đây là dịp sum họp gia đình, tưởng nhớ tổ tiên.',
    lunarMonth: 1,
    lunarDay: 1,
    icon: Icons.card_giftcard,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Bánh chưng',
          description: 'Bánh gạo nếp hình vuông, nhân đỗ xanh và thịt lợn, gói lá dong. '
              'Biểu tượng của đất (theo truyền thuyết Lang Liêu).',
        ),
        RegionalDish(
          name: 'Thịt đông',
          description: 'Thịt chân giò hầm mềm, để đông lại thành miếng trong suốt. '
              'Ăn kèm dưa hành, rất hợp thời tiết lạnh miền Bắc.',
        ),
        RegionalDish(
          name: 'Giò lụa (Chả lụa)',
          description: 'Giò heo xay nhuyễn, gói lá chuối và luộc chín. '
              'Có mặt trên mọi mâm cỗ Tết miền Bắc.',
        ),
        RegionalDish(
          name: 'Xôi gấc',
          description: 'Xôi nấu từ gạo nếp và gấc, có màu đỏ cam đẹp mắt. '
              'Tượng trưng cho sự may mắn trong năm mới.',
        ),
        RegionalDish(
          name: 'Nem rán (Chả giò)',
          description: 'Nhân thịt, miến, nấm cuốn bánh tráng rồi chiên vàng giòn.',
        ),
        RegionalDish(
          name: 'Dưa hành',
          description: 'Hành củ muối chua, ăn kèm với bánh chưng giúp tiêu hóa tốt.',
        ),
        RegionalDish(
          name: 'Canh măng khô ninh xương',
          description: 'Nước súp xương heo ninh nhừ cùng măng lưỡi lợn khô, '
              'có vị ngọt thanh.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bánh tét',
          description: 'Bánh gạo nếp hình trụ dài, nhân đỗ xanh và thịt lợn, gói lá chuối. '
              'Phiên bản miền Trung của bánh chưng.',
        ),
        RegionalDish(
          name: 'Nem chua',
          description: 'Thịt lợn sống lên men tự nhiên với gia vị, gói lá chuối. '
              'Đặc sản Thanh Hóa - Huế.',
        ),
        RegionalDish(
          name: 'Tré',
          description: 'Tai heo, thịt đầu heo trộn gia vị, riềng, mè, gói lá chuối lên men. '
              'Đặc sản xứ Huế.',
        ),
        RegionalDish(
          name: 'Dưa món',
          description: 'Các loại củ quả (đu đủ, cà rốt, củ kiệu) muối chua ngọt, '
              'ăn kèm bánh tét.',
        ),
        RegionalDish(
          name: 'Giò bò',
          description: 'Thịt bò xay nhuyễn, gói lá chuối hấp chín. Đặc trưng Tết xứ Huế.',
        ),
        RegionalDish(
          name: 'Chả Huế',
          description: 'Thịt lợn xay nhuyễn ướp gia vị đặc trưng, hấp lá chuối.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Bánh tét',
          description: 'Tương tự miền Trung nhưng có thêm biến thể nhân chuối, nhân đậu đen. '
              'Gói lá chuối, luộc lâu.',
        ),
        RegionalDish(
          name: 'Thịt kho tàu (Thịt kho hột vịt)',
          description: 'Thịt ba chỉ kho mềm cùng trứng vịt trong nước dừa. '
              'Món ăn Tết đặc trưng nhất miền Nam.',
        ),
        RegionalDish(
          name: 'Canh khổ qua nhồi thịt',
          description: 'Mướp đắng (khổ qua) nhồi thịt heo xay, nấu canh. '
              'Với quan niệm "ăn khổ đầu năm, ngọt bùi quanh năm".',
        ),
        RegionalDish(
          name: 'Củ kiệu tôm khô',
          description: 'Củ kiệu muối chua ăn kèm tôm khô, gia vị đặc trưng Nam Bộ.',
        ),
        RegionalDish(
          name: 'Lạp xưởng',
          description: 'Xúc xích gốc Hoa phơi khô, chiên hoặc nướng. '
              'Thường ăn kèm với xôi hoặc bánh tét.',
        ),
        RegionalDish(
          name: 'Chả giò (Nem rán)',
          description: 'Phiên bản miền Nam với vỏ mỏng giòn, nhân thịt và rau củ.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT NGUYÊN TIÊU (Rằm tháng Giêng - 15/1 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Nguyên Tiêu',
    description: 'Rằm tháng Giêng, lễ Thượng Nguyên. Dân gian có câu '
        '"Cúng quanh năm không bằng rằm tháng Giêng".',
    lunarMonth: 1,
    lunarDay: 15,
    icon: Icons.lightbulb,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Bánh trôi nước',
          description: 'Bột nếp viên tròn, nhân đường, luộc nước đường gừng. '
              'Tượng trưng cho sự tròn đầy.',
        ),
        RegionalDish(
          name: 'Xôi chè',
          description: 'Mâm xôi chè cúng Phật và tổ tiên đầu năm.',
        ),
        RegionalDish(
          name: 'Mâm cỗ chay',
          description: 'Nhiều gia đình miền Bắc ăn chay rằm tháng Giêng, '
              'gồm đậu phụ, rau xào, canh rau.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bánh trôi nước',
          description: 'Tương tự miền Bắc, nhưng một số nơi dùng nhân mè đen.',
        ),
        RegionalDish(
          name: 'Chè trôi nước',
          description: 'Viên nếp lớn nhân đậu xanh, chan nước cốt dừa. Phổ biến ở Huế.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Chè trôi nước',
          description: 'Viên nếp trắng lớn, nhân đậu xanh mịn, chan nước cốt dừa béo ngậy. '
              'Rắc mè rang và nước gừng thơm.',
        ),
        RegionalDish(
          name: 'Bánh tằm bì',
          description: 'Một số gia đình gốc Hoa ăn kèm các món ngọt truyền thống.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT HÀN THỰC (3/3 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Hàn Thực',
    description: 'Ngày 3 tháng 3 âm lịch - Tết Hàn Thực. Ngày tưởng nhớ tổ tiên '
        'với phong tục làm bánh trôi, bánh chay.',
    lunarMonth: 3,
    lunarDay: 3,
    icon: Icons.rice_bowl,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Bánh trôi',
          description: 'Bột nếp trắng viên tròn, nhân viên đường phèn, luộc chín. '
              'Bánh nổi lên là chín, tượng trưng cho sự viên mãn.',
        ),
        RegionalDish(
          name: 'Bánh chay',
          description: 'Bột nếp dẻo, nhân đậu xanh, chan nước đường hoặc nước hoa bưởi.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bánh trôi',
          description: 'Tương tự miền Bắc nhưng ít phổ biến hơn. '
              'Một số nơi chuẩn bị mâm cỗ cúng tổ tiên.',
        ),
        RegionalDish(
          name: 'Bánh ít',
          description: 'Bột nếp nhân đậu xanh hoặc dừa, gói lá chuối.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Chè trôi nước',
          description: 'Miền Nam thường làm chè trôi nước với viên to hơn, nhân đậu xanh, '
              'chan nước cốt dừa, thay vì bánh trôi nhỏ như miền Bắc.',
        ),
        RegionalDish(
          name: 'Bánh ít trần',
          description: 'Bột nếp nhân tôm thịt hoặc đậu xanh dừa, không gói lá.',
        ),
      ],
    ),
  ),

  // ============================================================
  // GIỖ TỔ HÙNG VƯƠNG (10/3 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Giỗ Tổ Hùng Vương',
    description: 'Ngày 10 tháng 3 âm lịch - Ngày Quốc giỗ, tưởng nhớ công lao dựng nước '
        'của các Vua Hùng. "Dù ai đi ngược về xuôi, nhớ ngày Giỗ Tổ mùng mười tháng ba".',
    lunarMonth: 3,
    lunarDay: 10,
    icon: Icons.account_balance,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Bánh chưng',
          description: 'Biểu tượng của Đất theo truyền thuyết Lang Liêu - '
              'lễ vật dâng Vua Hùng.',
        ),
        RegionalDish(
          name: 'Bánh giầy',
          description: 'Bánh nếp trắng hình tròn, biểu tượng của Trời. '
              'Cùng bánh chưng tạo nên cặp đôi huyền thoại.',
        ),
        RegionalDish(
          name: 'Xôi',
          description: 'Xôi trắng, xôi gấc hoặc xôi đỗ dâng cúng tổ tiên.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bánh chưng / Bánh tét',
          description: 'Dâng cúng Vua Hùng, mỗi nơi theo phong tục địa phương.',
        ),
        RegionalDish(
          name: 'Xôi',
          description: 'Các loại xôi truyền thống dâng cúng.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Bánh tét',
          description: 'Phiên bản miền Nam của bánh chưng, dâng cúng Quốc Tổ.',
        ),
        RegionalDish(
          name: 'Xôi vò',
          description: 'Xôi nếp trộn đậu xanh tơi rời, ăn kèm chè.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT ĐOAN NGỌ (5/5 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Đoan Ngọ',
    description: 'Ngày 5 tháng 5 âm lịch - "Tết giết sâu bọ". Dân gian ăn trái cây, '
        'rượu nếp để trừ sâu bọ trong cơ thể.',
    lunarMonth: 5,
    lunarDay: 5,
    icon: Icons.bug_report,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Rượu nếp (Cơm rượu)',
          description: 'Xôi nếp ủ men, lên men tự nhiên. Ăn buổi sáng sớm '
              'để "giết sâu bọ" theo tín ngưỡng dân gian.',
        ),
        RegionalDish(
          name: 'Bánh tro (Bánh gio)',
          description: 'Gạo nếp ngâm nước tro, gói lá chuối hoặc lá dong. '
              'Bánh có màu nâu trong, ăn mát, chấm mật.',
        ),
        RegionalDish(
          name: 'Trái cây mùa hè',
          description: 'Mận, vải thiều, đào - các trái cây đầu mùa dâng cúng.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bánh tro (Bánh ú tro)',
          description: 'Bột nếp ngâm nước tro, gói lá tre hình chóp nhỏ. '
              'Ăn chấm đường hoặc mật ong.',
        ),
        RegionalDish(
          name: 'Chè kê',
          description: 'Kê nấu nhừ với đường, ăn mát. Đặc sản Tết Đoan Ngọ xứ Huế.',
        ),
        RegionalDish(
          name: 'Thịt vịt',
          description: 'Nhiều nơi ở miền Trung có tục ăn thịt vịt ngày 5/5.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Cơm rượu',
          description: 'Viên xôi nếp ủ men, nước ngọt tự nhiên. '
              'Miền Nam thường làm dạng viên tròn.',
        ),
        RegionalDish(
          name: 'Bánh ú nước tro',
          description: 'Gạo nếp ngâm nước tro, gói lá tre hình chóp. '
              'Nhân đậu xanh hoặc không nhân.',
        ),
        RegionalDish(
          name: 'Chè trôi nước',
          description: 'Một số gia đình miền Nam nấu chè trôi nước cúng ngày 5/5.',
        ),
      ],
    ),
  ),

  // ============================================================
  // LỄ VU LAN (15/7 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Lễ Vu Lan',
    description: 'Rằm tháng 7 âm lịch - Lễ Vu Lan báo hiếu, tưởng nhớ công ơn cha mẹ. '
        'Cũng là ngày Xá tội vong nhân (cúng cô hồn).',
    lunarMonth: 7,
    lunarDay: 15,
    icon: Icons.local_florist,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Mâm cỗ chay',
          description: 'Đậu phụ sốt cà, nem chay, rau xào thập cẩm, canh rau. '
              'Nhiều gia đình ăn chay cả ngày rằm tháng 7.',
        ),
        RegionalDish(
          name: 'Xôi chè',
          description: 'Xôi đỗ xanh, chè đậu, chè hoa cau cúng Phật và tổ tiên.',
        ),
        RegionalDish(
          name: 'Cháo trắng / Cháo hoa',
          description: 'Cháo trắng loãng cúng cô hồn (thí thực).',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Mâm cỗ chay xứ Huế',
          description: 'Huế nổi tiếng với ẩm thực chay phong phú: bún chay, '
              'cơm chay, giả mặn các loại.',
        ),
        RegionalDish(
          name: 'Bánh bèo chay',
          description: 'Bánh bèo không nhân tôm, thay bằng đậu xanh và mỡ hành.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Cỗ chay miền Nam',
          description: 'Canh chua chay, kho quẹt chay, rau luộc. '
              'Đa dạng các món chay Nam Bộ.',
        ),
        RegionalDish(
          name: 'Chè đậu',
          description: 'Chè đậu xanh, chè đậu đỏ, chè bà ba cúng rằm.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT TRUNG THU (15/8 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Trung Thu',
    description: 'Rằm tháng 8 âm lịch - Tết thiếu nhi, "Tết trông Trăng". '
        'Trẻ em rước đèn, phá cỗ, múa lân.',
    lunarMonth: 8,
    lunarDay: 15,
    icon: Icons.cake,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Bánh nướng',
          description: 'Bánh Trung thu vỏ nướng vàng, nhân thập cẩm (lạp xưởng, '
              'mứt bí, hạt dưa, lá chanh) hoặc nhân đậu xanh.',
        ),
        RegionalDish(
          name: 'Bánh dẻo',
          description: 'Bột nếp trắng mịn mướt, nhân đậu xanh hoặc hạt sen. '
              'Mềm, ngọt thanh, đặc trưng miền Bắc.',
        ),
        RegionalDish(
          name: 'Cốm',
          description: 'Cốm xanh Làng Vòng (Hà Nội), ăn cùng chuối tiêu hoặc hồng. '
              'Hương vị mùa thu đặc trưng.',
        ),
        RegionalDish(
          name: 'Hồng & Bưởi',
          description: 'Quả hồng đỏ, bưởi tươi bày mâm cỗ Trung Thu.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bánh nướng nhân thập cẩm',
          description: 'Nhân phong phú hơn kiểu Huế, đôi khi thêm trứng muối.',
        ),
        RegionalDish(
          name: 'Bánh dẻo',
          description: 'Tương tự miền Bắc nhưng ít phổ biến hơn bánh nướng.',
        ),
        RegionalDish(
          name: 'Bánh in',
          description: 'Bánh bột nếp, bột đậu xanh ép khuôn. Đặc sản Huế.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Bánh nướng nhân thập cẩm miền Nam',
          description: 'Nhân phong phú: lạp xưởng, trứng muối, đậu xanh, '
              'mỡ đường. Vỏ nướng vàng bóng.',
        ),
        RegionalDish(
          name: 'Bánh dẻo',
          description: 'Phiên bản miền Nam mềm dẻo, nhân đậu xanh sầu riêng.',
        ),
        RegionalDish(
          name: 'Bánh pía',
          description: 'Bánh vỏ xốp nhiều lớp, nhân đậu xanh sầu riêng. '
              'Đặc sản Sóc Trăng, món Trung Thu nổi tiếng.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT TRÙNG CỬU (9/9 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Trùng Cửu',
    description: 'Ngày 9 tháng 9 âm lịch - Tết Trùng Cửu (Trùng Dương). '
        'Ngày lên cao ngắm cảnh, uống rượu hoa cúc.',
    lunarMonth: 9,
    lunarDay: 9,
    icon: Icons.filter_vintage,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Rượu hoa cúc',
          description: 'Rượu ngâm hoa cúc, uống trong ngày Trùng Cửu '
              'để cầu trường thọ.',
        ),
        RegionalDish(
          name: 'Bánh cửu (Bánh cao)',
          description: 'Bánh nếp nhiều tầng, tượng trưng cho ngày lên cao.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Rượu hoa cúc',
          description: 'Tương tự miền Bắc, phong tục ít phổ biến hơn.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Rượu hoa cúc',
          description: 'Phong tục ít phổ biến ở miền Nam, chủ yếu trong cộng đồng gốc Hoa.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT TRÙNG THẬP (10/10 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Trùng Thập (Tết Cơm mới)',
    description: 'Ngày 10 tháng 10 âm lịch - Tết Cơm mới. Lễ tạ ơn trời đất '
        'sau mùa gặt, dâng lúa mới cúng tổ tiên.',
    lunarMonth: 10,
    lunarDay: 10,
    icon: Icons.grass,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Cơm mới nấu nồi đất',
          description: 'Gạo mới vụ mùa nấu nồi đất, xới cúng tổ tiên rồi cả nhà cùng ăn.',
        ),
        RegionalDish(
          name: 'Bánh giầy',
          description: 'Nếp mới giã nhuyễn, nặn hình tròn dẹt. Dâng lên tổ tiên.',
        ),
        RegionalDish(
          name: 'Cốm',
          description: 'Cốm nếp non rang thơm, đặc sản mùa gặt.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Cơm lúa mới',
          description: 'Gạo mới nấu cơm dâng cúng, tạ ơn mùa gặt.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Cơm lúa mới',
          description: 'Miền Nam cũng có phong tục nấu cơm lúa mới cúng tổ tiên.',
        ),
        RegionalDish(
          name: 'Xôi nếp mới',
          description: 'Nếp mới nấu xôi thơm, cúng tạ ơn trời đất.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẾT ÔNG CÔNG ÔNG TÁO (23/12 ÂL)
  // ============================================================
  TraditionalHoliday(
    name: 'Tết Ông Công Ông Táo',
    description: 'Ngày 23 tháng Chạp - Tiễn ông Táo về trời báo cáo Ngọc Hoàng. '
        'Thả cá chép, chuẩn bị cúng ông Công ông Táo.',
    lunarMonth: 12,
    lunarDay: 23,
    icon: Icons.set_meal,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Cá chép sống',
          description: 'Cá chép sống thả phóng sinh sau khi cúng. '
              'Biểu tượng phương tiện đưa ông Táo về trời.',
        ),
        RegionalDish(
          name: 'Xôi gấc',
          description: 'Xôi trắng hoặc xôi gấc dâng cúng.',
        ),
        RegionalDish(
          name: 'Gà luộc',
          description: 'Gà trống luộc nguyên con, dâng trên mâm cúng.',
        ),
        RegionalDish(
          name: 'Canh măng miến',
          description: 'Canh măng khô, miến dong nấu nước dùng gà.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Ngựa giấy',
          description: 'Miền Trung dùng ngựa giấy thay cá chép. '
              'Mâm cúng gồm xôi, chè, hoa quả.',
        ),
        RegionalDish(
          name: 'Xôi chè',
          description: 'Xôi và chè dâng cúng ông Táo.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Mâm cúng đơn giản',
          description: 'Miền Nam cúng ông Táo giản dị hơn, chủ yếu là xôi, chè, '
              'kẹo, bánh, trái cây.',
        ),
        RegionalDish(
          name: 'Chè trôi nước',
          description: 'Chè trôi nước nhân đậu xanh dâng cúng ông Táo.',
        ),
      ],
    ),
  ),

  // ============================================================
  // TẤT NIÊN (30/12 ÂL hoặc 29/12 nếu tháng thiếu)
  // ============================================================
  TraditionalHoliday(
    name: 'Tất Niên (Giao Thừa)',
    description: 'Đêm 30 tháng Chạp - Tất niên, cả gia đình quây quần '
        'ăn bữa cơm cuối năm, chờ đón Giao thừa.',
    lunarMonth: 12,
    lunarDay: 30,
    icon: Icons.celebration,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Mâm cỗ Tất Niên',
          description: 'Gà luộc, bánh chưng, giò lụa, nem rán, canh măng, '
              'xôi gấc, miến xào. Mâm cỗ tròn đầy, dâng cúng gia tiên.',
        ),
        RegionalDish(
          name: 'Bánh chưng',
          description: 'Bánh chưng luộc xong, bày mâm cúng Giao thừa.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Mâm cỗ Tất Niên xứ Huế',
          description: 'Nem lụi, bún bò, ram cuốn, bánh tét, chả Huế. '
              'Mâm cỗ phong phú mang đậm bản sắc cung đình.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Mâm cỗ Tất Niên miền Nam',
          description: 'Thịt kho tàu, canh khổ qua, bánh tét, chả giò, '
              'gỏi tôm thịt. Ấm cúng và phong phú.',
        ),
      ],
    ),
  ),

  // ============================================================
  // RẰM HÀNG THÁNG (Ngày rằm mùng 1)
  // ============================================================
  TraditionalHoliday(
    name: 'Ngày Rằm (15 Âm lịch hàng tháng)',
    description: 'Rằm hàng tháng - ngày cúng Phật, tổ tiên. '
        'Nhiều gia đình Việt ăn chay hoặc cúng mâm cỗ mặn.',
    lunarMonth: 0, // 0 = áp dụng cho tất cả các tháng
    lunarDay: 15,
    icon: Icons.nightlight_round,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Xôi',
          description: 'Xôi đỗ xanh, xôi gấc, xôi lạc. Dâng cúng tổ tiên ngày rằm.',
        ),
        RegionalDish(
          name: 'Gà luộc',
          description: 'Gà luộc vàng ươm, bày trên mâm cúng.',
        ),
        RegionalDish(
          name: 'Chè',
          description: 'Chè đậu xanh, chè kho. Ăn chay ngày rằm.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Bún bò chay',
          description: 'Bún chay kiểu Huế, nước dùng nấu từ rau củ.',
        ),
        RegionalDish(
          name: 'Cơm chay Huế',
          description: 'Cơm chay phong phú với nhiều món giả mặn đặc sắc.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Canh chua chay',
          description: 'Canh chua nấu từ me, thơm, đậu bắp, giá, rau om. '
              'Không dùng cá.',
        ),
        RegionalDish(
          name: 'Kho quẹt chay',
          description: 'Nước tương, đường thắng sánh, chấm rau luộc.',
        ),
      ],
    ),
  ),

  // ============================================================
  // MÙNG 1 HÀNG THÁNG (Ngày mùng 1)
  // ============================================================
  TraditionalHoliday(
    name: 'Ngày Mùng 1 (1 Âm lịch hàng tháng)',
    description: 'Mùng 1 hàng tháng - ngày đầu tháng âm lịch, '
        'nhiều gia đình cúng tổ tiên, ăn chay.',
    lunarMonth: 0, // 0 = áp dụng cho tất cả các tháng
    lunarDay: 1,
    icon: Icons.brightness_3,
    dishes: RegionalDishes(
      north: [
        RegionalDish(
          name: 'Xôi chè',
          description: 'Xôi và chè dâng cúng đầu tháng.',
        ),
        RegionalDish(
          name: 'Hoa quả',
          description: 'Mâm ngũ quả dâng cúng.',
        ),
      ],
      central: [
        RegionalDish(
          name: 'Xôi chè',
          description: 'Dâng cúng tổ tiên đầu tháng, tương tự miền Bắc.',
        ),
      ],
      south: [
        RegionalDish(
          name: 'Chè, xôi',
          description: 'Chè trôi nước hoặc xôi dâng cúng đầu tháng.',
        ),
      ],
    ),
  ),
];
