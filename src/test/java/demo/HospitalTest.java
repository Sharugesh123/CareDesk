package demo;

import org.junit.*;
import java.sql.*;
import java.util.*;
import java.time.LocalDate;
import static org.junit.Assert.*;

public class HospitalTest {
    @BeforeClass public static void start() throws Exception {
        assertTrue(Database.LOCAL);
        Database.init();
    }

    @Test public void uniqueBedsAndReadmission() throws Exception {
        try (var db=Database.open()) {
            var dao=new HospitalDao(db);
            LocalDate now=LocalDate.now();
            dao.admit(13,"A02","Recovery",now);
            assertThrows(SQLException.class, () -> dao.admit(14,"A02","Recovery",now));
            assertThrows(SQLException.class, () -> dao.admit(13,"A03","Recovery",now));
            dao.discharge(13,now);
            assertThrows(IllegalArgumentException.class, () -> dao.discharge(13,now));
            dao.admit(13,"A02","Recovery",now);
        }
    }

    @Test public void validatesInputsAndRoles() throws Exception {
        try (var db=Database.open()) {
            var service=new HospitalService(db);
            Database.update(db, "UPDATE users SET password_hash=? WHERE username=?", Passwords.hash("ForTestsOnly!"), "staff");
            assertEquals("Staff",service.authenticate("staff","ForTestsOnly!"));
            assertThrows(IllegalArgumentException.class, () -> service.authenticate("admin","wrong"));
            assertThrows(IllegalArgumentException.class, () -> service.execute("patient","staff",k -> "bad"));
            assertThrows(IllegalArgumentException.class, () -> service.execute("bill","staff",k -> "-1"));
        }
    }

    @Test public void billCanOnlyBePaidOnce() throws Exception {
        try (var db=Database.open()) {
            var dao=new HospitalDao(db);
            dao.pay(1);
            assertThrows(IllegalArgumentException.class, () -> dao.pay(1));
        }
    }
}
