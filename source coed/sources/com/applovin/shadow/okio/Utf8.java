package com.applovin.shadow.okio;

import androidx.appcompat.widget.p;
import cc.r;
import com.ctc.wstx.api.InvalidCharHandler;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
public final class Utf8 {
    public static final int HIGH_SURROGATE_HEADER = 55232;
    public static final int LOG_SURROGATE_HEADER = 56320;
    public static final int MASK_2BYTES = 3968;
    public static final int MASK_3BYTES = -123008;
    public static final int MASK_4BYTES = 3678080;
    public static final byte REPLACEMENT_BYTE = 63;
    public static final char REPLACEMENT_CHARACTER = 65533;
    public static final int REPLACEMENT_CODE_POINT = 65533;

    public static final boolean isIsoControl(int i10) {
        if (i10 < 0 || i10 >= 32) {
            return 127 <= i10 && i10 < 160;
        }
        return true;
    }

    public static final boolean isUtf8Continuation(byte b10) {
        return (b10 & 192) == 128;
    }

    public static final int process2Utf8Bytes(byte[] bArr, int i10, int i11, l<? super Integer, r> lVar) {
        Integer numValueOf = Integer.valueOf(REPLACEMENT_CODE_POINT);
        int i12 = i10 + 1;
        if (i11 <= i12) {
            lVar.invoke(numValueOf);
            return 1;
        }
        byte b10 = bArr[i10];
        byte b11 = bArr[i12];
        if ((b11 & 192) != 128) {
            lVar.invoke(numValueOf);
            return 1;
        }
        int i13 = (b11 ^ 3968) ^ (b10 << 6);
        if (i13 < 128) {
            lVar.invoke(numValueOf);
            return 2;
        }
        lVar.invoke(Integer.valueOf(i13));
        return 2;
    }

    public static final int process3Utf8Bytes(byte[] bArr, int i10, int i11, l<? super Integer, r> lVar) {
        Integer numValueOf = Integer.valueOf(REPLACEMENT_CODE_POINT);
        int i12 = i10 + 2;
        if (i11 <= i12) {
            lVar.invoke(numValueOf);
            int i13 = i10 + 1;
            return (i11 <= i13 || (bArr[i13] & 192) != 128) ? 1 : 2;
        }
        byte b10 = bArr[i10];
        byte b11 = bArr[i10 + 1];
        if ((b11 & 192) != 128) {
            lVar.invoke(numValueOf);
            return 1;
        }
        byte b12 = bArr[i12];
        if ((b12 & 192) != 128) {
            lVar.invoke(numValueOf);
            return 2;
        }
        int i14 = ((b12 ^ (-123008)) ^ (b11 << 6)) ^ (b10 << 12);
        if (i14 < 2048) {
            lVar.invoke(numValueOf);
            return 3;
        }
        if (55296 > i14 || i14 >= 57344) {
            lVar.invoke(Integer.valueOf(i14));
            return 3;
        }
        lVar.invoke(numValueOf);
        return 3;
    }

