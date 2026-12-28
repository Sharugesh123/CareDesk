# CareDesk | Hospital Management System

A Java web application for registering patients, assigning beds and tracking admissions, appointments, bills and medicine stock. A patient search opens the admission and billing history together.

## Try the sample records

Choose **View sample records**, search for **Priya**, then open **View record**. You should see an active stay in A01 and a pending ₹800 consultation bill. Open Pharmacy to see examples of expired, near-expiry and low-stock items.

| Action | Visitor | Staff | Admin |
| --- | --- | --- | --- |
| Browse the separate fictional sample | Yes | Sign out first | Sign out first |
| View the working dataset | No | Yes | Yes |
| Register a patient, admit or discharge, book a visit, issue a bill | No | Yes | Yes |
| Add staff or medicine, change stock, mark a bill paid | No | No | Yes |

Staff directory entries are separate from the two practice sign-ins. The app does not create accounts from employee records.

## Run locally with Docker

Build from the directory containing this README.

```sh
docker build -t caredesk .
docker run --rm -p 127.0.0.1:8081:8080 caredesk
```

Open http://127.0.0.1:8081/ and use the sample button. H2 provides an in-memory database by default. Restarting the server resets all H2 data. The read-only sample comes from a separate JSON resource, so it always looks the same and never reveals registered users or edits.

For the two working logins, set DEMO_ADMIN and DEMO_STAFF to different random passwords of 10–128 characters in your terminal environment. Pass them to Docker by name without typing their values into the command.

```sh
docker run --rm -p 127.0.0.1:8081:8080 -e DEMO_ADMIN -e DEMO_STAFF caredesk
```

The usernames are admin and staff. Missing H2 passwords are randomized and never shown by the web app. Keep the administrator password private. Visitors need no password.

## Deploy from GitHub

1. Create a repository such as **caredesk-hospital-management**. Upload the extracted project contents. The root should contain Dockerfile, pom.xml and src. Keep target, local credentials, compiled WAR files and the optional demo launcher out of the repository.
2. In [Render](https://dashboard.render.com/), select New, then Web Service. Connect this GitHub repository and choose Docker. Keep the build and start commands at their defaults. The Dockerfile packages this app as ROOT.war.
3. Set PORT to 8080. On a public HTTPS service set PUBLIC_HTTPS to true to require secure session cookies. Keep that setting off for local HTTP. Use one instance for the in-memory demo.
4. Add DEMO_ADMIN and DEMO_STAFF in the host’s secret settings if you want the working logins. Use different randomly generated values. Leave DB_URL unset for the simplest demo. Check pricing before deploying.
5. Open the resulting HTTPS URL in a private browser window. Check the sample view, sign-out and normal login. Link this working URL and the source repository on your résumé.

[Render Docker guide](https://render.com/docs/docker) · [Service ports](https://render.com/docs/web-services)

## Optional persistent MySQL database

Create a separate empty database named hospital on MySQL 8.4. Use a dedicated database user with CREATE, REFERENCES, SELECT, INSERT and UPDATE permissions for that database. The app initializes the schema when Tomcat starts. Configure runtime secrets on the hosting service.

| Setting | Purpose |
| --- | --- |
| DB_URL | jdbc:mysql://YOUR_HOST:3306/hospital?sslMode=VERIFY_IDENTITY |
| DB_USER | Application database username |
| DB_PASSWORD | Its password |
| ADMIN_PASSWORD | Initial admin password, 10–128 characters |
| STAFF_PASSWORD | Separate initial staff password, 10–128 characters |

Use the hostname from your provider and a TLS certificate chain trusted by the Java runtime. The first start creates the two logins only if the users table is empty. Changing environment values later does not rotate existing passwords. The working dataset starts empty. Register a patient and add staff first. The visitor sample remains available separately. Restart after adding a fictional record and confirm it persists.

## Build and test without Docker

Use JDK 17 or 21, Maven 3.9 and Apache Tomcat 10.1. Open the folder as a Maven project. Run `mvn clean package`. Copy `target/hospital.war` to Tomcat’s webapps directory. Start Tomcat in the same environment as the variables above. Open http://127.0.0.1:8080/hospital/.

Run `mvn test` to use the isolated H2 test database. Tests exclude DB_URL so they cannot write to your configured MySQL instance.

## How it works

- HomeServlet opens the JSP templates. JavaScript handles the forms and renders responses.
- RequestGuard adds browser security headers. AccessFilter checks the session token, permissions and sign-in limits. ApiServlet handles the POST actions.
- HospitalService validates the business rules. HospitalDao runs parameterized SQL using JDBC. Read src/main/resources/schema.sql for the tables.
- Visitor reads only src/main/resources/visitor.json. No user database rows are used for this view.

A stay has two unique constraints, one for the active patient and one for the active bed. Discharge sets the active flag to NULL, allowing a new stay while keeping the prior record. HospitalTest covers a conflicting bed, readmission and duplicate bill payment. GuardTest checks role permissions, independent password salts and attempt limits.

## Security and limits

Passwords are stored as salted PBKDF2-HMAC-SHA256 hashes. The Java API requires a session-bound CSRF token. Login rotates the session ID, sign-out invalidates it and inactive sessions expire after 15 minutes. The server uses an explicit permission list. The in-memory throttle allows six attempts per action and username and twenty per server-observed IP per minute, including successful attempts. A reverse proxy may make different visitors share that IP limit.

Use fictional information only. This educational project has no production auditing, password recovery, multi-factor authentication, distributed throttling or compliance review. Data loads are designed for small sample datasets. The repository includes Plus Jakarta Sans and Lucide with their license files under src/main/webapp.
