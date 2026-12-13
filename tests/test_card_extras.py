"""Koşu kartındaki son galop ve takı değişikliği alanları."""
import sqlite3

from scripts.send_whatsapp_links import _equip_changes, _galops, _past_races


def _db():
    c = sqlite3.connect(":memory:")
    c.executescript(
        "CREATE TABLE races(race_id TEXT, date TEXT);"
        "CREATE TABLE runners(race_id TEXT, horse_key TEXT, name_raw TEXT, scratched INT);"
        "CREATE TABLE workouts(horse_key TEXT, date TEXT, d1600, d1400, d1200, d1000, d800, d600, d400, d200);"
    )
    return c


def test_galop_latest_before_race_day():
    c = _db()
    ins = "INSERT INTO workouts VALUES (?,?,NULL,NULL,NULL,NULL,?,?,?,NULL)"
    c.executemany(ins, [
        ("a", "2026-12-01", 53.0, 39.0, 26.0),
        ("a", "2026-12-10", 52.2, 38.0, 25.0),
        ("a", "2026-12-12", 50.0, 37.0, 24.0),     # koşu günü: sayılmaz
        ("b", "2026-05-01", 52.0, None, 25.0),     # 60 günden eski
        ("c", "2026-12-09", None, None, None),     # derecesiz
    ])
    assert _galops(c, ["a", "b", "c"], "2026-12-12") == {
        "a": ["10.12 · 800: 52,2 · 400: 25,0", "01.12 · 800: 53,0 · 400: 26,0"]}


def test_equipment_change_against_previous_start():
    c = _db()
    c.executemany("INSERT INTO races VALUES (?,?)", [("r1", "2026-11-01"), ("r2", "2026-11-20"), ("r3", "2026-11-25")])
    c.executemany("INSERT INTO runners VALUES (?,?,?,?)", [
        ("r1", "a", "AT KG", 0),
        ("r2", "a", "AT KG SK", 0),
        ("r3", "a", "AT DB", 1),                  # koşmadığı koşu sayılmaz
        ("r2", "b", "ÖTEKİ K", 0),
    ])
    today = {"a": "AT KG DB", "b": "ÖTEKİ KUL", "c": "YENİ KG"}
    assert _equip_changes(c, today, "2026-12-12") == {"a": "+DB −SK"}


def test_past_races_newest_six_before_race_day():
    c = sqlite3.connect(":memory:")
    c.executescript(
        "CREATE TABLE races(race_id TEXT, date TEXT, city TEXT, distance INT, surface TEXT, status TEXT);"
        "CREATE TABLE runners(race_id TEXT, horse_key TEXT, finish INT, scratched INT);"
    )
    for day in range(1, 10):
        status = "scheduled" if day == 8 else "result"          # sonuçsuz koşu sayılmaz
        c.execute("INSERT INTO races VALUES (?,?,?,?,?,?)", (f"r{day}", f"2026-11-{day:02d}", "İzmir", 1400, "Kum", status))
        c.execute("INSERT INTO runners VALUES (?,?,?,?)", (f"r{day}", "a", None if day == 9 else day, int(day == 7)))
    got = _past_races(c, ["a"], "2026-12-01")["a"]
    assert [row[3] for row in got] == [None, 6, 5, 4, 3, 2]
    assert got[0] == ["09.11.2026", "İzmir", "1400 m Kum", None]
