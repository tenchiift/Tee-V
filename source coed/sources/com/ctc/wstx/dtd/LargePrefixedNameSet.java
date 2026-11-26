package com.ctc.wstx.dtd;

import com.ctc.wstx.util.PrefixedName;
import java.util.Iterator;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class LargePrefixedNameSet extends PrefixedNameSet {
    static final int MIN_HASH_AREA = 8;
    final Bucket[] mBuckets;
    final PrefixedName[] mNames;
    final boolean mNsAware;

    public static final class Bucket {
        final PrefixedName mName;
        final Bucket mNext;

        public Bucket(PrefixedName prefixedName, Bucket bucket) {
            this.mName = prefixedName;
            this.mNext = bucket;
        }

        public PrefixedName getName() {
            return this.mName;
        }

        public Bucket getNext() {
            return this.mNext;
        }
    }

    public LargePrefixedNameSet(boolean z10, PrefixedName[] prefixedNameArr) {
        Bucket bucket;
        this.mNsAware = z10;
        int length = prefixedNameArr.length;
        int i10 = 8;
        while (i10 < ((length + 7) >> 3) + length) {
            i10 += i10;
        }
        this.mNames = new PrefixedName[i10];
        int i11 = i10 - 1;
        Bucket[] bucketArr = null;
        for (PrefixedName prefixedName : prefixedNameArr) {
            int iHashCode = prefixedName.hashCode() & i11;
            PrefixedName[] prefixedNameArr2 = this.mNames;
            if (prefixedNameArr2[iHashCode] == null) {
                prefixedNameArr2[iHashCode] = prefixedName;
            } else {
                int i12 = iHashCode >> 2;
                if (bucketArr == null) {
                    bucketArr = new Bucket[i10 >> 2];
                    bucket = null;
                } else {
                    bucket = bucketArr[i12];
                }
                bucketArr[i12] = new Bucket(prefixedName, bucket);
            }
        }
        this.mBuckets = bucketArr;
    }

    @Override // com.ctc.wstx.dtd.PrefixedNameSet
    public void appendNames(StringBuilder sb2, String str) {
        TreeSet treeSet = new TreeSet();
        int i10 = 0;
        while (true) {
            PrefixedName[] prefixedNameArr = this.mNames;
            if (i10 >= prefixedNameArr.length) {
                break;
            }
            PrefixedName prefixedName = prefixedNameArr[i10];
            if (prefixedName != null) {
                treeSet.add(prefixedName);
            }
            i10++;
        }
        if (this.mBuckets != null) {
            for (int i11 = 0; i11 < (this.mNames.length >> 2); i11++) {
                for (Bucket next = this.mBuckets[i11]; next != null; next = next.getNext()) {
                    treeSet.add(next.getName());
                }
            }
        }
        Iterator it = treeSet.iterator();
        boolean z10 = true;
        while (it.hasNext()) {
            if (z10) {
                z10 = false;
            } else {
                sb2.append(str);
            }
            sb2.append(((PrefixedName) it.next()).toString());
        }
    }

    @Override // com.ctc.wstx.dtd.PrefixedNameSet
    public boolean contains(PrefixedName prefixedName) {
        PrefixedName[] prefixedNameArr = this.mNames;
        int iHashCode = prefixedName.hashCode() & (prefixedNameArr.length - 1);
        PrefixedName prefixedName2 = prefixedNameArr[iHashCode];
        if (prefixedName2 != null && prefixedName2.equals(prefixedName)) {
            return true;
        }
        Bucket[] bucketArr = this.mBuckets;
        if (bucketArr == null) {
            return false;
        }
        for (Bucket next = bucketArr[iHashCode >> 2]; next != null; next = next.getNext()) {
            if (next.getName().equals(prefixedName)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.ctc.wstx.dtd.PrefixedNameSet
    public boolean hasMultiple() {
        return true;
    }
}
