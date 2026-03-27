USE QLKhoThuoc;

-- 1. Loại thuốc (Kháng sinh, Thực phẩm chức năng...)
CREATE TABLE LoaiThuoc (
    _maLoaiThuoc VARCHAR(50) PRIMARY KEY,
    _tenLoaiThuoc NVARCHAR(255) NOT NULL
);

-- 2. Nhà cung cấp
CREATE TABLE NhaCungCap (
    _maNhaCungCap VARCHAR(50) PRIMARY KEY,
    _tenNhaCungCap NVARCHAR(255) NOT NULL,
    _dienThoai VARCHAR(20),
    _diaChi NVARCHAR(500)
);

-- 3. Khách hàng (Cần có để quản lý liều dùng & GPP)
CREATE TABLE KhachHang (
    _maKhachHang VARCHAR(50) PRIMARY KEY,
    _hoTen NVARCHAR(255) NOT NULL,
    _dienThoai VARCHAR(20),
    _diaChi NVARCHAR(500)
);

-- 4. Nhân viên (Phân quyền đăng nhập)
CREATE TABLE NhanVien (
    _maNhanVien VARCHAR(50) PRIMARY KEY,
    _hoTen NVARCHAR(255) NOT NULL,
    _tenDangNhap VARCHAR(50) UNIQUE NOT NULL,
    _matKhau VARCHAR(255) NOT NULL,
    _quyenHan BIT NOT NULL -- 1: Admin, 0: Nhân viên
);

-- 5. Danh mục Thuốc (Thông tin chung)
CREATE TABLE Thuoc (
    _maThuoc VARCHAR(50) PRIMARY KEY,
    _loaiThuocMa VARCHAR(50) NOT NULL,
    _tenThuoc NVARCHAR(255) NOT NULL,
    _donVi NVARCHAR(50) NOT NULL, -- Viên, Vỉ, Hộp
    _hinhAnh NVARCHAR(MAX),
    _moTa NVARCHAR(MAX),
    FOREIGN KEY (_loaiThuocMa) REFERENCES LoaiThuoc(_maLoaiThuoc)
);

-- 6. Danh mục Kho
CREATE TABLE Kho (
    _maKho VARCHAR(50) PRIMARY KEY,
    _tenKho NVARCHAR(255) NOT NULL,
    _ghiChu NVARCHAR(MAX)
);