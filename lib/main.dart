import 'dart:io';

String? tenSP;
double soLuongMua = 0;
double donGia = 0;
double thanhTien = 0;
double soTienGiam = 0;
double thanhTienTruocThue = 0;
double thueVAT = 0;
double tongThanhToan = 0;

void main() {
  nhapThongTin();

  thanhTien = soLuongMua * donGia;

  if (thanhTien >= 1000000) {
    soTienGiam = thanhTien * 0.1;
  } else if (thanhTien < 1000000 && thanhTien >= 500000) {
    soTienGiam = thanhTien * 0.05;
  } else {
    soTienGiam = thanhTien * 0;
  };

  thanhTienTruocThue = thanhTien - soTienGiam;
  thueVAT = 0.08 * thanhTienTruocThue;
  tongThanhToan = thanhTienTruocThue + thueVAT;

  inThongTin();
}

void nhapThongTin() {
  stdout.write("Nhập tên sp: ");
  tenSP = stdin.readLineSync(); //cho phép null

  stdout.write("Nhập số lượng: ");
  soLuongMua = double.parse(stdin.readLineSync()!); //k null

  stdout.write("Nhập đơn giá ");
  donGia = double.parse(stdin.readLineSync()!); //k null
}

void inThongTin() {
  print('Tên SP: $tenSP');
  print('Số lượng: $soLuongMua');
  print('Đơn giá: $donGia');
  print('Thành tiền: $thanhTien');
  print('Số tiền giảm: $soTienGiam');
  print('Thuế VAT: $thueVAT');
  print('Tổng thanh toán: $tongThanhToan');
}
