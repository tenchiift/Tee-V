package com.ctc.wstx.dtd;

import com.ctc.wstx.util.PrefixedName;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class DFAState {
    final boolean mAccepting;
    final int mIndex;
    HashMap<PrefixedName, DFAState> mNext = new HashMap<>();
    BitSet mTokenSet;

    public DFAState(int i10, BitSet bitSet) {
        this.mIndex = i10;
        this.mAccepting = bitSet.get(0);
        this.mTokenSet = bitSet;
    }

    public static DFAState constructDFA(ContentSpec contentSpec) {
        ModelNode modelNodeRewrite = contentSpec.rewrite();
        TokenModel nullToken = TokenModel.getNullToken();
        ConcatModel concatModel = new ConcatModel(modelNodeRewrite, nullToken);
        ArrayList arrayList = new ArrayList();
        arrayList.add(nullToken);
        concatModel.indexTokens(arrayList);
        int size = arrayList.size();
        BitSet[] bitSetArr = new BitSet[size];
        PrefixedName[] prefixedNameArr = new PrefixedName[size];
        for (int i10 = 0; i10 < size; i10++) {
            bitSetArr[i10] = new BitSet(size);
            prefixedNameArr[i10] = ((TokenModel) arrayList.get(i10)).getName();
        }
        concatModel.calcFollowPos(bitSetArr);
        BitSet bitSet = new BitSet(size);
        concatModel.addFirstPos(bitSet);
        DFAState dFAState = new DFAState(0, bitSet);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(dFAState);
        HashMap map = new HashMap();
        map.put(bitSet, dFAState);
        for (int i11 = 0; i11 < arrayList2.size(); i11++) {
            ((DFAState) arrayList2.get(i11)).calcNext(prefixedNameArr, bitSetArr, arrayList2, map);
        }
        return dFAState;
    }

    public void calcNext(PrefixedName[] prefixedNameArr, BitSet[] bitSetArr, List<DFAState> list, Map<BitSet, DFAState> map) {
        BitSet bitSet = (BitSet) this.mTokenSet.clone();
        this.mTokenSet = null;
        int iNextSetBit = -1;
        while (true) {
            iNextSetBit = bitSet.nextSetBit(iNextSetBit + 1);
            if (iNextSetBit < 0) {
                return;
            }
            PrefixedName prefixedName = prefixedNameArr[iNextSetBit];
            if (prefixedName != null) {
                BitSet bitSet2 = (BitSet) bitSetArr[iNextSetBit].clone();
                int iNextSetBit2 = iNextSetBit;
                while (true) {
                    iNextSetBit2 = bitSet.nextSetBit(iNextSetBit2 + 1);
                    if (iNextSetBit2 <= 0) {
                        break;
                    } else if (prefixedNameArr[iNextSetBit2] == prefixedName) {
                        bitSet.clear(iNextSetBit2);
                        bitSet2.or(bitSetArr[iNextSetBit2]);
                    }
                }
                DFAState dFAState = map.get(bitSet2);
                if (dFAState == null) {
                    dFAState = new DFAState(list.size(), bitSet2);
                    list.add(dFAState);
                    map.put(bitSet2, dFAState);
                }
                this.mNext.put(prefixedName, dFAState);
            }
        }
    }

    public DFAState findNext(PrefixedName prefixedName) {
        return this.mNext.get(prefixedName);
    }

    public int getIndex() {
        return this.mIndex;
    }

    public TreeSet<PrefixedName> getNextNames() {
        TreeSet<PrefixedName> treeSet = new TreeSet<>();
        Iterator<PrefixedName> it = this.mNext.keySet().iterator();
        while (it.hasNext()) {
            treeSet.add(it.next());
        }
        return treeSet;
    }

    public boolean isAcceptingState() {
        return this.mAccepting;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append("State #" + this.mIndex + ":\n");
        StringBuilder sb3 = new StringBuilder("  Accepting: ");
        sb3.append(this.mAccepting);
        sb2.append(sb3.toString());
        sb2.append("\n  Next states:\n");
        for (Map.Entry<PrefixedName, DFAState> entry : this.mNext.entrySet()) {
            sb2.append(entry.getKey());
            sb2.append(" -> ");
            sb2.append(entry.getValue().getIndex());
            sb2.append("\n");
        }
        return sb2.toString();
    }
}