    public static final int process4Utf8Bytes(byte[] bArr, int i10, int i11, l<? super Integer, r> lVar) {
        Integer numValueOf = Integer.valueOf(REPLACEMENT_CODE_POINT);
        int i12 = i10 + 3;
        if (i11 <= i12) {
            lVar.invoke(numValueOf);
            int i13 = i10 + 1;
            if (i11 <= i13 || (bArr[i13] & 192) != 128) {
                return 1;
            }
            int i14 = i10 + 2;
            return (i11 <= i14 || (bArr[i14] & 192) != 128) ? 2 : 3;
        }
        byte b10 = bArr[i10];
        byte b11 = bArr[i10 + 1];
        if ((b11 & 192) != 128) {
            lVar.invoke(numValueOf);
            return 1;
        }
        byte b12 = bArr[i10 + 2];
        if ((b12 & 192) != 128) {
            lVar.invoke(numValueOf);
            return 2;
        }
        byte b13 = bArr[i12];
        if ((b13 & 192) != 128) {
            lVar.invoke(numValueOf);
            return 3;
        }
        int i15 = (((b13 ^ 3678080) ^ (b12 << 6)) ^ (b11 << 12)) ^ (b10 << 18);
        if (i15 > 1114111) {
            lVar.invoke(numValueOf);
            return 4;
        }
        if (55296 <= i15 && i15 < 57344) {
            lVar.invoke(numValueOf);
            return 4;
        }
        if (i15 < 65536) {
            lVar.invoke(numValueOf);
            return 4;
        }
        lVar.invoke(Integer.valueOf(i15));
        return 4;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x003f  */
    public static final void processUtf16Chars(byte[] bArr, int i10, int i11, l<? super Character, r> lVar) {
        Character chValueOf = Character.valueOf(REPLACEMENT_CHARACTER);
        while (i10 < i11) {
            byte b10 = bArr[i10];
            if (b10 >= 0) {
                lVar.invoke(Character.valueOf((char) b10));
                i10++;
                while (i10 < i11) {
                    byte b11 = bArr[i10];
                    if (b11 < 0) {
                        break;
                    }
                    i10++;
                    lVar.invoke(Character.valueOf((char) b11));
                }
            } else {
                int i12 = 2;
                if ((b10 >> 5) == -2) {
                    int i13 = i10 + 1;
                    if (i11 > i13) {
                        byte b12 = bArr[i13];
                        if ((b12 & 192) == 128) {
                            int i14 = (b10 << 6) ^ (b12 ^ 3968);
                            lVar.invoke(Character.valueOf(i14 < 128 ? (char) REPLACEMENT_CODE_POINT : (char) i14));
                            r rVar = r.f5602a;
                        }
                        i10 += i12;
                    }
                    lVar.invoke(Character.valueOf((char) REPLACEMENT_CODE_POINT));
                    r rVar2 = r.f5602a;
                    i12 = 1;
                    i10 += i12;
                } else if ((b10 >> 4) == -2) {
                    int i15 = i10 + 2;
                    if (i11 <= i15) {
                        lVar.invoke(Character.valueOf((char) REPLACEMENT_CODE_POINT));
                        r rVar3 = r.f5602a;
                        int i16 = i10 + 1;
                        if (i11 <= i16 || (bArr[i16] & 192) != 128) {
                            i12 = 1;
                        }
                    } else {
                        byte b13 = bArr[i10 + 1];
                        if ((b13 & 192) == 128) {
                            byte b14 = bArr[i15];
                            if ((b14 & 192) == 128) {
                                int i17 = (b10 << 12) ^ ((b14 ^ (-123008)) ^ (b13 << 6));
                                lVar.invoke(Character.valueOf((i17 >= 2048 && (55296 > i17 || i17 >= 57344)) ? (char) i17 : (char) REPLACEMENT_CODE_POINT));
                                r rVar4 = r.f5602a;
                                i12 = 3;
                            } else {
                                lVar.invoke(Character.valueOf((char) REPLACEMENT_CODE_POINT));
                                r rVar5 = r.f5602a;
                            }
                        } else {
                            lVar.invoke(Character.valueOf((char) REPLACEMENT_CODE_POINT));
                            r rVar6 = r.f5602a;
                            i12 = 1;
                        }
                    }
                    i10 += i12;
                } else if ((b10 >> 3) == -2) {
                    int i18 = i10 + 3;
                    if (i11 <= i18) {
                        lVar.invoke(chValueOf);
                        r rVar7 = r.f5602a;
                        int i19 = i10 + 1;
                        if (i11 <= i19 || (bArr[i19] & 192) != 128) {
                            i12 = 1;
                        } else {
                            int i20 = i10 + 2;
                            if (i11 > i20 && (bArr[i20] & 192) == 128) {
                                i12 = 3;
                            }
                        }
                    } else {
                        byte b15 = bArr[i10 + 1];
                        if ((b15 & 192) == 128) {
                            byte b16 = bArr[i10 + 2];
                            if ((b16 & 192) == 128) {
                                byte b17 = bArr[i18];
                                if ((b17 & 192) == 128) {
                                    int i21 = (b10 << 18) ^ (((b17 ^ 3678080) ^ (b16 << 6)) ^ (b15 << 12));
                                    if (i21 <= 1114111 && ((55296 > i21 || i21 >= 57344) && i21 >= 65536 && i21 != 65533)) {
                                        lVar.invoke(Character.valueOf((char) ((i21 >>> 10) + HIGH_SURROGATE_HEADER)));
                                        lVar.invoke(Character.valueOf((char) ((i21 & 1023) + 56320)));
                                    } else {
                                        lVar.invoke(chValueOf);
                                    }
                                    r rVar8 = r.f5602a;
                                    i12 = 4;
                                } else {
                                    lVar.invoke(chValueOf);
                                    r rVar9 = r.f5602a;
                                    i12 = 3;
                                }
                            } else {
                                lVar.invoke(chValueOf);
                                r rVar10 = r.f5602a;
                            }
                        } else {
                            lVar.invoke(chValueOf);
                            r rVar11 = r.f5602a;
                            i12 = 1;
                        }
                    }
                    i10 += i12;
                } else {
                    lVar.invoke(chValueOf);
                    i10++;
                }
            }
        }
    }

    public static final void processUtf8Bytes(String str, int i10, int i11, l<? super Byte, r> lVar) {
        int i12;
        char cCharAt;
        while (i10 < i11) {
            char cCharAt2 = str.charAt(i10);
            if (kotlin.jvm.internal.l.b(cCharAt2, 128) < 0) {
                lVar.invoke(Byte.valueOf((byte) cCharAt2));
                i10++;
                while (i10 < i11 && kotlin.jvm.internal.l.b(str.charAt(i10), 128) < 0) {
                    lVar.invoke(Byte.valueOf((byte) str.charAt(i10)));
                    i10++;
                }
            } else {
                if (kotlin.jvm.internal.l.b(cCharAt2, 2048) < 0) {
                    lVar.invoke(Byte.valueOf((byte) ((cCharAt2 >> 6) | 192)));
                    lVar.invoke(Byte.valueOf((byte) ((cCharAt2 & '?') | 128)));
                } else if (55296 > cCharAt2 || cCharAt2 >= 57344) {
                    lVar.invoke(Byte.valueOf((byte) ((cCharAt2 >> '\f') | 224)));
                    lVar.invoke(Byte.valueOf((byte) (((cCharAt2 >> 6) & 63) | 128)));
                    lVar.invoke(Byte.valueOf((byte) ((cCharAt2 & '?') | 128)));
                } else if (kotlin.jvm.internal.l.b(cCharAt2, InvalidCharHandler.FailingHandler.SURR1_LAST) > 0 || i11 <= (i12 = i10 + 1) || 56320 > (cCharAt = str.charAt(i12)) || cCharAt >= 57344) {
                    lVar.invoke(Byte.valueOf(REPLACEMENT_BYTE));
                } else {
                    int iCharAt = (str.charAt(i12) + (cCharAt2 << '\n')) - 56613888;
                    lVar.invoke(Byte.valueOf((byte) ((iCharAt >> 18) | ct.f14579i)));
                    lVar.invoke(Byte.valueOf((byte) (((iCharAt >> 12) & 63) | 128)));
                    lVar.invoke(Byte.valueOf((byte) (((iCharAt >> 6) & 63) | 128)));
                    lVar.invoke(Byte.valueOf((byte) ((iCharAt & 63) | 128)));
                    i10 += 2;
                }
                i10++;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0038  */
    public static final void processUtf8CodePoints(byte[] bArr, int i10, int i11, l<? super Integer, r> lVar) {
        Integer numValueOf = Integer.valueOf(REPLACEMENT_CODE_POINT);
        while (i10 < i11) {
            byte b10 = bArr[i10];
            if (b10 >= 0) {
                lVar.invoke(Integer.valueOf(b10));
                i10++;
                while (i10 < i11) {
                    byte b11 = bArr[i10];
                    if (b11 < 0) {
                        break;
                    }
                    i10++;
                    lVar.invoke(Integer.valueOf(b11));
                }
            } else {
                int i12 = 2;
                if ((b10 >> 5) == -2) {
                    int i13 = i10 + 1;
                    if (i11 > i13) {
                        byte b12 = bArr[i13];
                        if ((b12 & 192) == 128) {
                            int i14 = (b10 << 6) ^ (b12 ^ 3968);
                            if (i14 < 128) {
                                lVar.invoke(numValueOf);
                            } else {
                                lVar.invoke(Integer.valueOf(i14));
                            }
                            r rVar = r.f5602a;
                        }
                        i10 += i12;
                    }
                    lVar.invoke(numValueOf);
                    r rVar2 = r.f5602a;
                    i12 = 1;
                    i10 += i12;
                } else if ((b10 >> 4) == -2) {
                    int i15 = i10 + 2;
                    if (i11 <= i15) {
                        lVar.invoke(numValueOf);
                        r rVar3 = r.f5602a;
                        int i16 = i10 + 1;
                        if (i11 <= i16 || (bArr[i16] & 192) != 128) {
                            i12 = 1;
                        }
                    } else {
                        byte b13 = bArr[i10 + 1];
                        if ((b13 & 192) == 128) {
                            byte b14 = bArr[i15];
                            if ((b14 & 192) == 128) {
                                int i17 = (b10 << 12) ^ ((b14 ^ (-123008)) ^ (b13 << 6));
                                if (i17 >= 2048 && (55296 > i17 || i17 >= 57344)) {
                                    lVar.invoke(Integer.valueOf(i17));
                                } else {
                                    lVar.invoke(numValueOf);
                                }
                                r rVar4 = r.f5602a;
                                i12 = 3;
                            } else {
                                lVar.invoke(numValueOf);
                                r rVar5 = r.f5602a;
                            }
                        } else {
                            lVar.invoke(numValueOf);
                            r rVar6 = r.f5602a;
                            i12 = 1;
                        }
                    }
                    i10 += i12;
                } else if ((b10 >> 3) == -2) {
                    int i18 = i10 + 3;
                    if (i11 <= i18) {
                        lVar.invoke(numValueOf);
                        r rVar7 = r.f5602a;
                        int i19 = i10 + 1;
                        if (i11 <= i19 || (bArr[i19] & 192) != 128) {
                            i12 = 1;
                        } else {
                            int i20 = i10 + 2;
                            if (i11 > i20 && (bArr[i20] & 192) == 128) {
                                i12 = 3;
                            }
                        }
                    } else {
                        byte b15 = bArr[i10 + 1];
                        if ((b15 & 192) == 128) {
                            byte b16 = bArr[i10 + 2];
                            if ((b16 & 192) == 128) {
                                byte b17 = bArr[i18];
                                if ((b17 & 192) == 128) {
                                    int i21 = (b10 << 18) ^ (((b17 ^ 3678080) ^ (b16 << 6)) ^ (b15 << 12));
                                    if (i21 <= 1114111 && ((55296 > i21 || i21 >= 57344) && i21 >= 65536)) {
                                        lVar.invoke(Integer.valueOf(i21));
                                    } else {
                                        lVar.invoke(numValueOf);
                                    }
                                    r rVar8 = r.f5602a;
                                    i12 = 4;
                                } else {
                                    lVar.invoke(numValueOf);
                                    r rVar9 = r.f5602a;
                                    i12 = 3;
                                }
                            } else {
                                lVar.invoke(numValueOf);
                                r rVar10 = r.f5602a;
                            }
                        } else {
                            lVar.invoke(numValueOf);
                            r rVar11 = r.f5602a;
                            i12 = 1;
                        }
                    }
                    i10 += i12;
                } else {
                    lVar.invoke(numValueOf);
                    i10++;
                }
            }
        }
    }

    public static final long size(String str) {
        return size$default(str, 0, 0, 3, null);
    }

    public static final long size(String str, int i10) {
        return size$default(str, i10, 0, 2, null);
    }

    public static final long size(String str, int i10, int i11) {
        int i12;
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "beginIndex < 0: ").toString());
        }
        if (i11 < i10) {
            throw new IllegalArgumentException(p.a(i11, "endIndex < beginIndex: ", i10, " < ").toString());
        }
        if (i11 > str.length()) {
            StringBuilder sbB = p.b(i11, "endIndex > string.length: ", " > ");
            sbB.append(str.length());
            throw new IllegalArgumentException(sbB.toString().toString());
        }
        long j = 0;
        while (i10 < i11) {
            char cCharAt = str.charAt(i10);
            if (cCharAt < 128) {
                j++;
            } else {
                if (cCharAt < 2048) {
                    i12 = 2;
                } else if (cCharAt < 55296 || cCharAt > 57343) {
                    i12 = 3;
                } else {
                    int i13 = i10 + 1;
                    char cCharAt2 = i13 < i11 ? str.charAt(i13) : (char) 0;
                    if (cCharAt > 56319 || cCharAt2 < 56320 || cCharAt2 > 57343) {
                        j++;
                        i10 = i13;
                    } else {
                        j += (long) 4;
                        i10 += 2;
                    }
                }
                j += (long) i12;
            }
            i10++;
        }
        return j;
    }

    public static /* synthetic */ long size$default(String str, int i10, int i11, int i12, Object obj) {
        if ((i12 & 1) != 0) {
            i10 = 0;
        }
        if ((i12 & 2) != 0) {
            i11 = str.length();
        }
        return size(str, i10, i11);
    }
}
