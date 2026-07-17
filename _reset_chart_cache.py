"""Tiny helper: deletes the .terminal_chart_cache directory next to this
script so the next chart request fetches fresh data and writes a clean
on-disk cache. Run this BEFORE restarting markets_data_api.py if charts
look wrong.

Usage:  py _reset_chart_cache.py
"""
import os, shutil, sys
HERE = os.path.dirname(os.path.abspath(__file__))
CACHE = os.path.join(HERE, ".terminal_chart_cache")
if os.path.isdir(CACHE):
    n = len(os.listdir(CACHE))
    shutil.rmtree(CACHE)
    print(f"Removed {CACHE} ({n} cached files).")
else:
    print(f"No cache directory at {CACHE} (nothing to clear).")
print("Now restart markets_data_api.py and reload markets.html.")
