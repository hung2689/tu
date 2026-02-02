package util;
 
import javax.mail.*;
import javax.mail.internet.*;

import java.util.Properties;

public class EmailUtil {

    public static void sendOrderConfirm(
            String toEmail,
            int orderId,
            double totalPrice
    ) {

        final String fromEmail = "aphamtuan105@gmail.com";
        final String password = "pdovimkypkwfpqvs";

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(props,
                new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(toEmail)
            );

            message.setSubject("Xác nhận đơn hàng #" + orderId);

            message.setText(
                    "Xin chào,\n\n"
                    + "Đơn hàng của bạn đã được ghi nhận thành công.\n"
                    + "Mã đơn hàng: " + orderId + "\n"
                    + "TổĐơnng tiền: " + totalPrice + " VND\n"
                    + "Trạng thái: Pending\n\n"
                    + "Cảm ơn bạn đã mua sắm!"
            );

            Transport.send(message);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
   
   
}
