package com.ctc.wstx.util;

import javax.xml.stream.Location;

/* JADX INFO: loaded from: classes.dex */
public final class ElementIdMap {
    protected static final int DEFAULT_SIZE = 128;
    protected static final int FILL_PCT = 80;
    protected static final int MIN_SIZE = 16;
    protected ElementId mHead;
    protected int mIndexMask;
    protected int mSize;
    protected int mSizeThreshold;
    protected ElementId[] mTable;
    protected ElementId mTail;

    public ElementIdMap() {
        this(128);
    }

    public ElementIdMap(int i10) {
        int i11 = 16;
        while (i11 < i10) {
            i11 += i11;
        }
        this.mTable = new ElementId[i11];
        this.mIndexMask = i11 - 1;
        this.mSize = 0;
        this.mSizeThreshold = (i11 * 80) / 100;
        this.mTail = null;
        this.mHead = null;
    }

    public static int calcHash(String str) {
        int iCharAt = str.charAt(0);
        int length = str.length();
        for (int i10 = 1; i10 < length; i10++) {
            iCharAt = (iCharAt * 31) + str.charAt(i10);
        }
        return iCharAt;
    }

    public static int calcHash(char[] cArr, int i10, int i11) {
        int i12 = 1;
        int i13 = cArr[i10];
        while (i12 < i11) {
            int i14 = (i13 * 31) + cArr[i10 + i12];
            i12++;
            i13 = i14;
        }
        return i13;
    }

    private void rehash() {
        ElementId[] elementIdArr = this.mTable;
        int length = elementIdArr.length << 2;
        this.mTable = new ElementId[length];
        this.mIndexMask = length - 1;
        this.mSizeThreshold <<= 2;
        int i10 = 0;
        for (ElementId elementId : elementIdArr) {
            while (elementId != null) {
                i10++;
                int iCalcHash = calcHash(elementId.getId()) & this.mIndexMask;
                ElementId elementIdNextColliding = elementId.nextColliding();
                elementId.setNextColliding(this.mTable[iCalcHash]);
                this.mTable[iCalcHash] = elementId;
                elementId = elementIdNextColliding;
            }
        }
        if (i10 != this.mSize) {
            ExceptionUtil.throwInternal("on rehash(): had " + this.mSize + " entries; now have " + i10 + ".");
        }
    }

    public ElementId addDefined(String str, Location location, PrefixedName prefixedName, PrefixedName prefixedName2) {
        ElementId elementIdNextUndefined;
        int iCalcHash = calcHash(str);
        int i10 = this.mIndexMask & iCalcHash;
        ElementId elementIdNextColliding = this.mTable[i10];
        while (elementIdNextColliding != null && !elementIdNextColliding.idMatches(str)) {
            elementIdNextColliding = elementIdNextColliding.nextColliding();
        }
        if (elementIdNextColliding == null) {
            if (this.mSize >= this.mSizeThreshold) {
                rehash();
                i10 = this.mIndexMask & iCalcHash;
            }
            this.mSize++;
            ElementId elementId = new ElementId(str, location, true, prefixedName, prefixedName2);
            elementId.setNextColliding(this.mTable[i10]);
            this.mTable[i10] = elementId;
            return elementId;
        }
        if (!elementIdNextColliding.isDefined()) {
            elementIdNextColliding.markDefined(location);
            if (elementIdNextColliding == this.mHead) {
                do {
                    elementIdNextUndefined = this.mHead.nextUndefined();
                    this.mHead = elementIdNextUndefined;
                    if (elementIdNextUndefined == null) {
                        break;
                    }
                } while (elementIdNextUndefined.isDefined());
                if (this.mHead == null) {
                    this.mTail = null;
                }
            }
        }
        return elementIdNextColliding;
    }

    public ElementId addDefined(char[] cArr, int i10, int i11, int i12, Location location, PrefixedName prefixedName, PrefixedName prefixedName2) {
        ElementId elementIdNextUndefined;
        int i13 = this.mIndexMask & i12;
        ElementId elementIdNextColliding = this.mTable[i13];
        while (elementIdNextColliding != null && !elementIdNextColliding.idMatches(cArr, i10, i11)) {
            elementIdNextColliding = elementIdNextColliding.nextColliding();
        }
        if (elementIdNextColliding == null) {
            if (this.mSize >= this.mSizeThreshold) {
                rehash();
                i13 = this.mIndexMask & i12;
            }
            this.mSize++;
            ElementId elementId = new ElementId(new String(cArr, i10, i11), location, true, prefixedName, prefixedName2);
            elementId.setNextColliding(this.mTable[i13]);
            this.mTable[i13] = elementId;
            return elementId;
        }
        if (!elementIdNextColliding.isDefined()) {
            elementIdNextColliding.markDefined(location);
            if (elementIdNextColliding == this.mHead) {
                do {
                    elementIdNextUndefined = this.mHead.nextUndefined();
                    this.mHead = elementIdNextUndefined;
                    if (elementIdNextUndefined == null) {
                        break;
                    }
                } while (elementIdNextUndefined.isDefined());
                if (this.mHead == null) {
                    this.mTail = null;
                }
            }
        }
        return elementIdNextColliding;
    }

    public ElementId addReferenced(String str, Location location, PrefixedName prefixedName, PrefixedName prefixedName2) {
        int iCalcHash = calcHash(str);
        int i10 = this.mIndexMask & iCalcHash;
        for (ElementId elementIdNextColliding = this.mTable[i10]; elementIdNextColliding != null; elementIdNextColliding = elementIdNextColliding.nextColliding()) {
            if (elementIdNextColliding.idMatches(str)) {
                return elementIdNextColliding;
            }
        }
        if (this.mSize >= this.mSizeThreshold) {
            rehash();
            i10 = this.mIndexMask & iCalcHash;
        }
        this.mSize++;
        ElementId elementId = new ElementId(str, location, false, prefixedName, prefixedName2);
        elementId.setNextColliding(this.mTable[i10]);
        this.mTable[i10] = elementId;
        if (this.mHead == null) {
            this.mTail = elementId;
            this.mHead = elementId;
            return elementId;
        }
        this.mTail.linkUndefined(elementId);
        this.mTail = elementId;
        return elementId;
    }

    public ElementId addReferenced(char[] cArr, int i10, int i11, int i12, Location location, PrefixedName prefixedName, PrefixedName prefixedName2) {
        int i13 = this.mIndexMask & i12;
        for (ElementId elementIdNextColliding = this.mTable[i13]; elementIdNextColliding != null; elementIdNextColliding = elementIdNextColliding.nextColliding()) {
            if (elementIdNextColliding.idMatches(cArr, i10, i11)) {
                return elementIdNextColliding;
            }
        }
        if (this.mSize >= this.mSizeThreshold) {
            rehash();
            i13 = this.mIndexMask & i12;
        }
        this.mSize++;
        ElementId elementId = new ElementId(new String(cArr, i10, i11), location, false, prefixedName, prefixedName2);
        elementId.setNextColliding(this.mTable[i13]);
        this.mTable[i13] = elementId;
        if (this.mHead == null) {
            this.mTail = elementId;
            this.mHead = elementId;
            return elementId;
        }
        this.mTail.linkUndefined(elementId);
        this.mTail = elementId;
        return elementId;
    }

    public ElementId getFirstUndefined() {
        return this.mHead;
    }
}
