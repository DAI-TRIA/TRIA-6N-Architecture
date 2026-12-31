import csv,itertools,pathlib
def code(xs,r):
 return sum((x+1)*3**i for i,x in enumerate(xs[::r]))
def rows(n):
 with open('data/'+n+'.csv') as f:return list(csv.reader(f))[1:]
table=rows('n6')
assert len(table)==81
keys=[]
for k,row in enumerate(table):
 w=list(map(int,row))
 assert len(w)==13 and all(-1<=x<=1 for x in w) and code(w[:4],-1)==k
 keys.append(code(w[4:],1))
assert len(set(keys))==81
with open('Tria/Data.lean','w') as f:
 print('namespace Tria\ndef published : Nat → Nat',file=f)
 for k,v in enumerate(keys):print(f'  | {k} => {v}',file=f)
 print('  | _ => 19683\ndef inverse : Nat → Nat',file=f)
 for k,v in enumerate(keys):print(f'  | {v} => {k}',file=f)
 print('  | _ => 81\nend Tria',file=f)
face=rows('face')
assert len(face)==19683
s=''
for k,row in enumerate(face):
 assert int(row[0])==k and row[1]==''.join(str(k//3**i%3) for i in range(9))
 for j in range(3):
  a=list(map(int,row[2+6*j:8+6*j]))
  assert all(-1<=x<=1 for x in a[:4]) and all(0<=x<j+2 for x in a[4:])
  s+=chr(40+code(a[:4],-1))+chr(40+a[4]*4+a[5])
open('Tria/Witness.lean','w').write('namespace Tria\ndef certificate : String := "'+s.replace('\\','\\\\')+'"\nend Tria\n')
