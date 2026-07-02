package cn.js.ccit.service.impl;

import cn.js.ccit.entity.Employee;
import cn.js.ccit.entity.dto.PageResult;
import cn.js.ccit.mapper.EmployeeMapper;
import cn.js.ccit.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    @Autowired
    private EmployeeMapper employeeMapper;

    @Override
    public List<Employee> findAll() {
        return employeeMapper.findAll();
    }

    @Override
    public Employee findById(Integer id) {
        return employeeMapper.findById(id);
    }

    @Override
    public PageResult<Employee> findPage(String empName, Integer deptId, Integer positionId, Integer page, Integer pageSize) {
        Integer offset = (page - 1) * pageSize;
        List<Employee> list = employeeMapper.findPage(empName, deptId, positionId, offset, pageSize);
        int total = employeeMapper.count(empName, deptId, positionId);
        return new PageResult<>(list, (long) total, page, pageSize);
    }

    @Override
    public void add(Employee employee) {
        employee.setCreateTime(new Date());
        employee.setUpdateTime(new Date());
        employeeMapper.insert(employee);
    }

    @Override
    public void update(Employee employee) {
        employee.setUpdateTime(new Date());
        employeeMapper.update(employee);
    }

    @Override
    public void delete(Integer id) {
        employeeMapper.delete(id);
    }

    @Override
    public void batchDelete(List<Integer> ids) {
        employeeMapper.batchDelete(ids);
    }
}
