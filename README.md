# Giới thiệu

script bash giám sát máy chủ.

## Chức năng chính

Script thực hiện các kiểm tra sau:

- Kiểm tra mức sử dụng CPU
- Kiểm tra mức sử dụng RAM
- Kiểm tra mức sử dụng ổ đĩa cài đặt `/`
- Kiểm tra trạng thái dịch vụ `nginx`
- Gửi email cảnh báo nếu có chỉ số vượt ngưỡng hoặc dịch vụ ngừng hoạt động

## Thông tin cấu hình

- `EMAIL`: địa chỉ email nhận cảnh báo
- `CPU_THRESHOLD`: ngưỡng cảnh báo CPU (%)
- `RAM_THRESHOLD`: ngưỡng cảnh báo RAM (%)
- `DISK_THRESHOLD`: ngưỡng cảnh báo ổ đĩa (%)
- `SERVICE_NAME`: tên dịch vụ cần kiểm tra

## Cách hoạt động

1. Lấy tên máy chủ và thời gian hiện tại.
2. Đọc mức sử dụng CPU, RAM và ổ đĩa.
3. So sánh các giá trị với ngưỡng cấu hình.
4. Kiểm tra trạng thái dịch vụ `nginx` bằng `systemctl`.
5. Nếu có lỗi, xây dựng nội dung cảnh báo và gửi email.

## Yêu cầu

- Chạy trên hệ thống Linux hỗ trợ `top`, `free`, `df`, và `systemctl`
- Có lệnh `mail` để gửi email

## Lưu ý

Bạn có thể thay đổi giá trị ngưỡng và tên dịch vụ theo nhu cầu thực tế.


## hướng dẫn sử dụng
### cài đặt công cụ gửi mail
   #### sudo apt update
   #### sudo apt install mailutils msmtp msmtp-mta -y
   #### mail --version

### Cấu hình gửi mail SMTP
   sudo nano /etc/msmtprc
   #### defaults
   #### auth           on
   #### tls            on
   #### tls_trust_file /etc/ssl/certs/ca-certificates.crt
   #### logfile        /var/log/msmtp.log

   #### account        default
   #### host           smtp.gmail.com
   #### port           587
   #### from           your_email@gmail.com
   #### user           your_email@gmail.com
   #### password       your_app_password
### Tự động chạy bằng Cron Job
   */5 * * * * /path_script

