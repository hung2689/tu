//package dao;
//
//import java.sql.Connection;
//import java.sql.DriverManager;
//
//public class DBConnection {
//
//    private static final String URL
//            = "jdbc:sqlserver://localhost:1433;databaseName=Sp25_DemoPRJ;encrypt=true;trustServerCertificate=true";
//    private static final String USER = "sa";
//    private static final String PASSWORD = "123";
//
//    public static Connection getConnection() {
//        try {
//            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
//            return DriverManager.getConnection(URL, USER, PASSWORD);
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        return null;
//    }
//    public static void main(String[] args) {
//        DBConnection c = new DBConnection();
//    }
//}
package dao;

import com.microsoft.sqlserver.jdbc.SQLServerDataSource;
import java.sql.Connection;
import java.sql.SQLException;

public class DBConnection {

    private static SQLServerDataSource ds;

    static {
        ds = new SQLServerDataSource();
        ds.setServerName("localhost");
        ds.setPortNumber(1433);
        ds.setDatabaseName("Sp25_DemoPRJ");
        ds.setUser("sa");
        ds.setPassword("123");

        // Optional
        ds.setEncrypt(false);
        ds.setTrustServerCertificate(true);
    }

    public static Connection getConnection() throws SQLException {
        return ds.getConnection();
    }

}
