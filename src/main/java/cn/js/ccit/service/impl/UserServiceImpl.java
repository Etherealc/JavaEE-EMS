package cn.js.ccit.service.impl;


import cn.js.ccit.entity.User;
import cn.js.ccit.mapper.UserMapper;
import cn.js.ccit.service.UserService;
import cn.js.ccit.utils.MD5Util;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public User login(String username, String password) {
        User user = userMapper.findByUsername(username);
        if (null != user) {
            if (!MD5Util.encrypt(password).equals(user.getPassword())) {
                return null;
            }
            return user;
        }
        return null;
    }

    @Override
    public List<User> findAll() {
        return userMapper.findAll();
    }

    @Override
    public User findById(Integer id) {
        return userMapper.findById(id);
    }

    @Override
    public void add(User user) {
        user.setPassword(MD5Util.encrypt(user.getPassword()));
        String now = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
        user.setCreateTime(now);
        user.setUpdateTime(now);
        userMapper.insert(user);
    }

    @Override
    public void update(User user) {
        if (user.getPassword() == null || user.getPassword().isEmpty()) {
            User oldUser = userMapper.findById(user.getId());
            user.setPassword(oldUser.getPassword());
        } else {
            user.setPassword(MD5Util.encrypt(user.getPassword()));
        }
        String now = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
        user.setUpdateTime(now);
        userMapper.update(user);
    }

    @Override
    public void delete(Integer id) {
        userMapper.delete(id);
    }
}
