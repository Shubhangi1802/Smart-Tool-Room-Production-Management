package com.smarttoolroom.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.smarttoolroom.dao.UserDAO;
import com.smarttoolroom.model.User;
import com.smarttoolroom.util.PasswordUtil;

@Service
public class UserService {

    @Autowired
    private UserDAO userDAO;

    // Authenticate username and password
    public User login(String username, String password) {

        if (username == null || username.isBlank()
                || password == null || password.isBlank()) {
            return null;
        }

        User user = userDAO.findByUsername(username.trim());

        if (user == null) {
            return null;
        }

        if (!PasswordUtil.matches(password, user.getPassword())) {
            return null;
        }

        // Only active accounts can log in
        if (user.getStatus() == null
                || !"ACTIVE".equalsIgnoreCase(user.getStatus())) {
            return null;
        }

        return user;
    }

    // Change password
    public boolean changePassword(
            String username,
            String oldPassword,
            String newPassword) {

        if (username == null || username.isBlank()
                || oldPassword == null || oldPassword.isBlank()
                || newPassword == null || newPassword.length() < 8) {
            return false;
        }

        return userDAO.changePassword(
                username.trim(),
                oldPassword,
                newPassword
        );
    }
}