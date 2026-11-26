package com.ctc.wstx.sr;

import javax.xml.namespace.QName;

/* JADX INFO: loaded from: classes.dex */
public final class ElemAttrs {
    private static final int OFFSET_NS_URI = 1;
    private final int mAttrHashSize;
    private final int[] mAttrMap;
    private final int mAttrSpillEnd;
    private final int mDefaultOffset;
    private final String[] mRawAttrs;

    public ElemAttrs(String[] strArr, int i10) {
        this.mRawAttrs = strArr;
        this.mAttrMap = null;
        this.mAttrHashSize = 0;
        this.mAttrSpillEnd = 0;
        this.mDefaultOffset = i10 << 2;
    }

    public ElemAttrs(String[] strArr, int i10, int[] iArr, int i11, int i12) {
        this.mRawAttrs = strArr;
        this.mDefaultOffset = i10 << 2;
        this.mAttrMap = iArr;
        this.mAttrHashSize = i11;
        this.mAttrSpillEnd = i12;
    }

    private final int findMapIndex(String str, String str2) {
        String str3;
        int i10;
        String str4;
        int iHashCode = str2.hashCode();
        if (str == null) {
            str = "";
        } else if (str.length() > 0) {
            iHashCode ^= str.hashCode();
        }
        int i11 = this.mAttrMap[(this.mAttrHashSize - 1) & iHashCode];
        if (i11 == 0) {
            return -1;
        }
        int i12 = (i11 - 1) << 2;
        String[] strArr = this.mRawAttrs;
        String str5 = strArr[i12];
        if ((str5 == str2 || str5.equals(str2)) && ((str3 = strArr[i12 + 1]) == str || (str3 != null ? str3.equals(str) : str.length() == 0))) {
            return i12;
        }
        int i13 = this.mAttrSpillEnd;
        for (int i14 = this.mAttrHashSize; i14 < i13; i14 += 2) {
            int[] iArr = this.mAttrMap;
            if (iArr[i14] == iHashCode && ((str4 = strArr[(i10 = iArr[i14 + 1] << 2)]) == str2 || str4.equals(str2))) {
                String str6 = strArr[i10 + 1];
                if (str6 != str) {
                    if (str6 == null) {
                        if (str.length() == 0) {
                        }
                    } else if (str6.equals(str)) {
                    }
                }
                return i10;
            }
        }
        return -1;
    }

    public int findIndex(QName qName) {
        if (this.mAttrMap != null) {
            return findMapIndex(qName.getNamespaceURI(), qName.getLocalPart());
        }
        String localPart = qName.getLocalPart();
        String namespaceURI = qName.getNamespaceURI();
        boolean z10 = namespaceURI == null || namespaceURI.length() == 0;
        String[] strArr = this.mRawAttrs;
        int length = strArr.length;
        for (int i10 = 0; i10 < length; i10 += 4) {
            if (localPart.equals(strArr[i10])) {
                String str = strArr[i10 + 1];
                if (z10) {
                    if (str == null || str.length() == 0) {
                        return i10;
                    }
                } else if (str != null && (str == namespaceURI || str.equals(namespaceURI))) {
                    return i10;
                }
            }
        }
        return -1;
    }

    public int getFirstDefaultOffset() {
        return this.mDefaultOffset;
    }

    public String[] getRawAttrs() {
        return this.mRawAttrs;
    }

    public boolean isDefault(int i10) {
        return i10 >= this.mDefaultOffset;
    }
}
