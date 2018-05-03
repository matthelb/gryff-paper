mpca=`cat multi-paxos.json | jq -r '.aggregate."region-0".max.p50'`
mpva=`cat multi-paxos.json | jq -r '.aggregate."region-1".max.p50'`
mpir=`cat multi-paxos.json | jq -r '.aggregate."region-2".max.p50'`
mpor=`cat multi-paxos.json | jq -r '.aggregate."region-3".max.p50'`
mpjp=`cat multi-paxos.json | jq -r '.aggregate."region-4".max.p50'`
eca=`cat epaxos-thrifty.json | jq -r '.aggregate."region-0".max.p50'`
eva=`cat epaxos-thrifty.json | jq -r '.aggregate."region-1".max.p50'`
eir=`cat epaxos-thrifty.json | jq -r '.aggregate."region-2".max.p50'`
eor=`cat epaxos-thrifty.json | jq -r '.aggregate."region-3".max.p50'`
ejp=`cat epaxos-thrifty.json | jq -r '.aggregate."region-4".max.p50'`
tca=`cat tupaq.json | jq -r '.aggregate."region-0".max.p50'`
tva=`cat tupaq.json | jq -r '.aggregate."region-1".max.p50'`
tir=`cat tupaq.json | jq -r '.aggregate."region-2".max.p50'`
tor=`cat tupaq.json | jq -r '.aggregate."region-3".max.p50'`
tjp=`cat tupaq.json | jq -r '.aggregate."region-4".max.p50'`
echo ",Multi-Paxos,EPaxos-thrifty,TUPAQ" > combined.csv
echo "CA,$mpca,$eca,$tca" >> combined.csv
echo "VA,$mpva,$eva,$tva" >> combined.csv
echo "IR,$mpir,$eir,$tir" >> combined.csv
echo "OR,$mpor,$eor,$tor" >> combined.csv
echo "JP,$mpjp,$ejp,$tjp" >> combined.csv
