package demo;

import java.sql.*;
import java.time.*;
import static demo.Database.*;

final class Seed {
    static void load(Connection db) throws SQLException {
        if (!rows(db,"SELECT username FROM users LIMIT 1").isEmpty()) return;
        for (String role : new String[]{"Admin","Staff"}) {
            String password = LOCAL ? Passwords.practice(role) : System.getenv(role.toUpperCase()+"_PASSWORD");
            update(db,"INSERT INTO users(username,password_hash,role_name) VALUES(?,?,?)",
                role.toLowerCase(),Passwords.hash(password),role);
        }
        if (!LOCAL) return;
        var dao = new HospitalDao(db);
        var today = LocalDate.now(HospitalService.ZONE);
        String[] names = {"Priya Menon","Aravind Raj","Sana Ali","Vijay Das","Leela Shah","Rohan Iyer",
            "Meera Nair","Asha Rao","Dev Patel","Kabir Khan","Diya Singh","Kiran Kumar","Anika Sen","Neha Roy"};
        int n = 0;
        for (String name : names) dao.patient(name,24+3*n,"00000000"+String.format("%02d",++n));
        dao.staff("Dr Kavya Rao","General medicine","Physician");
        dao.staff("Dr Arun Shah","Cardiology","Cardiologist");
        dao.staff("Nila Bose","Ward B","Nurse");
        String[] beds = {"A01","A04","A06","A07","A08","B01","B02","B05","C02","C03","C05","C06"};
        for (int i=0; i<beds.length; i++)
            dao.admit(i+1,beds[i],i%2==0 ? "Observation" : "Recovery",today.minusDays((11-i)/3));
        for (int i=0; i<4; i++) dao.appointment(i+1,i%2+1,today.atTime(10+i,30));
        dao.bill(1,"Consultation",800,today);
        dao.bill(4,"Room charges",3500,today);
        dao.bill(7,"Lab work",1250,today);
        dao.medicine("Amoxicillin 250 mg",42,today.plusDays(8));
        dao.medicine("Cetirizine 10 mg",8,today.plusDays(135));
        dao.medicine("Paracetamol 500 mg",120,today.plusDays(270));
        dao.medicine("Saline 500 ml",24,today.minusDays(1));
    }
}
