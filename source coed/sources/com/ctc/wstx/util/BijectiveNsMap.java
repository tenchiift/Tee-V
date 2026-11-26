package com.ctc.wstx.util;

import a0.a;
import java.util.ArrayList;
import java.util.List;
import javax.xml.namespace.NamespaceContext;
import org.codehaus.stax2.validation.XMLValidationSchema;

/* JADX INFO: loaded from: classes.dex */
public final class BijectiveNsMap {
    static final int DEFAULT_ARRAY_SIZE = 32;
    private static final int MAX_LOOP_FOR_NEW_PREFIX = 999999;
    String[] mNsStrings;
    int mScopeEnd;
    final int mScopeStart;

    private BijectiveNsMap(int i10, String[] strArr) {
        this.mScopeEnd = i10;
        this.mScopeStart = i10;
        this.mNsStrings = strArr;
    }

    public static BijectiveNsMap createEmpty() {
        String[] strArr = new String[32];
        strArr[0] = "xml";
        strArr[1] = XMLValidationSchema.SCHEMA_ID_DTD;
        strArr[2] = "xmlns";
        strArr[3] = "http://www.w3.org/2000/xmlns/";
        return new BijectiveNsMap(4, strArr);
    }

    public String addGeneratedMapping(String str, NamespaceContext namespaceContext, String str2, int[] iArr) {
        String strIntern;
        String namespaceURI;
        String[] strArrGrowArrayBy = this.mNsStrings;
        int i10 = iArr[0];
        int i11 = 0;
        while (true) {
            strIntern = (str + i10).intern();
            i10++;
            int iHashCode = strIntern.hashCode();
            int i12 = this.mScopeEnd + (-2);
            while (true) {
                if (i12 < 0) {
                    if (namespaceContext == null || (namespaceURI = namespaceContext.getNamespaceURI(strIntern)) == null || namespaceURI.isEmpty()) {
                        break;
                    }
                    i11++;
                    if (i11 <= MAX_LOOP_FOR_NEW_PREFIX) {
                        break;
                    }
                    throw new IllegalStateException(a.b("Internal error: failed to find a mapping prefix for URI '", str2, " in 999999 attempts"));
                }
                String str3 = strArrGrowArrayBy[i12];
                if (str3 == strIntern || (str3.hashCode() == iHashCode && str3.equals(strIntern))) {
                    break;
                }
                i12 -= 2;
            }
        }
        iArr[0] = i10;
        if (this.mScopeEnd >= strArrGrowArrayBy.length) {
            strArrGrowArrayBy = DataUtil.growArrayBy(strArrGrowArrayBy, strArrGrowArrayBy.length);
            this.mNsStrings = strArrGrowArrayBy;
        }
        int i13 = this.mScopeEnd;
        int i14 = i13 + 1;
        this.mScopeEnd = i14;
        strArrGrowArrayBy[i13] = strIntern;
        this.mScopeEnd = i13 + 2;
        strArrGrowArrayBy[i14] = str2;
        return strIntern;
    }

    public String addMapping(String str, String str2) {
        String[] strArrGrowArrayBy = this.mNsStrings;
        int iHashCode = str.hashCode();
        int i10 = this.mScopeEnd;
        for (int i11 = this.mScopeStart; i11 < i10; i11 += 2) {
            String str3 = strArrGrowArrayBy[i11];
            if (str3 == str || (str3.hashCode() == iHashCode && str3.equals(str))) {
                int i12 = i11 + 1;
                String str4 = strArrGrowArrayBy[i12];
                strArrGrowArrayBy[i12] = str2;
                return str4;
            }
        }
        if (this.mScopeEnd >= strArrGrowArrayBy.length) {
            strArrGrowArrayBy = DataUtil.growArrayBy(strArrGrowArrayBy, strArrGrowArrayBy.length);
            this.mNsStrings = strArrGrowArrayBy;
        }
        int i13 = this.mScopeEnd;
        int i14 = i13 + 1;
        this.mScopeEnd = i14;
        strArrGrowArrayBy[i13] = str;
        this.mScopeEnd = i13 + 2;
        strArrGrowArrayBy[i14] = str2;
        return null;
    }

    public BijectiveNsMap createChild() {
        return new BijectiveNsMap(this.mScopeEnd, this.mNsStrings);
    }

    public String findPrefixByUri(String str) {
        String[] strArr = this.mNsStrings;
        int iHashCode = str.hashCode();
        for (int i10 = this.mScopeEnd - 1; i10 > 0; i10 -= 2) {
            String str2 = strArr[i10];
            if (str2 == str || (str2.hashCode() == iHashCode && str2.equals(str))) {
                String str3 = strArr[i10 - 1];
                if (i10 < this.mScopeStart) {
                    int iHashCode2 = str3.hashCode();
                    int i11 = this.mScopeEnd;
                    for (int i12 = i10 + 1; i12 < i11; i12 += 2) {
                        String str4 = strArr[i12];
                        if (str4 != str3 && (str4.hashCode() != iHashCode2 || !str4.equals(str3))) {
                        }
                    }
                }
                return str3;
            }
        }
        return null;
    }

    public String findUriByPrefix(String str) {
        String[] strArr = this.mNsStrings;
        int iHashCode = str.hashCode();
        for (int i10 = this.mScopeEnd - 2; i10 >= 0; i10 -= 2) {
            String str2 = strArr[i10];
            if (str2 == str || (str2.hashCode() == iHashCode && str2.equals(str))) {
                return strArr[i10 + 1];
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0044  */
    public List<String> getPrefixesBoundToUri(String str, List<String> list) {
        String[] strArr = this.mNsStrings;
        int iHashCode = str.hashCode();
        for (int i10 = this.mScopeEnd - 1; i10 > 0; i10 -= 2) {
            String str2 = strArr[i10];
            if (str2 == str || (str2.hashCode() == iHashCode && str2.equals(str))) {
                String str3 = strArr[i10 - 1];
                if (i10 < this.mScopeStart) {
                    int iHashCode2 = str3.hashCode();
                    int i11 = i10 + 1;
                    int i12 = this.mScopeEnd;
                    while (true) {
                        if (i11 >= i12) {
                            if (list == null) {
                                list = new ArrayList<>();
                            }
                            list.add(str3);
                        } else {
                            String str4 = strArr[i11];
                            if (str4 != str3 && (str4.hashCode() != iHashCode2 || !str4.equals(str3))) {
                                i11 += 2;
                            }
                        }
                    }
                } else {
                    if (list == null) {
                        list = new ArrayList<>();
                    }
                    list.add(str3);
                }
            }
        }
        return list;
    }

    public int localSize() {
        return (this.mScopeEnd - this.mScopeStart) >> 1;
    }

    public int size() {
        return this.mScopeEnd >> 1;
    }

    public String toString() {
        return "[" + BijectiveNsMap.class.toString() + "; " + size() + " entries; of which " + localSize() + " local]";
    }
}
