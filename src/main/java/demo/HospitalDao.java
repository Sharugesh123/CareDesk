package demo;

import java.sql.*;
import java.util.*;
import static demo.Database.*;

class HospitalDao {
    private final Connection db;
    HospitalDao(Connection db) { this.db = db; }

    Map<String,Object> login(String user) throws SQLException {
        var found = rows(db,"SELECT password_hash,role_name FROM users WHERE username=?",user);
        return found.isEmpty() ? Map.of() : found.get(0);
    }

    Map<String,Object> dashboard() throws SQLException {
        Map<String,Object> data = new LinkedHashMap<>();
        data.put("patients",rows(db,"SELECT * FROM patients ORDER BY id DESC"));
        data.put("admissions",rows(db,"SELECT * FROM admissions ORDER BY id DESC"));
        data.put("staff",rows(db,"SELECT * FROM staff ORDER BY id DESC"));
        data.put("visits",rows(db,"SELECT * FROM visits ORDER BY slot_time"));
        data.put("bills",rows(db,"SELECT * FROM bills ORDER BY id DESC"));
        data.put("medicines",rows(db,"SELECT * FROM medicines ORDER BY expiry"));
        return data;
    }

    void patient(String name, int age, String phone) throws SQLException {
        update(db,"INSERT INTO patients(full_name,age,phone) VALUES(?,?,?)",name,age,phone);
    }
    void staff(String name, String department, String job) throws SQLException {
        update(db,"INSERT INTO staff(full_name,department,job) VALUES(?,?,?)",name,department,job);
    }
    void admit(int id, String bed, String reason, Object date) throws SQLException {
        update(db,"INSERT INTO admissions(patient_id,bed,reason,admitted) VALUES(?,?,?,?)",id,bed,reason,date);
    }
    void discharge(int id, Object date) throws SQLException {
        // Multiple NULLs are allowed in a unique key. Discharge releases both patient and bed.
        changed(update(db,"UPDATE admissions SET active=NULL, discharged=? WHERE id=? AND active=1",date,id));
    }
    void appointment(int patient, int staff, Object time) throws SQLException {
        update(db,"INSERT INTO visits(patient_id,staff_id,slot_time) VALUES(?,?,?)",patient,staff,time);
    }
    void complete(int id) throws SQLException {
        changed(update(db,"UPDATE visits SET status='Completed' WHERE id=? AND status='Scheduled'",id));
    }
    void bill(int patient, String description, Object amount, Object date) throws SQLException {
        update(db,"INSERT INTO bills(patient_id,description,amount,issued) VALUES(?,?,?,?)",patient,description,amount,date);
    }
    void pay(int id) throws SQLException {
        changed(update(db,"UPDATE bills SET paid=1 WHERE id=? AND paid=0",id));
    }
    void medicine(String name, int quantity, Object expiry) throws SQLException {
        update(db,"INSERT INTO medicines(medicine,quantity,expiry) VALUES(?,?,?)",name,quantity,expiry);
    }
    void stock(int id, int quantity) throws SQLException {
        update(db,"UPDATE medicines SET quantity=? WHERE id=?",quantity,id);
    }
    private void changed(int count) {
        if (count != 1) throw new IllegalArgumentException("Already updated or missing. Refresh the page.");
    }
}
