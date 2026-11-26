package com.ctc.wstx.util;

import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public final class WordResolver {
    static final char CHAR_NULL = 0;
    public static final int MAX_WORDS = 8192;
    static final int MIN_BINARY_SEARCH = 7;
    static final int NEGATIVE_OFFSET = 57344;
    final char[] mData;
    final String[] mWords;

    public static final class Builder {
        char[] mData;
        int mSize;
        final String[] mWords;

        public Builder(TreeSet<String> treeSet) {
            int size = treeSet.size();
            String[] strArr = new String[size];
            this.mWords = strArr;
            treeSet.toArray(strArr);
            if (size >= 2) {
                int i10 = size * 6;
                this.mData = new char[i10 < 256 ? 256 : i10];
            } else {
                if (size == 0) {
                    throw new IllegalArgumentException();
                }
                this.mData = null;
            }
        }

        private void constructBranch(int i10, int i11, int i12) {
            int i13;
            int i14;
            boolean z10;
            int i15;
            if (this.mSize >= this.mData.length) {
                expand(1);
            }
            char[] cArr = this.mData;
            int i16 = this.mSize;
            this.mSize = i16 + 1;
            cArr[i16] = 0;
            int i17 = i16 + 2;
            String[] strArr = this.mWords;
            if (strArr[i11].length() == i10) {
                if (this.mSize + 2 > this.mData.length) {
                    expand(2);
                }
                char[] cArr2 = this.mData;
                int i18 = this.mSize;
                int i19 = i18 + 1;
                this.mSize = i19;
                cArr2[i18] = 0;
                this.mSize = i18 + 2;
                cArr2[i19] = (char) (i11 + WordResolver.NEGATIVE_OFFSET);
                i13 = i11 + 1;
                i14 = 1;
                z10 = true;
            } else {
                i13 = i11;
                i14 = 0;
                z10 = false;
            }
            while (i13 < i12) {
                char cCharAt = strArr[i13].charAt(i10);
                int i20 = i13 + 1;
                while (i20 < i12 && strArr[i20].charAt(i10) == cCharAt) {
                    i20++;
                }
                if (this.mSize + 2 > this.mData.length) {
                    expand(2);
                }
                char[] cArr3 = this.mData;
                int i21 = this.mSize;
                int i22 = i21 + 1;
                this.mSize = i22;
                cArr3[i21] = cCharAt;
                this.mSize = i21 + 2;
                cArr3[i22] = (char) (i20 - i13);
                i14++;
                i13 = i20;
            }
            this.mData[i16] = (char) i14;
            if (z10) {
                i17 = i16 + 4;
                i15 = i11 + 1;
            } else {
                i15 = i11;
            }
            int i23 = this.mSize;
            int i24 = i10 + 1;
            while (i17 < i23) {
                char[] cArr4 = this.mData;
                char c10 = cArr4[i17];
                if (c10 == 1) {
                    cArr4[i17] = (char) (i15 + WordResolver.NEGATIVE_OFFSET);
                } else {
                    cArr4[i17] = (char) this.mSize;
                    constructBranch(i24, i15, i15 + c10);
                }
                i15 += c10;
                i17 += 2;
            }
        }

        private char[] expand(int i10) {
            char[] cArr = this.mData;
            int length = cArr.length;
            int i11 = (length < 4096 ? length : length >> 1) + length;
            int i12 = this.mSize;
            if (i11 < i12 + i10) {
                i11 = i12 + i10 + 64;
            }
            char[] cArr2 = new char[i11];
            this.mData = cArr2;
            System.arraycopy(cArr, 0, cArr2, 0, length);
            return this.mData;
        }

        public WordResolver construct() {
            char[] cArr = null;
            if (this.mData != null) {
                constructBranch(0, 0, this.mWords.length);
                int i10 = this.mSize;
                if (i10 > WordResolver.NEGATIVE_OFFSET) {
                    return null;
                }
                cArr = new char[i10];
                System.arraycopy(this.mData, 0, cArr, 0, i10);
            }
            return new WordResolver(this.mWords, cArr);
        }
    }

    public WordResolver(String[] strArr, char[] cArr) {
        this.mWords = strArr;
        this.mData = cArr;
    }

    public static WordResolver constructInstance(TreeSet<String> treeSet) {
        if (treeSet.size() > 8192) {
            return null;
        }
        return new Builder(treeSet).construct();
    }

    private String findFromOne(char[] cArr, int i10, int i11) {
        String str = this.mWords[0];
        int i12 = i11 - i10;
        if (str.length() != i12) {
            return null;
        }
        for (int i13 = 0; i13 < i12; i13++) {
            if (str.charAt(i13) != cArr[i10 + i13]) {
                return null;
            }
        }
        return str;
    }

    public String find(String str) {
        char c10;
        char[] cArr = this.mData;
        if (cArr == null) {
            String str2 = this.mWords[0];
            if (str2.equals(str)) {
                return str2;
            }
            return null;
        }
        int length = str.length();
        int i10 = 0;
        char c11 = 0;
        while (i10 != length) {
            int i11 = c11 + 1;
            char c12 = cArr[c11];
            int i12 = i10 + 1;
            char cCharAt = str.charAt(i10);
            if (c12 >= 7) {
                int i13 = c12 - 1;
                int i14 = 0;
                while (i14 <= i13) {
                    int i15 = (i14 + i13) >> 1;
                    int i16 = (i15 << 1) + i11;
                    int i17 = cArr[i16] - cCharAt;
                    if (i17 > 0) {
                        i13 = i15 - 1;
                    } else if (i17 < 0) {
                        i14 = i15 + 1;
                    } else {
                        c10 = cArr[i16 + 1];
                    }
                }
                return null;
            }
            if (cArr[i11] == cCharAt) {
                c10 = cArr[c11 + 2];
            } else {
                if (cArr[c11 + 3] != cCharAt) {
                    int i18 = i11 + (c12 << 1);
                    for (int i19 = c11 + 5; i19 < i18; i19 += 2) {
                        if (cArr[i19] == cCharAt) {
                            c10 = cArr[i19 + 1];
                        }
                    }
                    return null;
                }
                c10 = cArr[c11 + 4];
            }
            c11 = c10;
            if (c11 >= NEGATIVE_OFFSET) {
                String str3 = this.mWords[c11 - NEGATIVE_OFFSET];
                if (str3.length() != str.length()) {
                    return null;
                }
                while (i12 < length) {
                    if (str3.charAt(i12) != str.charAt(i12)) {
                        return null;
                    }
                    i12++;
                }
                return str3;
            }
            i10 = i12;
        }
        if (cArr[c11 + 1] == 0) {
            return this.mWords[cArr[c11 + 2] - NEGATIVE_OFFSET];
        }
        return null;
    }

    public String find(char[] cArr, int i10, int i11) {
        char c10;
        char[] cArr2 = this.mData;
        if (cArr2 == null) {
            return findFromOne(cArr, i10, i11);
        }
        int i12 = i10;
        char c11 = 0;
        while (i12 != i11) {
            int i13 = c11 + 1;
            char c12 = cArr2[c11];
            int i14 = i12 + 1;
            char c13 = cArr[i12];
            if (c12 >= 7) {
                int i15 = c12 - 1;
                int i16 = 0;
                while (i16 <= i15) {
                    int i17 = (i16 + i15) >> 1;
                    int i18 = (i17 << 1) + i13;
                    int i19 = cArr2[i18] - c13;
                    if (i19 > 0) {
                        i15 = i17 - 1;
                    } else if (i19 < 0) {
                        i16 = i17 + 1;
                    } else {
                        c10 = cArr2[i18 + 1];
                    }
                }
                return null;
            }
            if (cArr2[i13] == c13) {
                c10 = cArr2[c11 + 2];
            } else {
                if (cArr2[c11 + 3] != c13) {
                    int i20 = i13 + (c12 << 1);
                    for (int i21 = c11 + 5; i21 < i20; i21 += 2) {
                        if (cArr2[i21] == c13) {
                            c10 = cArr2[i21 + 1];
                        }
                    }
                    return null;
                }
                c10 = cArr2[c11 + 4];
            }
            c11 = c10;
            if (c11 >= NEGATIVE_OFFSET) {
                String str = this.mWords[c11 - NEGATIVE_OFFSET];
                if (str.length() != i11 - i10) {
                    return null;
                }
                int i22 = i14 - i10;
                while (i14 < i11) {
                    if (str.charAt(i22) != cArr[i14]) {
                        return null;
                    }
                    i22++;
                    i14++;
                }
                return str;
            }
            i12 = i14;
        }
        if (cArr2[c11 + 1] == 0) {
            return this.mWords[cArr2[c11 + 2] - NEGATIVE_OFFSET];
        }
        return null;
    }

    public int size() {
        return this.mWords.length;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder((this.mWords.length << 3) + 16);
        int length = this.mWords.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (i10 > 0) {
                sb2.append(", ");
            }
            sb2.append(this.mWords[i10]);
        }
        return sb2.toString();
    }
}
