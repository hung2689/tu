 
package service;

import java.sql.SQLException;
import java.util.List;
import model.User;
import userDAO.IUserDAO;
import userDAO.UserDAO;

/**
 *
 * @author ASUS
 */
public class UserServiceImp implements IUserService {

    private IUserDAO dao;

    public UserServiceImp() {
        dao = new UserDAO();
    }

    @Override
    public void addUser(User user) throws SQLException {
        dao.insertUser(user);
    }

    @Override
    public User findUser(int id) {
        return dao.selectUser(id);
    }

    @Override
    public List<User> findAllUser() {
        return dao.selectAllUsers();
    }

    @Override
    public boolean updateUser(User user) throws SQLException {
        return dao.updateUser(user);
    }

    @Override
    public boolean deleteUser(int id) throws SQLException {
        return dao.deleteUser(id);
    }
    public int CountUser() throws SQLException{
        return dao.countAllUser();
    }
    public List<User> pagingUser(int index)throws SQLException{
        return dao.pagingUser(index);
    }

    @Override
    public User selectUserByEmail(String email) {
        return dao.selectUserByEmail(email);
     }

}
