package org.example.session02.bai5;

import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class EmployeeService {

    public List<Employee> getEmployees() {

        return Arrays.asList(
                new Employee("NV001","Nguyễn Thị Lan","Kế toán",15000000,new Date(),"Đang làm"),
                new Employee("NV002","Trần Văn Hùng","Kỹ thuật",25000000,new Date(),"Đang làm"),
                new Employee("NV003","Lê Minh Đức","Kinh doanh",18500000,new Date(),"Nghỉ phép"),
                new Employee("NV004","Phạm Thu Hương","Kỹ thuật",22000000,new Date(),"Đang làm"),
                new Employee("NV005","Hoàng Văn Nam","Kế toán",12000000,new Date(),"Thử việc")
        );
    }

    public Employee findByCode(String code){
        return getEmployees().stream()
                .filter(e -> e.getCode().equals(code))
                .findFirst()
                .orElseThrow(() ->
                        new RuntimeException("Nhân viên " + code + " không tồn tại trong hệ thống")
                );
    }

    public double totalSalaryTech(){
        return getEmployees().stream()
                .filter(e -> e.getDepartment().equals("Kỹ thuật"))
                .mapToDouble(Employee::getSalary)
                .sum();
    }
}
