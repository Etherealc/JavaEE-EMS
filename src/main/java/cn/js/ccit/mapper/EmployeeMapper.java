package cn.js.ccit.mapper;

import cn.js.ccit.entity.Employee;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface EmployeeMapper {
    Employee findById(Integer id);
    List<Employee> findAll();
    List<Employee> findPage(@Param("empName") String empName,
                            @Param("deptId") Integer deptId,
                            @Param("positionId") Integer positionId,
                            @Param("offset") Integer offset,
                            @Param("pageSize") Integer pageSize );
    int count(@Param("empName") String empName,
              @Param("deptId") Integer deptId,
              @Param("positionId") Integer positionId);
    void insert(Employee employee);
    void update(Employee employee);
    void delete(Integer id);
    void batchDelete(@Param("ids") List< Integer> ids);
}
