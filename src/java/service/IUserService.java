package service;

import java.sql.SQLException;
import java.util.List;
import model.User;

public interface IUserService {

    void addUser(User user) throws SQLException;

    User findUser(int id);

    List<User> findAllUser();

    boolean updateUser(User user) throws SQLException;

    boolean deleteUser(int id) throws SQLException;

    int CountUser() throws SQLException;

    List<User> pagingUser(int index) throws SQLException;

    public User selectUserByEmail(String email);
}
