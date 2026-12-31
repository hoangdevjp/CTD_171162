"""Rebuild the three presentation examples and compare with the lab VM."""
import csv
from concurrent.futures import ThreadPoolExecutor
from check import ROOT, OUT, RESULT, reference, task, V

CASES = {
    "demo_tang": [("7\n", "17\n")],
    "tich": [("2\n", "1\n"), ("4\n", "20\n"), ("5\n", "120\n")],
    "demo_swap": [("9\n2\n", "2\n9\n")],
}

def main():
    OUT.mkdir(exist_ok=True)
    RESULT.mkdir(exist_ok=True)
    jobs = []
    for name, cases in CASES.items():
        inputs, wanted = zip(*cases)
        refs = [reference(name, data) for data in inputs]
        if tuple(refs) != wanted:
            raise RuntimeError(f"Check {name}: {refs}")
        jobs.extend((name, v, inputs, refs) for v in V)
    with ThreadPoolExecutor(max_workers=4) as pool:
        rows = [r for batch in pool.map(task, jobs) for r in batch]
    if any(r[6] != "PASS" for r in rows):
        raise RuntimeError("RARS output mismatch")
    with (RESULT/"slides.csv").open("w", encoding="utf8", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["program","case","version","bytes","basic","executed","status","RARS_input","VM","RARS"])
        writer.writerows(rows)
    print(f"{len(rows)} checks passed")

if __name__ == "__main__":
    main()
