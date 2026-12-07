import re,os,sys
p="research/evidence/EVIDENCE_LOG.md"
t=open(p).read();bad=0
blocks=re.split(r"\n(?=### E-)",t)[1:]
req=["Claim:","Evidence:","Counter-evidence:","Confidence:","Status:"]
for b in blocks:
    eid=b.split("\n")[0][:20]
    for r in req:
        if r not in b:print(eid,"missing",r);bad+=1
    for m in re.finditer(r"([\w./\-]+\.\w+):L(\d+)(?:-L?(\d+))?",b):
        f,s,e=m.group(1),int(m.group(2)),int(m.group(3) or m.group(2))
        if not os.path.isfile(f):print(eid,"no file",f);bad+=1;continue
        n=sum(1 for _ in open(f,errors="ignore"))
        if s>n or e>n or s>e:print(eid,"bad range",f,s,e,"file lines",n);bad+=1
print("entries:",len(blocks),"problems:",bad);sys.exit(1 if bad else 0)
