"""Check the pose/foot trace produced by the real Win64 episode-first-capture scenario."""
import argparse
import csv
from pathlib import Path

from import_first_stage_motion import DESTINATION, read


def check(trace):
    with trace.open(encoding="utf-8-sig",newline="") as stream:
        observations=list(csv.DictReader(stream,delimiter="\t"))
    specials=read(DESTINATION.parent/"SkillActors/Clips.json")["clips"]
    clips={str(r["skillId"]):dict(r,firstEpisodeLook=False) for r in specials}
    clips.update({r["texture"]:r for r in read(DESTINATION/"Clips.json")["clips"]})
    frames={}
    by_actor={}
    moving_positions={}
    frozen_pairs=0
    for row in observations:
        sheet=row["sheet"]
        c=clips[sheet]
        uid,action=c["unitId"],c["action"]
        assert c["firstEpisodeLook"]==(uid in (1,2,45)), sheet
        frames.setdefault((uid,action),set()).add((row["u"],row["v"]))
        token=row["actor"]
        last=by_actor.get(token)
        if last and last["frozen"]==row["frozen"]=="True" and last["tick"]==row["tick"]:
            assert (last["sheet"],last["u"],last["v"])==(sheet,row["u"],row["v"]), (last,row)
            frozen_pairs+=1
        by_actor[token]=row
        if action=="move" and token.startswith("Ally"):
            key=uid,row["tick"]
            moving_positions.setdefault(key,[]).append(float(row["floor_x"]))
    assert {uid for uid,_ in frames}=={1,2,19,45,108,117,168}
    assert all(len(frames.get((uid,"move"),()))>=2 for uid in (1,2,45))
    assert all(any(u==uid and a.startswith("atk") and len(poses)>=2 for (u,a),poses in frames.items())
               for uid in (1,2,45))
    survivors=[uid for uid in (1,2,45) if (uid,"death") not in frames]
    assert survivors and all(len(frames.get((uid,"cheer"),()))>=2 for uid in survivors)
    assert any(uid in (19,108,117,168) and a=="death" and len(p)>=3 for (uid,a),p in frames.items())
    assert any(a=="ult" and len(p)>=3 for (_,a),p in frames.items())
    assert frozen_pairs>=3, "No frames observed during an actual pause/dialogue"
    travel=max((max(xs)-min(xs) for xs in moving_positions.values()),default=0)
    assert travel>100,"No animated run during a held inter-wave combat tick"
    involved=sorted(uid for (uid,a),poses in frames.items() if a=="ult" and poses)
    print(f"{len(observations)} rows; 7 fighters; {len(frames)} unit/action pairs; "
          f"{frozen_pairs} frozen comparisons; run {travel:.1f} canvas units; manual casts {involved}")
    report=trace.with_name("first-episode-statuses.tsv")
    if report.is_file():
        with report.open(encoding="utf-8-sig",newline="") as stream:
            statuses=list(csv.DictReader(stream,delimiter="\t"))
        names={r["status"] for r in statuses}
        assert names=={"EpisodeKill","LichHasteRune","Projectile10008","Impact10008"},names
        grouped={}
        for r in statuses:
            if r["status"]=="LichHasteRune":
                assert r["wave"]=="2" and r["actor"].startswith("Enemy")
                grouped.setdefault(r["actor"],set()).add(int(r["frame"]))
        assert sum(len(f)>4 for f in grouped.values())>=2,grouped
        assert any(r["status"]=="EpisodeKill" and r["wave"]=="1" and r["actor"].startswith("AllyStatus")
                   for r in statuses)
        print("Killing blow and fire arrow/landing visible. Lich rune frames per recipient:",
              {actor:len(n) for actor,n in grouped.items()})


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trace",type=Path)
    check(parser.parse_args().trace)
