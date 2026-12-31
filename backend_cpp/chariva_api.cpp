#include "httplib.h"
#include <sqlite3.h>
#include <nlohmann/json.hpp>
#include <iostream>
using json = nlohmann::json;

// CHARIVA C++ REST API
// Manages characters, stories, favourites, bookmarks, and quizzes.
// Build: g++ chariva_api.cpp -lsqlite3 -lpthread -o chariva_api

static sqlite3* db = nullptr;

json rows_to_json(sqlite3_stmt* stmt) {
    json arr = json::array();
    while (sqlite3_step(stmt) == SQLITE_ROW) {
        json obj;
        int cols = sqlite3_column_count(stmt);
        for (int i = 0; i < cols; i++) {
            const char* name = sqlite3_column_name(stmt, i);
            const char* val = (const char*)sqlite3_column_text(stmt, i);
            obj[name] = val ? val : "";
        }
        arr.push_back(obj);
    }
    return arr;
}

int main() {
    if (sqlite3_open("chariva.db", &db) != SQLITE_OK) {
        std::cerr << "DB open failed\n"; return 1;
    }
    const char* schema = R"SQL(
    CREATE TABLE IF NOT EXISTS characters(id TEXT PRIMARY KEY,name TEXT,origin TEXT,era TEXT,category TEXT,tagline TEXT,description TEXT,traits TEXT,imageEmoji TEXT);
    CREATE TABLE IF NOT EXISTS stories(id INTEGER PRIMARY KEY AUTOINCREMENT,character_id TEXT,title TEXT);
    CREATE TABLE IF NOT EXISTS favorites(id TEXT PRIMARY KEY);
    CREATE TABLE IF NOT EXISTS bookmarks(id TEXT PRIMARY KEY);
    CREATE TABLE IF NOT EXISTS quizzes(id INTEGER PRIMARY KEY AUTOINCREMENT,question TEXT,option_a TEXT,option_b TEXT,option_c TEXT,answer TEXT,character_id TEXT);
    CREATE TABLE IF NOT EXISTS quiz_scores(id INTEGER PRIMARY KEY AUTOINCREMENT,quiz TEXT,score INTEGER,total INTEGER,created_at TEXT);
    )SQL";
    sqlite3_exec(db, schema, nullptr, nullptr, nullptr);

    httplib::Server svr;
    svr.set_default_headers({{"Content-Type","application/json"},{"Access-Control-Allow-Origin","*"}});

    svr.Get("/api/health", [](const httplib::Request&, httplib::Response& res){ res.set_content("{\"status\":\"ok\",\"app\":\"CHARIVA\"}","application/json"); });

    svr.Get("/api/characters", [](const httplib::Request&, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"SELECT * FROM characters", -1, &st, nullptr);
        res.set_content(rows_to_json(st).dump(), "application/json"); sqlite3_finalize(st);
    });

    svr.Get(R"(/api/characters/(.+))", [](const httplib::Request& req, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"SELECT * FROM characters WHERE id=?", -1, &st, nullptr);
        sqlite3_bind_text(st,1,req.matches[1].str().c_str(),-1,SQLITE_TRANSIENT);
        auto j = rows_to_json(st); sqlite3_finalize(st);
        res.set_content(j.empty()?"{}":j[0].dump(), "application/json");
    });

    svr.Get("/api/stories", [](const httplib::Request& req, httplib::Response& res){
        std::string cid = req.has_param("character_id") ? req.get_param_value("character_id") : "";
        sqlite3_stmt* st;
        if (cid.empty()) sqlite3_prepare_v2(db,"SELECT * FROM stories", -1, &st, nullptr);
        else { sqlite3_prepare_v2(db,"SELECT * FROM stories WHERE character_id=?", -1, &st, nullptr); sqlite3_bind_text(st,1,cid.c_str(),-1,SQLITE_TRANSIENT); }
        res.set_content(rows_to_json(st).dump(), "application/json"); sqlite3_finalize(st);
    });

    svr.Get("/api/favorites", [](const httplib::Request&, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"SELECT * FROM favorites", -1, &st, nullptr);
        res.set_content(rows_to_json(st).dump(), "application/json"); sqlite3_finalize(st);
    });
    svr.Post("/api/favorites", [](const httplib::Request& req, httplib::Response& res){
        auto j = json::parse(req.body, nullptr, false);
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"INSERT OR IGNORE INTO favorites(id) VALUES(?)", -1, &st, nullptr);
        sqlite3_bind_text(st,1,j.value("id","").c_str(),-1,SQLITE_TRANSIENT); sqlite3_step(st); sqlite3_finalize(st);
        res.set_content("{\"ok\":true}","application/json");
    });
    svr.Delete(R"(/api/favorites/(.+))", [](const httplib::Request& req, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"DELETE FROM favorites WHERE id=?", -1, &st, nullptr);
        sqlite3_bind_text(st,1,req.matches[1].str().c_str(),-1,SQLITE_TRANSIENT); sqlite3_step(st); sqlite3_finalize(st);
        res.set_content("{\"ok\":true}","application/json");
    });

    svr.Get("/api/bookmarks", [](const httplib::Request&, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"SELECT * FROM bookmarks", -1, &st, nullptr);
        res.set_content(rows_to_json(st).dump(), "application/json"); sqlite3_finalize(st);
    });
    svr.Post("/api/bookmarks", [](const httplib::Request& req, httplib::Response& res){
        auto j = json::parse(req.body, nullptr, false);
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"INSERT OR IGNORE INTO bookmarks(id) VALUES(?)", -1, &st, nullptr);
        sqlite3_bind_text(st,1,j.value("id","").c_str(),-1,SQLITE_TRANSIENT); sqlite3_step(st); sqlite3_finalize(st);
        res.set_content("{\"ok\":true}","application/json");
    });
    svr.Delete(R"(/api/bookmarks/(.+))", [](const httplib::Request& req, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"DELETE FROM bookmarks WHERE id=?", -1, &st, nullptr);
        sqlite3_bind_text(st,1,req.matches[1].str().c_str(),-1,SQLITE_TRANSIENT); sqlite3_step(st); sqlite3_finalize(st);
        res.set_content("{\"ok\":true}","application/json");
    });

    svr.Get("/api/quizzes", [](const httplib::Request&, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"SELECT * FROM quizzes", -1, &st, nullptr);
        res.set_content(rows_to_json(st).dump(), "application/json"); sqlite3_finalize(st);
    });
    svr.Post("/api/quizzes", [](const httplib::Request& req, httplib::Response& res){
        auto j = json::parse(req.body, nullptr, false);
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"INSERT INTO quizzes(question,option_a,option_b,option_c,answer,character_id) VALUES(?,?,?,?,?,?)",-1,&st,nullptr);
        auto b=[&](int i,const char*k){ std::string v=j.value(k,""); sqlite3_bind_text(st,i,v.c_str(),-1,SQLITE_TRANSIENT); };
        b(1,"question"); b(2,"option_a"); b(3,"option_b"); b(4,"option_c"); b(5,"answer"); b(6,"character_id");
        sqlite3_step(st); sqlite3_finalize(st); res.set_content("{\"ok\":true}","application/json");
    });
    svr.Post("/api/quiz-scores", [](const httplib::Request& req, httplib::Response& res){
        auto j = json::parse(req.body, nullptr, false);
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"INSERT INTO quiz_scores(quiz,score,total,created_at) VALUES(?,?,?,datetime('now'))",-1,&st,nullptr);
        std::string q=j.value("quiz",""); sqlite3_bind_text(st,1,q.c_str(),-1,SQLITE_TRANSIENT);
        sqlite3_bind_int(st,2,j.value("score",0)); sqlite3_bind_int(st,3,j.value("total",0));
        sqlite3_step(st); sqlite3_finalize(st); res.set_content("{\"ok\":true}","application/json");
    });
    svr.Get("/api/quiz-scores", [](const httplib::Request&, httplib::Response& res){
        sqlite3_stmt* st; sqlite3_prepare_v2(db,"SELECT * FROM quiz_scores ORDER BY id DESC", -1, &st, nullptr);
        res.set_content(rows_to_json(st).dump(), "application/json"); sqlite3_finalize(st);
    });

    std::cout << "CHARIVA API running on http://0.0.0.0:8080\n";
    svr.listen("0.0.0.0", 8080);
    sqlite3_close(db);
    return 0;
}
