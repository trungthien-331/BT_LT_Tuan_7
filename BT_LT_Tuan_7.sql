DROP PROCEDURE SP_Them_Khoa;
/
DROP TABLE KHOA;
/
CREATE TABLE KHOA (
    MaKhoa VARCHAR2(10) PRIMARY KEY,
    TenKhoa VARCHAR2(50),
    DienThoai VARCHAR2(15)
);
/
CREATE OR REPLACE PROCEDURE SP_Them_Khoa(
    p_MaKhoa VARCHAR2,
    p_TenKhoa VARCHAR2,
    p_DienThoai VARCHAR2
)
IS
BEGIN
    INSERT INTO KHOA
    VALUES (p_MaKhoa, p_TenKhoa, p_DienThoai);
END;
/

CREATE OR REPLACE PROCEDURE SP_Them_Khoa
(
    p_makhoa VARCHAR2,
    p_tenkhoa VARCHAR2,
    p_dienthoai VARCHAR2
)
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM KHOA
    WHERE TenKhoa = p_tenkhoa;

    IF v_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Ten khoa da ton tai!');
    ELSE
        INSERT INTO KHOA
        VALUES (p_makhoa, p_tenkhoa, p_dienthoai);

        DBMS_OUTPUT.PUT_LINE('Them thanh cong!');
        COMMIT;
    END IF;
END;
/
BEGIN
    SP_Them_Khoa('K01','CNTT','0123456789');
END;
/
-- bai 2
CREATE OR REPLACE PROCEDURE SP_Them_Lop
(
    p_malop      IN VARCHAR2,
    p_tenlop     IN VARCHAR2,
    p_khoa       IN VARCHAR2,
    p_heDT       IN VARCHAR2,
    p_namhoc     IN NUMBER,
    p_makhoa     IN VARCHAR2
)
IS
    v_count_lop   NUMBER := 0;
    v_count_khoa  NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count_lop
    FROM LOP
    WHERE TenLop = p_tenlop;
    IF v_count_lop > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Ten lop da ton tai!');
        RETURN;
    END IF;

    SELECT COUNT(*) INTO v_count_khoa
    FROM KHOA
    WHERE MaKhoa = p_makhoa;
    IF v_count_khoa = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Ma khoa khong ton tai!');
        RETURN;
    END IF;
    INSERT INTO LOP VALUES
    (p_malop, p_tenlop, p_khoa, p_heDT, p_namhoc, p_makhoa);
    DBMS_OUTPUT.PUT_LINE('Them lop thanh cong!');
    COMMIT;
END;
/
-- Bai 3
CREATE OR REPLACE PROCEDURE SP_Them_Khoa_V2
(
    p_makhoa    IN VARCHAR2,
    p_tenkhoa   IN VARCHAR2,
    p_dienthoai IN VARCHAR2,
    p_kq        OUT NUMBER
)
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM KHOA
    WHERE TenKhoa = p_tenkhoa;

    IF v_count > 0 THEN
        p_kq := 0;
    ELSE
        INSERT INTO KHOA VALUES (p_makhoa, p_tenkhoa, p_dienthoai);
        p_kq := 1;
        COMMIT;
    END IF;
END;
/

-- Bai 4 
CREATE OR REPLACE PROCEDURE SP_Them_Lop_V2
(
    p_malop      IN VARCHAR2,
    p_tenlop     IN VARCHAR2,
    p_khoa       IN VARCHAR2,
    p_heDT       IN VARCHAR2,
    p_namhoc     IN NUMBER,
    p_makhoa     IN VARCHAR2,
    p_kq         OUT NUMBER
)
IS
    v_count_lop   NUMBER := 0;
    v_count_khoa  NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count_lop
    FROM LOP
    WHERE TenLop = p_tenlop;

    IF v_count_lop > 0 THEN
        p_kq := 0;
        RETURN;
    END IF;

    SELECT COUNT(*) INTO v_count_khoa
    FROM KHOA
    WHERE MaKhoa = p_makhoa;

    IF v_count_khoa = 0 THEN
        p_kq := 1;
        RETURN;
    END IF;

    INSERT INTO LOP VALUES
    (p_malop, p_tenlop, p_khoa, p_heDT, p_namhoc, p_makhoa);

    p_kq := 2;
    COMMIT;
END;
/

-- Phiếu BT 2 
CREATE TABLE tblChucVu
(
    MaCV VARCHAR2(10) PRIMARY KEY,
    TenCV VARCHAR2(50)
);

CREATE TABLE tblNhanVien
(
    MaNV VARCHAR2(10) PRIMARY KEY,
    MaCV VARCHAR2(10),
    TenNV VARCHAR2(50),
    NgaySinh DATE,
    LuongCanBan NUMBER,
    NgayCong NUMBER,
    PhuCap NUMBER,
    CONSTRAINT FK_NV_CV
        FOREIGN KEY (MaCV)
        REFERENCES tblChucVu(MaCV)
);


-- a) SP_Them_Nhan_Vien
CREATE OR REPLACE PROCEDURE SP_Them_Nhan_Vien
(
    p_manv VARCHAR2,
    p_macv VARCHAR2,
    p_tennv VARCHAR2,
    p_ngaysinh DATE,
    p_luongcb NUMBER,
    p_ngaycong NUMBER,
    p_phucap NUMBER
)
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM tblChucVu
    WHERE MaCV = p_macv;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('MaCV khong ton tai!');
    ELSE
        INSERT INTO tblNhanVien
        VALUES (p_manv, p_macv, p_tennv,
                p_ngaysinh, p_luongcb,
                p_ngaycong, p_phucap);

        DBMS_OUTPUT.PUT_LINE('Them nhan vien thanh cong!');
        COMMIT;
    END IF;
END;
/
-- Cap Nhat SP_Nhan_Vien 
CREATE OR REPLACE PROCEDURE SP_CapNhat_Nhan_Vien
(
    p_manv IN VARCHAR2,
    p_macv IN VARCHAR2,
    p_tennv IN VARCHAR2,
    p_ngaysinh IN DATE,
    p_luongcb IN NUMBER,
    p_ngaycong IN NUMBER,
    p_phucap IN NUMBER
)
IS
    v_count NUMBER := 0;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM tblChucVu
    WHERE MaCV = p_macv;

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('MaCV khong ton tai!');
    ELSE
        UPDATE tblNhanVien
        SET MaCV = p_macv,
            TenNV = p_tennv,
            NgaySinh = p_ngaysinh,
            LuongCanBan = p_luongcb,
            NgayCong = p_ngaycong,
            PhuCap = p_phucap
        WHERE MaNV = p_manv;

        DBMS_OUTPUT.PUT_LINE('Cap nhat thanh cong!');
        COMMIT;
    END IF;
END;
/
-- SP_LuongNV
CREATE OR REPLACE PROCEDURE SP_LuongNV
IS
    v_luong NUMBER;
BEGIN
    FOR r IN (SELECT MaNV, TenNV,
                     (LuongCanBan * NgayCong + PhuCap) AS Luong
              FROM tblNhanVien)
    LOOP
        DBMS_OUTPUT.PUT_LINE(
            r.MaNV || ' - ' || r.TenNV ||
            ' - Luong: ' || r.Luong);
    END LOOP;
END;
/


