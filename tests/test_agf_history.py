import importlib.util
import pathlib

import pytest

_SPEC = importlib.util.spec_from_file_location(
    "send_whatsapp_links", pathlib.Path(__file__).resolve().parents[1] / "scripts" / "send_whatsapp_links.py"
)
wl = importlib.util.module_from_spec(_SPEC)
_SPEC.loader.exec_module(wl)


def test_agf_history_son_deger_ve_seri():
    rows = [
        (("r1", 3), "2026-12-01T19:22:39+03:00", 10.0),
        (("r1", 3), "2026-12-01T19:52:56+03:00", 12.5),
        (("r1", 3), "2026-12-01T20:22:16+03:00", 0.0),      # yok sayılır
        (("r1", 5), "2026-12-01T19:22:39+03:00", 4.0),      # tek görüntü: seri yok, son değer var
        (("r1", 7), "2026-12-01T19:22:39+03:00", None),
    ]
    last, hist = wl._agf_history(rows)
    assert last == {("r1", 3): 12.5, ("r1", 5): 4.0}
    assert hist == {("r1", 3): [["19:22", 10.0], ["19:52", 12.5]]}


def test_agf_history_bos():
    assert wl._agf_history([]) == ({}, {})


def test_agf_history_uzun_seri_ilk_deger_ve_son_12():
    rows = [(("r1", 1), f"2026-12-01T12:{m:02d}:00+03:00", float(m + 1)) for m in range(30)]
    _, hist = wl._agf_history(rows)
    seri = hist[("r1", 1)]
    assert len(seri) == 13
    assert seri[0] == ["12:00", 1.0]
    assert seri[1] == ["12:18", 19.0] and seri[-1] == ["12:29", 30.0]
