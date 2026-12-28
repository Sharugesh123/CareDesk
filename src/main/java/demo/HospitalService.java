package demo;

import java.math.BigDecimal;
import java.sql.*;
import java.time.*;
import java.time.format.DateTimeParseException;
import java.util.*;
import java.util.function.Function;

class HospitalService {
    private final HospitalDao dao;
    static final ZoneId ZONE = ZoneId.of("Asia/Kolkata");

    HospitalService(Connection db) { dao = new HospitalDao(db); }

    String authenticate(String username, String password) throws SQLException {
        var user = dao.login(username);
        if (!Passwords.matches(password, (String)user.get("password_hash")))
            throw new IllegalArgumentException("Incorrect username or password.");
        return (String) user.get("role_name");
    }

    Map<String,Object> snapshot(String username, String role) throws SQLException {
        var data = dao.dashboard();
        data.put("signedIn",true);
        data.put("role",role);
        data.put("username",username);
        return data;
    }

    private static String required(String raw, int max) {
        if (raw == null || raw.isBlank() || raw.length() > max)
            throw new IllegalArgumentException("Check the required fields and their lengths.");
        return raw.strip();
    }

    private static int number(String raw, int min, int max) {
        int value = Integer.parseInt(required(raw,10));
        if (value < min || value > max) throw new IllegalArgumentException("Number outside the allowed range.");
        return value;
    }

    void execute(String action, String user, Function<String,String> field) throws SQLException {
        LocalDate today = LocalDate.now(ZONE);
        try {
            switch (action) {
                case "patient" -> {
                    String phone = required(field.apply("phone"),15);
                    if (!phone.matches("[0-9]{10}")) throw new IllegalArgumentException("Enter 10 digits.");
                    dao.patient(required(field.apply("name"),60),number(field.apply("age"),0,120),phone);
                }
                case "staff" -> dao.staff(required(field.apply("name"),60),
                    required(field.apply("department"),60),required(field.apply("job"),60));
                case "admit" -> {
                    String bed = required(field.apply("bed"),10);
                    if (!bed.matches("[ABC]0[1-8]")) throw new IllegalArgumentException("Invalid bed.");
                    dao.admit(number(field.apply("patient"),1,Integer.MAX_VALUE),bed,required(field.apply("reason"),80),today);
                }
                case "discharge" -> dao.discharge(number(field.apply("id"),1,Integer.MAX_VALUE),today);
                case "visit" -> {
                    var time = LocalDateTime.parse(required(field.apply("time"),16));
                    if (!time.isAfter(LocalDateTime.now(ZONE))) throw new IllegalArgumentException("Pick a future time in IST.");
                    dao.appointment(number(field.apply("patient"),1,Integer.MAX_VALUE),
                        number(field.apply("staff"),1,Integer.MAX_VALUE),time);
                }
                case "complete" -> dao.complete(number(field.apply("id"),1,Integer.MAX_VALUE));
                case "bill" -> {
                    String amount = required(field.apply("amount"),11);
                    if (!amount.matches("[0-9]{1,8}(\\.[0-9]{1,2})?") || new BigDecimal(amount).signum() <= 0)
                        throw new IllegalArgumentException("Enter a positive amount with up to two decimal places.");
                    dao.bill(number(field.apply("patient"),1,Integer.MAX_VALUE),
                        required(field.apply("description"),80),new BigDecimal(amount),today);
                }
                case "pay" -> dao.pay(number(field.apply("id"),1,Integer.MAX_VALUE));
                case "medicine" -> dao.medicine(required(field.apply("name"),60),
                    number(field.apply("quantity"),0,999999),LocalDate.parse(required(field.apply("expiry"),10)));
                case "stock" -> dao.stock(number(field.apply("id"),1,Integer.MAX_VALUE),number(field.apply("quantity"),0,999999));
                default -> throw new IllegalArgumentException("Unknown action.");
            }
        } catch (DateTimeParseException | NumberFormatException ex) {
            throw new IllegalArgumentException("Invalid date or number.");
        }
    }
}
