mpca=`cat multi-paxos.json | jq -r '.aggregate."region-0".max.p50'`
mpva=`cat multi-paxos.json | jq -r '.aggregate."region-1".max.p50'`
mpir=`cat multi-paxos.json | jq -r '.aggregate."region-2".max.p50'`
eca=`cat epaxos-thrifty.json | jq -r '.aggregate."region-0".max.p50'`
eva=`cat epaxos-thrifty.json | jq -r '.aggregate."region-1".max.p50'`
eir=`cat epaxos-thrifty.json | jq -r '.aggregate."region-2".max.p50'`
tca=`cat tupaq.json | jq -r '.aggregate."region-0".max.p50'`
tva=`cat tupaq.json | jq -r '.aggregate."region-1".max.p50'`
tir=`cat tupaq.json | jq -r '.aggregate."region-2".max.p50'`
echo ",Multi-Paxos,EPaxos-thrifty,TUPAQ" > combined.csv
echo "CA,$mpca,$eca,$tca" >> combined.csv
echo "VA,$mpva,$eva,$tva" >> combined.csv
echo "IR,$mpir,$eir,$tir" >> combined.csv
