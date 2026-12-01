"""Extract the pet gear-score fields used by the campaign squad window."""
import argparse
import json

from import_pets import ASSETS, SRC, load

OUTPUT = ASSETS / "Pets/Resources/BattleArena/PetSquadRatings.json"


def pack():
    tables = load(SRC / "published-pet-tables.json.gz")
    layouts = load(SRC / "pets-and-skill-slots.json.gz")
    # The combat pet's GS counts the active, aura and connection skills. The
    # second and third slots are both support skills for all 68 archived pets.
    assert {tuple(s["active_type"] for s in p["skills"]) for p in layouts} == {
        (1, 5, 5, 3, 6), (1, 5, 5, 4, 6)}
    def column(table, index, field):
        rows = sorted(tables[table], key=lambda r: r[index])
        assert [r[index] for r in rows] == list(range(1, len(rows) + 1))
        return [0] + [r[field] for r in rows]
    slots = tables["pets_slots"]
    gear = [0] * (max(row["id"] for row in slots) + 1)
    for row in slots:
        gear[row["id"]] = row["add_gs"]
    result = dict(PerLevel=tables["pets_settings"]["level_add_gs"], Gear=gear,
                  Rank=column("pets_ranks", "id", "add_gs"),
                  Stars=column("pets_evolve_levels", "id", "add_gs"),
                  Skill=column("pet_skills_levelups", "level", "add_gs"),
                  RankByLevel=column("pets_levels", "level", "rank"),
                  TeamForStars=column("pets_evolve_levels", "id", "supposed_level"))
    return (json.dumps(result, separators=(",", ":")) + "\n").encode()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_bytes() != pack():
            raise SystemExit("PetSquadRatings.json needs regeneration")
    else:
        OUTPUT.write_bytes(pack())
