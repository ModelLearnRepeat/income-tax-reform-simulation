"""Führt die eigenen Projekt-Notebooks in getrennten Namensräumen aus."""
import argparse
import json
import os
from pathlib import Path

import matplotlib
import numpy as np

ROOT = Path(__file__).resolve().parent
matplotlib.use("Agg")


def notebook(name):
    """Führt nur die Codezellen der benannten, vertrauenswürdigen Projektdatei aus."""
    path = ROOT / "notebooks" / f"{name}.ipynb"
    doc = json.loads(path.read_text(encoding="utf-8"))
    env = {"__name__": "__main__", "display": lambda *args, **kwargs: None}
    print(f"\n{name}")
    for cell in doc["cells"]:
        if cell["cell_type"] == "code":
            code = compile("".join(cell["source"]), f"{name}/{cell['id']}", "exec")
            exec(code, env)
    return env


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--eda", action="store_true", help="Auch den Destatis-Originalbericht verarbeiten")
    args = parser.parse_args()
    if not __debug__:
        raise RuntimeError("Das Projekt benötigt aktivierte Assertions. Bitte Python ohne -O starten.")
    os.chdir(ROOT)
    if args.eda:
        data = notebook("01_Datenbasis_und_EDA")
        assert data["max_diff"] < 1e-12
    model = notebook("02_Deterministische_Mikrosimulation")
    check = notebook("03_Sensitivitaetsanalyse")
    cols = ["Ohne_EUR", "Mit_EUR", "Differenz_EUR"]
    total = model["start"][cols].sum().to_numpy()
    np.testing.assert_allclose(total, [49517263, 43402989.19, 6114273.81], rtol=0, atol=0.01)
    np.testing.assert_allclose(total, check["referenz"][cols].iloc[0], rtol=0, atol=0.01)
    bounds = check["ausgang"](check["zusatz"])[check["spalten"]].iloc[0]
    np.testing.assert_allclose(bounds.to_numpy(), model["vergleich_form"]["Differenz_EUR"],
                               rtol=0, atol=0.01)
    print("\nGeprüfte Beträge in Euro")
    print(check["referenz"][cols].round(2).to_string(index=False))
    print(model["vergleich_form"].round(2).to_string())
    print("Alle Rechenprüfungen bestanden.")


if __name__ == "__main__":
    main()
