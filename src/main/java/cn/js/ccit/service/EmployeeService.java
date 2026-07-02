package cn.js.ccit.service;
import cn.js.ccit.entity.Employee;
import cn.js.ccit.entity.dto.PageResult;

import java.util.List;

public interface EmployeeService {
    List<Employee> findAll();
    Employee findById(Integer id);
    PageResult<Employee> findPage(String empName, Integer deptId, Integer positionId, Integer page, Integer pageSize);
    void add(Employee employee);
    void update(Employee employee);
    void delete(Integer id);
    void batchDelete(List<Integer> ids);
}
