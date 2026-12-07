# HACHIHI AIR — MVP 0.1
Windows 10/11 x64. Cài .NET 10 SDK trên máy build, chạy BUILD.cmd. Chép dist/HACHIHI_AIR.exe sang máy sử dụng (không cần SDK). Cho phép firewall mạng Private nếu Windows hỏi; không mở Public. Điện thoại cùng LAN quét QR, PC duyệt kết nối. QR hết hạn 5 phút, tạo lại bằng nút. File nhận ở Downloads/HACHIHI AIR. File chia sẻ do PC chọn, mọi phiên được duyệt đều xem được danh sách đó. Ngắt tất cả thiết bị để thu hồi quyền. HTTP không mã hóa.

## Giới hạn MVP
Chưa build/test Windows thực tế. Chưa có SQLite, lịch sử bền vững, tray, quản lý từng thiết bị, duyệt thư mục, kiểm tra hash đối chiếu phía gửi, resume sau reload/restart, dọn file part tự động, chọn card mạng. Upload chunk 8 MiB, tối đa 20 GiB, resume trong tab hiện tại. Download trên mobile dùng blob tối đa 200 MiB; chưa đáp ứng download lớn trên mobile. Không dùng production trước khi kiểm thử và hardening. File part bỏ dở cần dọn thủ công khi app đã đóng. Chỉ dùng LAN tin cậy. Không mở port router.

## V0.2
- Giao diện Desktop mới, danh sách thiết bị và duyệt kết nối không popup.
- QR tự đổi khi nhận yêu cầu; yêu cầu hết hạn sau 2 phút.
- Tab nhật ký và hướng dẫn; nhập link Google Forms và lưu cạnh EXE (feedback-url.txt).
- Trạng thái kết nối dựa trên phiên 30 phút, chưa có heartbeat realtime.
- File chia sẻ vẫn dùng chung cho mọi phiên đã duyệt; chưa có tiến độ Desktop hay gửi riêng từng thiết bị.
- Chưa build/test trên Windows.

## V0.3
- Bảng thiết bị, chọn dòng rồi duyệt/từ chối/mở thư mục/ngắt kết nối/gửi file.
- QR dùng chung trong 5 phút, nhiều thiết bị có thể yêu cầu đồng thời; vẫn phải duyệt từng phiên.
- Thư mục nhận theo loại thiết bị và mã trình duyệt lưu localStorage (xóa dữ liệu trình duyệt hoặc đổi địa chỉ máy chủ có thể tạo mã mới). Không phải định danh phần cứng.
- Gửi file riêng theo phiên được chọn; tối đa 3 chunk upload đồng thời toàn máy chủ.
- Chưa build/test Windows; trạng thái kết nối dựa vào phiên, không phải phát hiện mất mạng tức thời. Số file nhận tính theo phiên. Chưa có SQLite.

## V0.4 Multimedia
- Chọn nhiều file và bổ sung nhiều lượt vào hàng đợi; gửi lại cùng file được.
- Camera dùng trình chọn ảnh native; screenshot chọn từ thư viện hoặc dán nếu trình duyệt hỗ trợ.
- Ghi âm trực tiếp chỉ khi browser cấp microphone trong secure context. HTTP LAN mặc định không hỗ trợ; ghi bằng app điện thoại rồi chọn File ghi âm.
- Sáng/tối lưu riêng trên Windows và trình duyệt. Chưa kiểm thử WPF thực tế.
- Giữ nguyên giới hạn download và resume của V0.3. Không thêm HTTPS trong bản này.

## V0.5 hotfix
- Chặn request pairing đồng thời trên mobile; server gộp yêu cầu đang chờ theo browser ID. Kết nối lại sau khi duyệt cần duyệt lại nếu mất session. Không dùng IP để gộp.
- Không ghi màu vào Brush đã frozen; style header/trạng thái dùng bản sao (màu style có thể không đổi hoàn toàn khi đổi theme).
- Camera trực tiếp và MediaRecorder cần HTTPS được điện thoại tin cậy. HTTP dùng trình chọn capture, hệ điều hành có thể chỉ mở thư viện.
- HTTPS tùy chọn: đặt lan.pfx cạnh EXE, đặt biến môi trường AIR_CERT_PASSWORD trước khi chạy. Chứng chỉ phải có SAN IP LAN hiện tại và chuỗi CA được điện thoại tin cậy. Khi có PFX, QR dùng HTTPS port 8480–8489. Cho phép port tương ứng trên firewall Private. Không bỏ qua cảnh báo chứng chỉ. Không có PFX thì chạy HTTP như cũ. Chưa cung cấp CA/chứng chỉ tự động.
- Chưa build/test Windows hoặc thiết bị thật.

## V0.6
HTTP mặc định; HTTPS chỉ bật nếu AIR_ENABLE_HTTPS=1 và có lan.pfx. HTTP bind IPv4 Any, từ chối IP không thuộc dải private/loopback. Ưu tiên card mạng có gateway. Nếu QR không mở, kiểm tra IP, Wi-Fi isolation và firewall. Chạy FIX-LAN.cmd bằng Administrator sau khi build, chỉ áp dụng Private/LocalSubnet và EXE trong dist. Không tắt firewall. Chép EXE sang nơi khác cần cập nhật rule.
Đặt air_logo.png cạnh BUILD.cmd trước khi build. PrepareLogo.ps1 tạo ICO đa kích thước và nhúng PNG vào EXE. Không có logo thì dùng icon mặc định. Tab giới thiệu mới có hướng dẫn, hỗ trợ, cấu hình Google Form thu gọn. Chưa kiểm thử Windows.

