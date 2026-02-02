package userDAO;

import java.sql.SQLException;
import java.util.List;
import model.User;

public interface IUserDAO {

    void insertUser(User user) throws SQLException;

    User selectUser(int id);

    public User selectUserByEmail(String email);

    List<User> selectAllUsers();

    boolean updateUser(User user) throws SQLException;

    boolean deleteUser(int id) throws SQLException;

    int countAllUser() throws SQLException;

    List<User> pagingUser(int index) throws SQLException;
}
