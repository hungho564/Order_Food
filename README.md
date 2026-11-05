# Order Food – Website đặt món ăn trực tuyến

Order Food là website đặt món ăn trực tuyến được xây dựng bằng **Java Servlet, JSP và MySQL**. Dự án mô phỏng quy trình khách hàng xem món ăn, tìm kiếm sản phẩm, quản lý giỏ hàng và đăng ký/đăng nhập; đồng thời cung cấp các trang quản trị sản phẩm và người dùng.

## Chức năng chính

### Khách hàng
- Xem danh sách món ăn và danh mục.
- Tìm kiếm món ăn theo tên.
- Đăng ký tài khoản và đăng nhập bằng email hoặc số điện thoại.
- Thêm món ăn vào giỏ hàng.
- Tăng, giảm số lượng hoặc xóa món ăn trong giỏ hàng.
- Xem trang xác nhận sau khi hoàn tất thao tác thanh toán.

### Quản trị viên
- Xem danh sách sản phẩm.
- Thêm, chỉnh sửa và xóa sản phẩm.
- Quản lý danh sách tài khoản người dùng.
- Thêm, chỉnh sửa và xóa tài khoản.

## Công nghệ sử dụng

| Thành phần | Công nghệ |
|---|---|
| Ngôn ngữ lập trình | Java 17 |
| Backend | Java Servlet |
| Giao diện | JSP, HTML, CSS, JavaScript |
| CSS framework / thư viện giao diện | Bootstrap, jQuery |
| Cơ sở dữ liệu | MySQL |
| Kết nối cơ sở dữ liệu | JDBC, MySQL Connector/J 8.0.29 |
| Thư viện khác | Gson 2.10.1, Jakarta JSTL 2.0 |
| Công cụ phát triển | NetBeans, Apache Ant |
| Máy chủ ứng dụng | Apache Tomcat 10 (Jakarta Servlet) |

## Cấu trúc thư mục

```text
Order_Food/
├── src/
│   └── java/
│       ├── controller/          # Servlet xử lý request của khách hàng
│       │   └── admin/            # Servlet quản trị
│       ├── data/
│       │   ├── dao/              # DAO interfaces và lớp khởi tạo DAO
│       │   ├── driver/           # Kết nối MySQL
│       │   ├── impl/             # Cài đặt các phương thức truy vấn dữ liệu
│       │   └── utils/            # Các hàm tiện ích và cấu hình
│       └── model/                # Các lớp dữ liệu Category, Product, User
├── web/
│   ├── admin/                    # Giao diện quản trị
│   ├── assets/                   # CSS, JavaScript, hình ảnh
│   ├── inc/                      # Các thành phần JSP dùng chung
│   ├── views/                    # Các trang dành cho khách hàng
│   └── META-INF/
├── nbproject/                    # Cấu hình project NetBeans
└── build.xml                     # Cấu hình build bằng Ant
```

## Yêu cầu môi trường

Cài đặt các công cụ sau trước khi chạy dự án:

- JDK 17.
- Apache NetBeans (mở được project Java Web/Ant).
- Apache Tomcat 10.
- MySQL Server và MySQL Workbench (hoặc công cụ quản lý MySQL tương đương).

## Cài đặt và chạy dự án

### 1. Clone repository

```bash
git clone https://github.com/hungho564/Order_Food.git
```

Mở thư mục `Order_Food` bằng NetBeans.

### 2. Tạo cơ sở dữ liệu MySQL

Tạo database có tên:

```sql
CREATE DATABASE order_food
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
```

Ứng dụng đang truy vấn các bảng `products`, `categories` và `users`. Cấu trúc cột được sử dụng trong mã nguồn:

- `products`: `id`, `name`, `description`, `image`, `price`, `category_id`, `quantity`.
- `categories`: `id`, `name`, `parent_id`.
- `users`: `id`, `name`, `email`, `phone`, `password`, `address`, `role`.

> **Lưu ý:** Repository hiện chưa kèm file SQL tạo bảng và dữ liệu mẫu. Bạn cần tự tạo các bảng với những cột tương ứng trước khi chạy ứng dụng.

### 3. Cấu hình kết nối MySQL

Mở file:

```text
src/java/data/utils/Constants.java
```

Cập nhật thông tin kết nối cho phù hợp với máy của bạn:

```java
public static final String DB_URL = "jdbc:mysql://localhost:3306/order_food";
public static final String USER = "root";
public static final String PASS = "";
```

Hãy thay `USER` và `PASS` bằng tài khoản MySQL đang sử dụng.

### 4. Kiểm tra thư viện và máy chủ

Project sử dụng MySQL Connector/J, Gson và Jakarta JSTL. Nếu NetBeans báo thiếu thư viện, hãy kiểm tra lại các thư viện trong project và cấu hình Tomcat 10.

### 5. Build và chạy

- Chọn project `Order_Food` trong NetBeans.
- Chọn **Clean and Build** để build project.
- Chọn **Run** để triển khai lên Apache Tomcat.
- Truy cập:

```text
http://localhost:8080/Order_Food/
```

Nếu trang chủ chưa được cấu hình làm trang mặc định, truy cập trực tiếp:

```text
http://localhost:8080/Order_Food/home
```

## Ghi chú

- Đây là dự án học tập/thực hành xây dựng website đặt món ăn.
- Chức năng thanh toán hiện thể hiện trang xác nhận hoàn tất và xóa giỏ hàng; mã nguồn chưa thể hiện tích hợp cổng thanh toán trực tuyến.
- Cần có database và dữ liệu phù hợp thì các chức năng đọc/ghi sản phẩm, danh mục và tài khoản mới hoạt động.
- Một số cấu hình cần được điều chỉnh phù hợp với môi trường triển khai thực tế.
