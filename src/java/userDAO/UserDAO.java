package userDAO;

import dao.DBConnection;
import model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.sql.Date;

public class UserDAO implements IUserDAO {

    private static final String INSERT_SQL
            = "INSERT INTO Users(name,email,country,role,status,password,dob) VALUES (?,?,?,?,?,?,?)";

    private static final String SELECT_BY_ID
            = "SELECT * FROM Users WHERE id=?";
    private static final String SELECT_BY_EMAIL
            = "SELECT * FROM Users WHERE email=?";

    private static final String SELECT_ALL
            = "SELECT * FROM Users";

    private static final String DELETE_SQL
            = "DELETE FROM Users WHERE id=?";

    private static final String UPDATE_SQL
            = "UPDATE Users SET name=?, email=?, country=?, role=?, status=?, password=?, dob=? WHERE id=?";
    private static final String COUNT_SQL
            = "SELECT COUNT(*) FROM Users";
    private static final String OFFSET_SQL
            = "SELECT * FROM Users\n"
            + "ORDER BY id\n"
            + "OFFSET ? ROWS FETCH NEXT 10 ROWS  ONLY";

    @Override
    public void insertUser(User user) throws SQLException {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(INSERT_SQL)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getCountry());
            ps.setString(4, user.getRole());
            ps.setBoolean(5, user.isStatus());
            ps.setString(6, user.getPassword());
            if (user.getDob() != null) {
                ps.setDate(7, java.sql.Date.valueOf(user.getDob()));
            } else {
                ps.setNull(7, java.sql.Types.DATE);
            }

            ps.executeUpdate();
        }
    }

    @Override
    public User selectUser(int id) {
        User user = null;

        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Date dobSql = rs.getDate("dob");
                LocalDate dob = (dobSql != null) ? dobSql.toLocalDate() : null;

                user = new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("country"),
                        rs.getString("role"),
                        rs.getBoolean("status"),
                        rs.getString("password"),
                        dob
                );

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    @Override
    public User selectUserByEmail(String email) {
        User user = null;

        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(SELECT_BY_EMAIL)) {

            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Date dobSql = rs.getDate("dob");
                LocalDate dob = (dobSql != null) ? dobSql.toLocalDate() : null;

                user = new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("country"),
                        rs.getString("role"),
                        rs.getBoolean("status"),
                        rs.getString("password"),
                        dob
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    @Override
    public List<User> selectAllUsers() {
        List<User> list = new ArrayList<>();

        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(SELECT_ALL); ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Date dobSql = rs.getDate("dob");
                LocalDate dob = (dobSql != null) ? dobSql.toLocalDate() : null;

                list.add(new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("country"),
                        rs.getString("role"),
                        rs.getBoolean("status"),
                        rs.getString("password"),
                        dob
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean updateUser(User user) throws SQLException {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(UPDATE_SQL)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getCountry());
            ps.setString(4, user.getRole());
            ps.setBoolean(5, user.isStatus());
            ps.setString(6, user.getPassword());
            if (user.getDob() != null) {
                ps.setDate(7, Date.valueOf(user.getDob()));
            } else {
                ps.setNull(7, java.sql.Types.DATE);
            }

            ps.setInt(8, user.getId());

            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean deleteUser(int id) throws SQLException {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(DELETE_SQL)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    // TEST MAIN (chỉ test console)
    public static void main(String[] args) throws SQLException {
        UserDAO dao = new UserDAO();
        dao.pagingUser(2).forEach(System.out::println);
        System.out.println(dao.countAllUser());

    }

    @Override
    public int countAllUser() throws SQLException {
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(COUNT_SQL)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    @Override
    public List<User> pagingUser(int index) throws SQLException {
        List<User> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection(); PreparedStatement ps = c.prepareStatement(OFFSET_SQL)) {
            ps.setInt(1, (index - 1) * 10);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Date dobSql = rs.getDate("dob");
                LocalDate dob = (dobSql != null) ? dobSql.toLocalDate() : null;

                list.add(new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("country"),
                        rs.getString("role"),
                        rs.getBoolean("status"),
                        rs.getString("password"),
                        dob
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
