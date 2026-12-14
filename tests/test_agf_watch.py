import datetime
import sqlite3

import scripts.forward_v5 as fv
from ganyan.live_odds import IST_TZ

DAY = "2026-12-14"
NOW = datetime.datetime(2026, 12, 14, 14, 0, tzinfo=IST_TZ)
RACES = [
    ("r_adana_1", "Adana", "14:30", "scheduled"),   # 30 dk: izlenir
    ("r_izmir_2", "İzmir", "14:50", "scheduled"),   # 50 dk: izlenir
    ("r_adana_9", "Adana", "16:00", "scheduled"),   # 120 dk: pencere dışı
    ("r_izmir_1", "İzmir", "13:30", "result"),      # bitmiş: izlenmez
]


def test_pencere_icindeki_sehirler():
    assert fv.agf_watch_cities(RACES, NOW, DAY, None) == ["Adana", "İzmir"]


def test_bitmis_ve_pencere_disi_koşular_secilmez():
    only_late = [("x", "Ankara", "16:30", "scheduled"), ("y", "Bursa", "13:00", "result")]
    assert fv.agf_watch_cities(only_late, NOW, DAY, None) == []


def test_5_dakika_siniri():
    recent = NOW - datetime.timedelta(minutes=2)
    old = NOW - datetime.timedelta(minutes=6)
    assert fv.agf_watch_cities(RACES, NOW, DAY, recent) == []
    assert fv.agf_watch_cities(RACES, NOW, DAY, old) == ["Adana", "İzmir"]


def test_son_yakalama_sorgusu(tmp_path):
    db = sqlite3.connect(str(tmp_path / "m.db"))
    db.execute("CREATE TABLE races (race_id TEXT PRIMARY KEY, date TEXT)")
    db.execute("CREATE TABLE agf_snapshots (race_id TEXT, prog_no INT, captured_at TEXT, agf_pct REAL, agf_rank INT)")
    db.execute("INSERT INTO races VALUES ('r1', ?)", (DAY,))
    db.execute("INSERT INTO races VALUES ('r2', '2026-12-13')")
    db.execute("INSERT INTO agf_snapshots VALUES ('r1', 1, '2026-12-14T13:50:00+03:00', 20.0, 1)")
    db.execute("INSERT INTO agf_snapshots VALUES ('r1', 1, '2026-12-14T13:58:00+03:00', 22.0, 1)")
    db.execute("INSERT INTO agf_snapshots VALUES ('r2', 1, '2026-12-13T23:00:00+03:00', 5.0, 1)")
    db.commit()
    assert fv._last_agf_capture(db, DAY) == datetime.datetime.fromisoformat("2026-12-14T13:58:00+03:00")
    assert fv._last_agf_capture(db, "2026-12-20") is None
