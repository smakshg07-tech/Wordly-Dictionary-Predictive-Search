# Dictionary and Word Suggestion System

A college-level dictionary web application built with **only** these technologies:

| Component | Technology |
|---|---|
| Frontend | HTML, CSS |
| Backend | Core Java |
| Database connectivity | JDBC |
| Database | MySQL |
| IDE | Eclipse / VS Code |

No Tomcat, no Servlets/JSP, no Maven, no frameworks, no JavaScript, no AI/ML.
The web server is the small one **built into the JDK** (`com.sun.net.httpserver.HttpServer`), so the program
starts from a normal `main()` method.

> The full explanation (architecture, every file, data flow, algorithm dry run, viva Q&A) is in
> **[docs/PROJECT_GUIDE.md](docs/PROJECT_GUIDE.md)**.

---

## What you need

1. **JDK 11 or newer** (check with `java -version` and `javac -version`)
2. **MySQL Server 8** (+ MySQL Workbench is handy)
3. **Eclipse IDE for Java Developers** *or* **VS Code** with the "Extension Pack for Java"
4. The **MySQL JDBC driver** (one `.jar` file) - see step 3 below. It is the "J" in JDBC: Java cannot talk to MySQL without it.

## Step-by-step

### 1. Create the database
Open `database/dictionary.sql` in MySQL Workbench and click **Execute** (lightning icon), or run
```
mysql -u root -p < database/dictionary.sql
```
It creates `dictionary_db`, 4 tables, **40 sample words**, synonyms/antonyms, some sample history and the admin account **admin / admin123**.

### 2. Put your MySQL password in `config.properties`
```
db.username=root
db.password=YOUR_PASSWORD
```

### 3. Add the JDBC driver
1. Download **Connector/J** from https://dev.mysql.com/downloads/connector/j/ - choose **Platform Independent** (ZIP).
2. Unzip it, copy `mysql-connector-j-8.x.x.jar` into this project's **`lib`** folder.
3. **Rename it** to `mysql-connector-j.jar`.

### 4. Run the project (choose one)

**Eclipse**
1. `File > Import > General > Existing Projects into Workspace` -> select the `DictionaryProject` folder -> Finish.
2. If you see a red error mentioning the jar, press **F5** on the project (refresh) and check that `lib/mysql-connector-j.jar` exists.
3. Open `src/com/dictionary/Main.java` -> right-click -> **Run As > Java Application**.

**VS Code**
1. Install the **Extension Pack for Java**.
2. `File > Open Folder...` -> select `DictionaryProject`.
3. Open `src/com/dictionary/Main.java` and click **Run** above `public static void main`.

**No IDE (terminal)**
- Windows: double-click `run.bat` (or run it in a Command Prompt inside the project folder)
- Linux/Mac: `./run.sh`

You should see:
```
[OK] Connected to MySQL.
[OK] Dictionary is running ->  http://localhost:8080/
```

### 5. Open the application
| Page | URL |
|---|---|
| Home / search | http://localhost:8080/ |
| History & statistics | http://localhost:8080/history |
| Admin login | http://localhost:8080/login  (**admin / admin123**) |

Stop the program with the red **Stop** button (Eclipse/VS Code) or **Ctrl+C**.

## Quick test
1. Search `happy` -> meaning, synonyms, antonyms, example.
2. Search `aple` -> "not found" page with **apple** suggested -> click it.
3. Open http://localhost:8080/admin/words while logged out -> you are sent to the login page.
4. Log in -> add the word `ocean` -> edit it -> delete it.

## Project structure
```
DictionaryProject/
├── config.properties            <- database password, port (edit this)
├── run.bat / run.sh             <- compile + run without an IDE
├── lib/                         <- put mysql-connector-j.jar here
├── database/dictionary.sql      <- database + sample data
├── docs/PROJECT_GUIDE.md        <- full explanation + viva questions
├── web/
│   ├── css/style.css            <- all styling
│   └── templates/               <- HTML pages: layout, home, result, notfound,
│                                   history, login, dashboard, words, wordform, confirm, error
└── src/com/dictionary/
    ├── Main.java                <- starts the web server (RUN THIS)
    ├── controller/              <- BaseHandler, HomeHandler, SearchHandler, LoginHandler,
    │                               DashboardHandler, WordHandler, HistoryHandler, StaticFileHandler
    ├── dao/                     <- DictionaryDAO, AdminDAO, HistoryDAO   (all SQL is here)
    ├── model/                   <- Word, Admin, SearchHistory, WordStat
    └── util/                    <- Config, DBConnection, WordSuggestion (edit distance),
                                    SessionManager, TemplateEngine, PasswordUtil, HtmlUtil
```

## Troubleshooting
| Problem | Fix |
|---|---|
| `[WARNING] Cannot connect to MySQL: Access denied` | wrong password in `config.properties` |
| `Unknown database 'dictionary_db'` | run `dictionary.sql` first |
| `MySQL driver not found` / `ClassNotFoundException` | jar missing or not named `mysql-connector-j.jar` in `lib` (Eclipse: refresh with F5) |
| `Communications link failure` | the MySQL service is not running |
| `config.properties not found ... using default settings` | start the program from the project's main folder (Eclipse/VS Code do this automatically; for the terminal `cd` into the folder first) |
| `Address already in use` | another program uses port 8080 - change `server.port` in `config.properties` |
| Pages show but look unstyled | the `web` folder must be next to `config.properties` (`web.dir=web`) |
| Error page "Something went wrong" | the real reason is printed in the Eclipse/VS Code **Console** |
