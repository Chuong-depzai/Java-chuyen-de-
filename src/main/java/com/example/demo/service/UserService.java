package com.example.demo.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.example.demo.dao.TurbineUserRepository;
import com.example.demo.model.TurbineUser;
import java.util.List;

@Service
@Transactional
public class UserService {
    
    @Autowired
    private TurbineUserRepository userRepository;
    
    public List<TurbineUser> getAllUsers() {
        return userRepository.findAll();
    }
    

    public TurbineUser getUserById(Integer id) {
        return userRepository.findById(id).orElse(null);
    }
    
    public List<TurbineUser> searchByLoginName(String loginName) {
        if (loginName == null || loginName.trim().isEmpty()) {
            return getAllUsers();
        }
        return userRepository.findByLoginNameContaining(loginName);
    }
    
    public TurbineUser saveUser(TurbineUser user) {
        return userRepository.save(user);
    }
    
    public void deleteUser(Integer id) {
        userRepository.deleteById(id);
    }
    
    public long countUsers() {
        return userRepository.count();
    }
}