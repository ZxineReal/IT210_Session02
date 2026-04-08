1.
- Vì Trong Spring MVC framework, DispatcherServlet đóng vai trò cửa ngõ trung tâm tiếp nhận tất cả request.
- Luồng xử lý chuẩn:
- Client → DispatcherServlet → HandlerMapping → Controller → ViewResolver → View
- Nhưng trong code lỗi: registration.addMapping("/api/*");
- -> DispatcherServlet chỉ lắng nghe các URL bắt đầu bằng /api/ nên khiến mọi request đến /welcome đều bị 404
2.
- @ComponentScan(basePackages = "com.demo.service") khiến Spring chỉ quét com.demo.service trong khi @Controller thường nằm trong com.demo.controller
- Spring không tìm thấy Controller, không có HandlerMapping, không mapping được URL -> 404
- Spring tìm tại com.demo.service nhưng Controller nằm ở Controller nằm ở com.demo.controller -> không tìm thấy
3. 
- Nếu chỉ sửa 1 trong 2 lỗi thì vẫn không chạy
- Nếu sửa lỗi 1, hết 404 nhưng Spring vẫn không tìm được Controller
- Nếu sửa lỗi 2, 404