## V0.7
- HTTPS tự động: app tự tạo chứng chỉ tự ký cho IP LAN (lưu ở %LocalAppData%\HACHIHI AIR, tái dùng, tự tạo lại khi đổi IP). QR dùng HTTPS cổng 8480–8489 nên camera/micro trực tiếp hoạt động. Lần đầu điện thoại cảnh báo chứng chỉ: Nâng cao → Tiếp tục. Tắt bằng biến môi trường AIR_DISABLE_HTTPS=1 (quay về HTTP). lan.pfx đặt cạnh EXE vẫn được ưu tiên.
- Tab mới "Lịch sử truyền file" trên PC: tên file, thiết bị, loại (gửi đến/gửi đi), dung lượng, tiến độ, trạng thái, giờ gửi, giờ hoàn tất; mở file/thư mục. Lưu trong bộ nhớ, mất khi đóng app.
- Điện thoại có mục "Danh sách file đã gửi / nhận" kèm trạng thái và tiến độ.
- Tiến độ upload cập nhật theo chunk 2 MiB. Tải xuống từ PC không còn hỗ trợ Range.
- FIX-LAN.cmd mở thêm cổng 8480–8489 (chạy lại bằng Administrator).
- Chưa build/test trên Windows và điện thoại thật.
- Firewall tự động: lần chạy đầu app hiện hộp UAC một lần để tạo rule theo đường dẫn EXE (mọi cổng, chỉ mạng con LAN). Không cần chạy FIX-LAN.cmd nữa; chép EXE sang chỗ khác thì UAC hiện lại một lần.
- Giao diện mới: khung điện thoại bên trái, khung màn hình máy tính bên phải, menu chính ở góc phải trên.
- Camera điện thoại mở toàn màn hình (chụp, xem lại, chụp lại, đổi camera trước/sau, chụp liên tiếp). Nút "Chuyển sang HTTP/HTTPS" trên PC để chọn QR không cảnh báo (HTTP) hoặc có camera/micro (HTTPS).
- Điện thoại bấm file ảnh/video/audio nhận từ PC để xem ngay (có nút Lưu); loại khác vẫn tải về. Sửa CSP cho phép blob: ảnh/media (cần cho xem ảnh và xem lại ảnh vừa chụp).
- Link Google Form cố định (https://forms.gle/BnA1hT66YX1nt6TU8), bỏ ô cấu hình và feedback-url.txt. Chế độ tối: chữ tiêu đề/trạng thái và nền cửa sổ được đặt lại màu rõ ràng khi đổi theme.
- Danh sách PC: cột tick chọn + ô tick tổng, nút Chọn tất cả/Bỏ chọn, bấm tiêu đề cột để sắp xếp (A→Z/Z→A, số, ngày đúng nghĩa), tìm kiếm + lọc trạng thái/loại, giữ vị trí cuộn khi làm mới. Thao tác Cho phép/Từ chối/Ngắt/Xóa/Gửi file áp dụng cho các thiết bị đã tick. Xóa dòng "Chờ tải" cũng ngừng chia sẻ file đó.
- Kéo thả file/thư mục vào bất kỳ đâu trong cửa sổ PC; tự chọn thiết bị nếu chỉ có 1 thiết bị đang kết nối. Nhật ký có ô tìm kiếm, chọn nhiều dòng, sao chép. Phát âm báo khi nhận xong file.
- Điện thoại: hàng đợi gửi, danh sách đã gửi/nhận và danh sách nhận từ PC đều có tick chọn từng file/chọn tất cả, tìm kiếm (không dấu), sắp xếp (mới/cũ/tên/dung lượng); "Lưu đã chọn" tải nhiều file; giữ màn hình sáng và rung khi gửi xong.
- Chỉ cho chạy 1 bản: mở lần hai sẽ đưa cửa sổ đang chạy lên trước rồi tự thoát. Khi mở, app tự tắt các tiến trình HACHIHI_AIR cũ còn sót. Đóng cửa sổ là thoát hẳn tiến trình (Environment.Exit), không còn chạy ngầm.
- Sửa lỗi chế độ tối: brush dùng cho SystemColors (nền trắng, chữ tối) bị WPF đóng băng nên không đổi màu; nay tạo brush mới mỗi lần đổi giao diện.

## V0.8 (hướng miễn phí, đơn giản nhất)
- Mặc định HTTP (quét QR là vào, không cảnh báo). Muốn chụp ảnh/ghi âm trực tiếp: bấm nút trên điện thoại → "Mở bản bảo mật" (HTTPS, cảnh báo chứng chỉ 1 lần: Nâng cao → Tiếp tục), thiết bị được tự cho phép bằng mã dùng 1 lần (2 phút).
- Thiết bị quen: sau khi được cho phép, điện thoại giữ một mã bí mật riêng; PC lưu băm SHA-256 trong %LocalAppData%\HACHIHI AIR\known.json. Lần sau mở lại trang/hết phiên/PC khởi động lại điện thoại tự vào, không cần QR hay bấm Cho phép. Tắt trong "Tùy chọn nâng cao"; "Ngắt kết nối", "Từ chối", "Xóa dòng" sẽ quên thiết bị đó; có nút "Quên tất cả thiết bị quen". Chống dò mã: khóa IP 5 phút sau 10 lần sai.
- Màn hình chính gọn: QR + 2 nút; mục nâng cao thu gọn (Tạo QR mới, đổi HTTP/HTTPS, tự cho phép, quên thiết bị). Có thanh thông báo "xin kết nối" (kèm âm báo) với nút Cho phép/Từ chối, gợi ý 3 bước khi chưa có thiết bị, khung kéo thả lớn.
- BUILD.cmd tạo 1 file EXE tự chứa (nén), không cần cài .NET.
