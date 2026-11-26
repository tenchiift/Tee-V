package com.google.android.gms.internal.cast;

import com.ctc.wstx.api.InvalidCharHandler;
import java.io.IOException;
import java.lang.reflect.Field;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.List;
import org.iq80.snappy.SnappyFramed;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class l7 implements t7 {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int[] f11063l = new int[0];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Unsafe f11064m = p8.f();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f11065a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f11066b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i7 f11067c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f11068d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f11069e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f11070f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f11071g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f11072h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w6 f11073i;
    public final f8<?, ?> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final z5<?> f11074k;

    public l7(int[] iArr, Object[] objArr, i7 i7Var, boolean z10, int[] iArr2, int i10, int i11, w6 w6Var, f8 f8Var, z5 z5Var, d7 d7Var) {
        this.f11065a = iArr;
        this.f11066b = objArr;
        this.f11069e = z10;
        boolean z11 = false;
        if (z5Var != null && z5Var.c(i7Var)) {
            z11 = true;
        }
        this.f11068d = z11;
        this.f11070f = iArr2;
        this.f11071g = i10;
        this.f11072h = i11;
        this.f11073i = w6Var;
        this.j = f8Var;
        this.f11074k = z5Var;
        this.f11067c = i7Var;
    }

    public static final void k(int i10, Object obj, y5 y5Var) throws IOException {
        if (obj instanceof String) {
            y5Var.f11239a.q(i10, (String) obj);
        } else {
            y5Var.f11239a.j(i10, (u5) obj);
        }
    }

    public static l7 l(g7 g7Var, w6 w6Var, f8 f8Var, z5 z5Var, d7 d7Var) {
        if (g7Var instanceof s7) {
            return m((s7) g7Var, w6Var, f8Var, z5Var, d7Var);
        }
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:120:0x023d  */
    /* JADX WARN: Code duplicated, block: B:121:0x0240  */
    /* JADX WARN: Code duplicated, block: B:124:0x0259  */
    /* JADX WARN: Code duplicated, block: B:125:0x025c  */
    /* JADX WARN: Code duplicated, block: B:158:0x0307  */
    /* JADX WARN: Code duplicated, block: B:173:0x0355  */
    /* JADX WARN: Code duplicated, block: B:176:0x035e  */
    /* JADX WARN: Code duplicated, block: B:179:0x036f  */
    public static l7 m(s7 s7Var, w6 w6Var, f8 f8Var, z5 z5Var, d7 d7Var) {
        int i10;
        int iCharAt;
        int i11;
        int i12;
        int[] iArr;
        int i13;
        int i14;
        int i15;
        char cCharAt;
        int i16;
        char cCharAt2;
        int i17;
        char cCharAt3;
        int i18;
        char cCharAt4;
        int i19;
        int i20;
        int i21;
        char cCharAt5;
        int i22;
        char cCharAt6;
        int i23;
        int i24;
        int i25;
        int iObjectFieldOffset;
        int i26;
        int i27;
        int iObjectFieldOffset2;
        int i28;
        int i29;
        int i30;
        Field fieldU;
        char cCharAt7;
        int i31;
        int i32;
        int i33;
        Object obj;
        Field fieldU2;
        int i34;
        Object obj2;
        Field fieldU3;
        int i35;
        char cCharAt8;
        int i36;
        char cCharAt9;
        int i37;
        char cCharAt10;
        int i38;
        char cCharAt11;
        boolean z10 = s7Var.zzc() == 2;
        String str = s7Var.f11172b;
        int length = str.length();
        char cCharAt12 = str.charAt(0);
        int i39 = InvalidCharHandler.FailingHandler.SURR1_FIRST;
        if (cCharAt12 >= 55296) {
            int i40 = 1;
            while (true) {
                i10 = i40 + 1;
                if (str.charAt(i40) < 55296) {
                    break;
                }
                i40 = i10;
            }
        } else {
            i10 = 1;
        }
        int i41 = i10 + 1;
        int iCharAt2 = str.charAt(i10);
        if (iCharAt2 >= 55296) {
            int i42 = iCharAt2 & 8191;
            int i43 = 13;
            while (true) {
                i38 = i41 + 1;
                cCharAt11 = str.charAt(i41);
                if (cCharAt11 < 55296) {
                    break;
                }
                i42 |= (cCharAt11 & 8191) << i43;
                i43 += 13;
                i41 = i38;
            }
            iCharAt2 = i42 | (cCharAt11 << i43);
            i41 = i38;
        }
        if (iCharAt2 == 0) {
            iArr = f11063l;
            i14 = 0;
            i12 = 0;
            i13 = 0;
            iCharAt = 0;
            i11 = 0;
        } else {
            int i44 = i41 + 1;
            int iCharAt3 = str.charAt(i41);
            if (iCharAt3 >= 55296) {
                int i45 = iCharAt3 & 8191;
                int i46 = 13;
                while (true) {
                    i22 = i44 + 1;
                    cCharAt6 = str.charAt(i44);
                    if (cCharAt6 < 55296) {
                        break;
                    }
                    i45 |= (cCharAt6 & 8191) << i46;
                    i46 += 13;
                    i44 = i22;
                }
                iCharAt3 = i45 | (cCharAt6 << i46);
                i44 = i22;
            }
            int i47 = i44 + 1;
            int iCharAt4 = str.charAt(i44);
            if (iCharAt4 >= 55296) {
                int i48 = iCharAt4 & 8191;
                int i49 = 13;
                while (true) {
                    i21 = i47 + 1;
                    cCharAt5 = str.charAt(i47);
                    if (cCharAt5 < 55296) {
                        break;
                    }
                    i48 |= (cCharAt5 & 8191) << i49;
                    i49 += 13;
                    i47 = i21;
                }
                iCharAt4 = i48 | (cCharAt5 << i49);
                i47 = i21;
            }
            int i50 = i47 + 1;
            if (str.charAt(i47) >= 55296) {
                while (true) {
                    i20 = i50 + 1;
                    if (str.charAt(i50) < 55296) {
                        break;
                    }
                    i50 = i20;
                }
                i50 = i20;
            }
            int i51 = i50 + 1;
            if (str.charAt(i50) >= 55296) {
                while (true) {
                    i19 = i51 + 1;
                    if (str.charAt(i51) < 55296) {
                        break;
                    }
                    i51 = i19;
                }
                i51 = i19;
            }
            int i52 = i51 + 1;
            int iCharAt5 = str.charAt(i51);
            if (iCharAt5 >= 55296) {
                int i53 = iCharAt5 & 8191;
                int i54 = 13;
                while (true) {
                    i18 = i52 + 1;
                    cCharAt4 = str.charAt(i52);
                    if (cCharAt4 < 55296) {
                        break;
                    }
                    i53 |= (cCharAt4 & 8191) << i54;
                    i54 += 13;
                    i52 = i18;
                }
                iCharAt5 = i53 | (cCharAt4 << i54);
                i52 = i18;
            }
            int i55 = i52 + 1;
            int iCharAt6 = str.charAt(i52);
            if (iCharAt6 >= 55296) {
                int i56 = iCharAt6 & 8191;
                int i57 = 13;
                while (true) {
                    i17 = i55 + 1;
                    cCharAt3 = str.charAt(i55);
                    if (cCharAt3 < 55296) {
                        break;
                    }
                    i56 |= (cCharAt3 & 8191) << i57;
                    i57 += 13;
                    i55 = i17;
                }
                iCharAt6 = i56 | (cCharAt3 << i57);
                i55 = i17;
            }
            int i58 = i55 + 1;
            int iCharAt7 = str.charAt(i55);
            if (iCharAt7 >= 55296) {
                int i59 = iCharAt7 & 8191;
                int i60 = 13;
                while (true) {
                    i16 = i58 + 1;
                    cCharAt2 = str.charAt(i58);
                    if (cCharAt2 < 55296) {
                        break;
                    }
                    i59 |= (cCharAt2 & 8191) << i60;
                    i60 += 13;
                    i58 = i16;
                }
                iCharAt7 = i59 | (cCharAt2 << i60);
                i58 = i16;
            }
            int i61 = i58 + 1;
            iCharAt = str.charAt(i58);
            if (iCharAt >= 55296) {
                int i62 = iCharAt & 8191;
                int i63 = 13;
                while (true) {
                    i15 = i61 + 1;
                    cCharAt = str.charAt(i61);
                    if (cCharAt < 55296) {
                        break;
                    }
                    i62 |= (cCharAt & 8191) << i63;
                    i63 += 13;
                    i61 = i15;
                }
                iCharAt = i62 | (cCharAt << i63);
                i61 = i15;
            }
            int[] iArr2 = new int[iCharAt + iCharAt6 + iCharAt7];
            i11 = iCharAt3 + iCharAt3 + iCharAt4;
            int i64 = iCharAt6;
            i12 = iCharAt5;
            iArr = iArr2;
            i13 = i64;
            i14 = iCharAt3;
            i41 = i61;
        }
        Unsafe unsafe = f11064m;
        Object[] objArr = s7Var.f11173c;
        Class<?> cls = s7Var.f11171a.getClass();
        int[] iArr3 = new int[i12 * 3];
        Object[] objArr2 = new Object[i12 + i12];
        int i65 = i13 + iCharAt;
        int i66 = i65;
        int i67 = iCharAt;
        int i68 = 0;
        int i69 = 0;
        while (i41 < length) {
            int i70 = i41 + 1;
            int iCharAt8 = str.charAt(i41);
            if (iCharAt8 >= i39) {
                int i71 = iCharAt8 & 8191;
                int i72 = i70;
                int i73 = 13;
                while (true) {
                    i37 = i72 + 1;
                    cCharAt10 = str.charAt(i72);
                    i23 = length;
                    if (cCharAt10 < 55296) {
                        break;
                    }
                    i71 |= (cCharAt10 & 8191) << i73;
                    i73 += 13;
                    i72 = i37;
                    length = i23;
                }
                iCharAt8 = i71 | (cCharAt10 << i73);
                i24 = i37;
            } else {
                i23 = length;
                i24 = i70;
            }
            int i74 = i24 + 1;
            int iCharAt9 = str.charAt(i24);
            Object[] objArr3 = objArr;
            char c10 = 55296;
            if (iCharAt9 >= 55296) {
                int i75 = iCharAt9 & 8191;
                int i76 = 13;
                while (true) {
                    i36 = i74 + 1;
                    cCharAt9 = str.charAt(i74);
                    if (cCharAt9 < c10) {
                        break;
                    }
                    i75 |= (cCharAt9 & 8191) << i76;
                    i76 += 13;
                    i74 = i36;
                    c10 = 55296;
                }
                iCharAt9 = i75 | (cCharAt9 << i76);
                i74 = i36;
            }
            int i77 = iCharAt9 & SnappyFramed.STREAM_IDENTIFIER_FLAG;
            int i78 = iCharAt8;
            if ((iCharAt9 & 1024) != 0) {
                iArr[i69] = i68;
                i69++;
            }
            if (i77 >= 51) {
                int i79 = i74 + 1;
                int iCharAt10 = str.charAt(i74);
                char c11 = 55296;
                if (iCharAt10 >= 55296) {
                    int i80 = iCharAt10 & 8191;
                    int i81 = i79;
                    int i82 = 13;
                    while (true) {
                        i35 = i81 + 1;
                        cCharAt8 = str.charAt(i81);
                        if (cCharAt8 < c11) {
                            break;
                        }
                        i80 |= (cCharAt8 & 8191) << i82;
                        i82 += 13;
                        i81 = i35;
                        c11 = 55296;
                    }
                    iCharAt10 = i80 | (cCharAt8 << i82);
                    i31 = i35;
                } else {
                    i31 = i79;
                }
                int i83 = i31;
                int i84 = i77 - 51;
                int i85 = iCharAt10;
                if (i84 == 9 || i84 == 17) {
                    int i86 = i68 / 3;
                    i32 = i11 + 1;
                    objArr2[i86 + i86 + 1] = objArr3[i11];
                } else {
                    if (i84 == 12 && !z10) {
                        int i87 = i68 / 3;
                        i32 = i11 + 1;
                        objArr2[i87 + i87 + 1] = objArr3[i11];
                    }
                    i33 = i85 + i85;
                    obj = objArr3[i33];
                    if (obj instanceof Field) {
                        fieldU2 = (Field) obj;
                    } else {
                        fieldU2 = u(cls, (String) obj);
                        objArr3[i33] = fieldU2;
                    }
                    int iObjectFieldOffset3 = (int) unsafe.objectFieldOffset(fieldU2);
                    i34 = i33 + 1;
                    obj2 = objArr3[i34];
                    if (obj2 instanceof Field) {
                        fieldU3 = (Field) obj2;
                    } else {
                        fieldU3 = u(cls, (String) obj2);
                        objArr3[i34] = fieldU3;
                    }
                    iObjectFieldOffset2 = (int) unsafe.objectFieldOffset(fieldU3);
                    i28 = iObjectFieldOffset3;
                    iArr3 = iArr3;
                    i41 = i83;
                    i25 = i14;
                    i29 = 0;
                }
                i11 = i32;
                i33 = i85 + i85;
                obj = objArr3[i33];
                if (obj instanceof Field) {
                    fieldU2 = (Field) obj;
                } else {
                    fieldU2 = u(cls, (String) obj);
                    objArr3[i33] = fieldU2;
                }
                int iObjectFieldOffset4 = (int) unsafe.objectFieldOffset(fieldU2);
                i34 = i33 + 1;
                obj2 = objArr3[i34];
                if (obj2 instanceof Field) {
                    fieldU3 = (Field) obj2;
                } else {
                    fieldU3 = u(cls, (String) obj2);
                    objArr3[i34] = fieldU3;
                }
                iObjectFieldOffset2 = (int) unsafe.objectFieldOffset(fieldU3);
                i28 = iObjectFieldOffset4;
                iArr3 = iArr3;
                i41 = i83;
                i25 = i14;
                i29 = 0;
            } else {
                int i88 = i11 + 1;
                Field fieldU4 = u(cls, (String) objArr3[i11]);
                i25 = i14;
                if (i77 == 9 || i77 == 17) {
                    int i89 = i68 / 3;
                    objArr2[i89 + i89 + 1] = fieldU4.getType();
                } else {
                    if (i77 == 27 || i77 == 49) {
                        int i90 = i68 / 3;
                        i11 += 2;
                        objArr2[i90 + i90 + 1] = objArr3[i88];
                    } else {
                        if (i77 == 12 || i77 == 30 || i77 == 44) {
                            if (!z10) {
                                int i91 = i68 / 3;
                                i11 += 2;
                                objArr2[i91 + i91 + 1] = objArr3[i88];
                            }
                        } else if (i77 == 50) {
                            int i92 = i67 + 1;
                            iArr[i67] = i68;
                            int i93 = i68 / 3;
                            int i94 = i93 + i93;
                            int i95 = i11 + 2;
                            objArr2[i94] = objArr3[i88];
                            if ((iCharAt9 & 2048) != 0) {
                                objArr2[i94 + 1] = objArr3[i95];
                                i11 += 3;
                                i67 = i92;
                            } else {
                                i11 = i95;
                                i67 = i92;
                            }
                        }
                        iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldU4);
                        if ((iCharAt9 & 4096) == 4096 || i77 > 17) {
                            i26 = i74;
                            i27 = 0;
                            iObjectFieldOffset2 = 1048575;
                        } else {
                            int i96 = i74 + 1;
                            int iCharAt11 = str.charAt(i74);
                            if (iCharAt11 >= 55296) {
                                int i97 = iCharAt11 & 8191;
                                int i98 = 13;
                                while (true) {
                                    i30 = i96 + 1;
                                    cCharAt7 = str.charAt(i96);
                                    if (cCharAt7 < 55296) {
                                        break;
                                    }
                                    i97 |= (cCharAt7 & 8191) << i98;
                                    i98 += 13;
                                    i96 = i30;
                                }
                                iCharAt11 = i97 | (cCharAt7 << i98);
                            } else {
                                i30 = i96;
                            }
                            int i99 = (iCharAt11 / 32) + i25 + i25;
                            Object obj3 = objArr3[i99];
                            if (obj3 instanceof Field) {
                                fieldU = (Field) obj3;
                            } else {
                                fieldU = u(cls, (String) obj3);
                                objArr3[i99] = fieldU;
                            }
                            int iObjectFieldOffset5 = (int) unsafe.objectFieldOffset(fieldU);
                            i27 = iCharAt11 % 32;
                            i26 = i30;
                            iObjectFieldOffset2 = iObjectFieldOffset5;
                        }
                        if (i77 >= 18 || i77 > 49) {
                            int i100 = i27;
                            i28 = iObjectFieldOffset;
                            i41 = i26;
                            i29 = i100;
                        } else {
                            int i101 = i66 + 1;
                            iArr[i66] = iObjectFieldOffset;
                            int i102 = i27;
                            i28 = iObjectFieldOffset;
                            i41 = i26;
                            i29 = i102;
                            i66 = i101;
                        }
                    }
                    iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldU4);
                    if ((iCharAt9 & 4096) == 4096) {
                        i26 = i74;
                        i27 = 0;
                        iObjectFieldOffset2 = 1048575;
                    } else {
                        i26 = i74;
                        i27 = 0;
                        iObjectFieldOffset2 = 1048575;
                    }
                    if (i77 >= 18) {
                        int i103 = i27;
                        i28 = iObjectFieldOffset;
                        i41 = i26;
                        i29 = i103;
                    } else {
                        int i104 = i27;
                        i28 = iObjectFieldOffset;
                        i41 = i26;
                        i29 = i104;
                    }
                }
                i11 = i88;
                iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldU4);
                if ((iCharAt9 & 4096) == 4096) {
                    i26 = i74;
                    i27 = 0;
                    iObjectFieldOffset2 = 1048575;
                } else {
                    i26 = i74;
                    i27 = 0;
                    iObjectFieldOffset2 = 1048575;
                }
                if (i77 >= 18) {
                    int i105 = i27;
                    i28 = iObjectFieldOffset;
                    i41 = i26;
                    i29 = i105;
                } else {
                    int i106 = i27;
                    i28 = iObjectFieldOffset;
                    i41 = i26;
                    i29 = i106;
                }
            }
            int i107 = i68 + 1;
            iArr3[i68] = i78;
            int i108 = i68 + 2;
            String str2 = str;
            iArr3[i107] = ((iCharAt9 & 512) != 0 ? 536870912 : 0) | ((iCharAt9 & 256) != 0 ? 268435456 : 0) | (i77 << 20) | i28;
            i68 += 3;
            iArr3[i108] = (i29 << 20) | iObjectFieldOffset2;
            objArr = objArr3;
            str = str2;
            length = i23;
            i14 = i25;
            iArr3 = iArr3;
            i39 = InvalidCharHandler.FailingHandler.SURR1_FIRST;
        }
        return new l7(iArr3, objArr2, s7Var.f11171a, z10, iArr, iCharAt, i65, w6Var, f8Var, z5Var, d7Var);
    }

    public static <T> int p(T t10, long j) {
        return ((Integer) p8.f11111c.m(t10, j)).intValue();
    }

    public static int q(int i10) {
        return (i10 >>> 20) & SnappyFramed.STREAM_IDENTIFIER_FLAG;
    }

    public static <T> long s(T t10, long j) {
        return ((Long) p8.f11111c.m(t10, j)).longValue();
    }

    public static Field u(Class<?> cls, String str) {
        try {
            return cls.getDeclaredField(str);
        } catch (NoSuchFieldException unused) {
            Field[] declaredFields = cls.getDeclaredFields();
            for (Field field : declaredFields) {
                if (str.equals(field.getName())) {
                    return field;
                }
            }
            String name = cls.getName();
            String string = Arrays.toString(declaredFields);
            StringBuilder sb2 = new StringBuilder(String.valueOf(str).length() + 40 + name.length() + String.valueOf(string).length());
            a0.f.d(sb2, "Field ", str, " for ", name);
            throw new RuntimeException(a0.a.c(sb2, " not found. Known fields are ", string));
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0046  */
    /* JADX WARN: Code duplicated, block: B:54:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:55:0x00d0  */
    /* JADX WARN: Code duplicated, block: B:58:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:74:0x00eb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x00ec A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x00ec A[SYNTHETIC] */
    @Override // com.google.android.gms.internal.cast.t7
    public final boolean a(T t10) {
        int iQ;
        int i10 = 0;
        int i11 = 1048575;
        int i12 = 0;
        while (true) {
            boolean zH = true;
            if (i10 >= this.f11071g) {
                if (!this.f11068d) {
                    return true;
                }
                this.f11074k.a(t10);
                throw null;
            }
            int i13 = this.f11070f[i10];
            int[] iArr = this.f11065a;
            int i14 = iArr[i13];
            int iR = r(i13);
            int i15 = iArr[i13 + 2];
            int i16 = i15 & 1048575;
            int i17 = 1 << (i15 >>> 20);
            if (i16 != i11) {
                if (i16 != 1048575) {
                    i12 = f11064m.getInt(t10, i16);
                }
                i11 = i16;
            }
            if ((268435456 & iR) == 0) {
                iQ = q(iR);
                if (iQ != 9 || iQ == 17) {
                    if (i11 == 1048575) {
                        zH = h(i13, t10);
                    } else if ((i12 & i17) == 0) {
                        zH = false;
                    }
                    if (zH) {
                        continue;
                    } else if (!t(i13).a(p8.f11111c.m(t10, iR & 1048575))) {
                    }
                    i10++;
                } else {
                    if (iQ != 27) {
                        if (iQ == 60 || iQ == 68) {
                            if (!i(i14, i13, t10)) {
                                continue;
                            } else if (!t(i13).a(p8.f11111c.m(t10, iR & 1048575))) {
                            }
                        } else if (iQ != 49) {
                            if (iQ != 50) {
                                continue;
                            } else {
                                if (!((c7) p8.f11111c.m(t10, iR & 1048575)).isEmpty()) {
                                    int i18 = i13 / 3;
                                    throw null;
                                }
                            }
                        }
                        i10++;
                    }
                    List list = (List) p8.f11111c.m(t10, iR & 1048575);
                    if (list.isEmpty()) {
                        continue;
                    } else {
                        t7 t7VarT = t(i13);
                        for (int i19 = 0; i19 < list.size(); i19++) {
                            if (t7VarT.a(list.get(i19))) {
                            }
                        }
                    }
                    i10++;
                }
            } else {
                if (i11 == 1048575 ? h(i13, t10) : (i12 & i17) != 0) {
                    iQ = q(iR);
                    if (iQ != 9) {
                    }
                    if (i11 == 1048575) {
                        zH = h(i13, t10);
                    } else if ((i12 & i17) == 0) {
                        zH = false;
                    }
                    if (zH) {
                        continue;
                    } else if (!t(i13).a(p8.f11111c.m(t10, iR & 1048575))) {
                    }
                    i10++;
                }
            }
            return false;
        }
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final void b(T t10) {
        int[] iArr;
        int i10;
        int i11 = this.f11071g;
        while (true) {
            iArr = this.f11070f;
            i10 = this.f11072h;
            if (i11 >= i10) {
                break;
            }
            long jR = r(iArr[i11]) & 1048575;
            Object objM = p8.f11111c.m(t10, jR);
            if (objM != null) {
                ((c7) objM).f10970a = false;
                p8.h(jR, t10, objM);
            }
            i11++;
        }
        int length = iArr.length;
        while (i10 < length) {
            this.f11073i.a(t10, iArr[i10]);
            i10++;
        }
        this.j.e(t10);
        if (this.f11068d) {
            this.f11074k.b(t10);
            throw null;
        }
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final void c(T t10, y5 y5Var) throws IOException {
        if (!this.f11069e) {
            j(t10, y5Var);
            return;
        }
        if (this.f11068d) {
            this.f11074k.a(t10);
            throw null;
        }
        int[] iArr = this.f11065a;
        int length = iArr.length;
        for (int i10 = 0; i10 < length; i10 += 3) {
            int iR = r(i10);
            int i11 = iArr[i10];
            switch (q(iR)) {
                case 0:
                    if (h(i10, t10)) {
                        y5Var.f11239a.m(i11, Double.doubleToRawLongBits(p8.f11111c.a(t10, iR & 1048575)));
                    }
                    break;
                case 1:
                    if (h(i10, t10)) {
                        y5Var.f11239a.k(i11, Float.floatToRawIntBits(p8.f11111c.b(t10, iR & 1048575)));
                    }
                    break;
                case 2:
                    if (h(i10, t10)) {
                        y5Var.f11239a.u(i11, p8.f11111c.k(t10, iR & 1048575));
                    }
                    break;
                case 3:
                    if (h(i10, t10)) {
                        y5Var.f11239a.u(i11, p8.f11111c.k(t10, iR & 1048575));
                    }
                    break;
                case 4:
                    if (h(i10, t10)) {
                        y5Var.f11239a.o(i11, p8.f11111c.j(t10, iR & 1048575));
                    }
                    break;
                case 5:
                    if (h(i10, t10)) {
                        y5Var.f11239a.m(i11, p8.f11111c.k(t10, iR & 1048575));
                    }
                    break;
                case 6:
                    if (h(i10, t10)) {
                        y5Var.f11239a.k(i11, p8.f11111c.j(t10, iR & 1048575));
                    }
                    break;
                case 7:
                    if (h(i10, t10)) {
                        y5Var.f11239a.i(i11, p8.f11111c.g(t10, iR & 1048575));
                    }
                    break;
                case 8:
                    if (h(i10, t10)) {
                        k(i11, p8.f11111c.m(t10, iR & 1048575), y5Var);
                    }
                    break;
                case 9:
                    if (h(i10, t10)) {
                        y5Var.c(i11, p8.f11111c.m(t10, iR & 1048575), t(i10));
                    }
                    break;
                case 10:
                    if (h(i10, t10)) {
                        y5Var.f11239a.j(i11, (u5) p8.f11111c.m(t10, iR & 1048575));
                    }
                    break;
                case 11:
                    if (h(i10, t10)) {
                        y5Var.f11239a.s(i11, p8.f11111c.j(t10, iR & 1048575));
                    }
                    break;
                case 12:
                    if (h(i10, t10)) {
                        y5Var.f11239a.o(i11, p8.f11111c.j(t10, iR & 1048575));
                    }
                    break;
                case 13:
                    if (h(i10, t10)) {
                        y5Var.f11239a.k(i11, p8.f11111c.j(t10, iR & 1048575));
                    }
                    break;
                case 14:
                    if (h(i10, t10)) {
                        y5Var.f11239a.m(i11, p8.f11111c.k(t10, iR & 1048575));
                    }
                    break;
                case 15:
                    if (h(i10, t10)) {
                        y5Var.d(i11, p8.f11111c.j(t10, iR & 1048575));
                    }
                    break;
                case 16:
                    if (h(i10, t10)) {
                        y5Var.a(i11, p8.f11111c.k(t10, iR & 1048575));
                    }
                    break;
                case 17:
                    if (h(i10, t10)) {
                        y5Var.b(i11, p8.f11111c.m(t10, iR & 1048575), t(i10));
                    }
                    break;
                case 18:
                    u7.d(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 19:
                    u7.h(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 20:
                    u7.j(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 21:
                    u7.q(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 22:
                    u7.i(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 23:
                    u7.g(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 24:
                    u7.f(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 25:
                    u7.b(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 26:
                    u7.o(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var);
                    break;
                case 27:
                    int i12 = iArr[i10];
                    List list = (List) p8.f11111c.m(t10, iR & 1048575);
                    t7 t7VarT = t(i10);
                    Class<?> cls = u7.f11202a;
                    if (list != null && !list.isEmpty()) {
                        for (int i13 = 0; i13 < list.size(); i13++) {
                            y5Var.c(i12, list.get(i13), t7VarT);
                        }
                    }
                    break;
                case 28:
                    u7.c(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var);
                    break;
                case 29:
                    u7.p(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 30:
                    u7.e(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 31:
                    u7.k(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 32:
                    u7.l(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 33:
                    u7.m(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 34:
                    u7.n(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, false);
                    break;
                case 35:
                    u7.d(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 36:
                    u7.h(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 37:
                    u7.j(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 38:
                    u7.q(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 39:
                    u7.i(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 40:
                    u7.g(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 41:
                    u7.f(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 42:
                    u7.b(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 43:
                    u7.p(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 44:
                    u7.e(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 45:
                    u7.k(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 46:
                    u7.l(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 47:
                    u7.m(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 48:
                    u7.n(iArr[i10], (List) p8.f11111c.m(t10, iR & 1048575), y5Var, true);
                    break;
                case 49:
                    int i14 = iArr[i10];
                    List list2 = (List) p8.f11111c.m(t10, iR & 1048575);
                    t7 t7VarT2 = t(i10);
                    Class<?> cls2 = u7.f11202a;
                    if (list2 != null && !list2.isEmpty()) {
                        for (int i15 = 0; i15 < list2.size(); i15++) {
                            y5Var.b(i14, list2.get(i15), t7VarT2);
                        }
                    }
                    break;
                case 50:
                    if (p8.f11111c.m(t10, iR & 1048575) != null) {
                        int i16 = i10 / 3;
                        throw null;
                    }
                    break;
                    break;
                case 51:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.m(i11, Double.doubleToRawLongBits(((Double) p8.f11111c.m(t10, iR & 1048575)).doubleValue()));
                    }
                    break;
                case 52:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.k(i11, Float.floatToRawIntBits(((Float) p8.f11111c.m(t10, iR & 1048575)).floatValue()));
                    }
                    break;
                case 53:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.u(i11, s(t10, iR & 1048575));
                    }
                    break;
                case 54:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.u(i11, s(t10, iR & 1048575));
                    }
                    break;
                case 55:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.o(i11, p(t10, iR & 1048575));
                    }
                    break;
                case 56:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.m(i11, s(t10, iR & 1048575));
                    }
                    break;
                case 57:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.k(i11, p(t10, iR & 1048575));
                    }
                    break;
                case 58:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.i(i11, ((Boolean) p8.f11111c.m(t10, iR & 1048575)).booleanValue());
                    }
                    break;
                case 59:
                    if (i(i11, i10, t10)) {
                        k(i11, p8.f11111c.m(t10, iR & 1048575), y5Var);
                    }
                    break;
                case 60:
                    if (i(i11, i10, t10)) {
                        y5Var.c(i11, p8.f11111c.m(t10, iR & 1048575), t(i10));
                    }
                    break;
                case 61:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.j(i11, (u5) p8.f11111c.m(t10, iR & 1048575));
                    }
                    break;
                case 62:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.s(i11, p(t10, iR & 1048575));
                    }
                    break;
                case 63:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.o(i11, p(t10, iR & 1048575));
                    }
                    break;
                case 64:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.k(i11, p(t10, iR & 1048575));
                    }
                    break;
                case 65:
                    if (i(i11, i10, t10)) {
                        y5Var.f11239a.m(i11, s(t10, iR & 1048575));
                    }
                    break;
                case 66:
                    if (i(i11, i10, t10)) {
                        y5Var.d(i11, p(t10, iR & 1048575));
                    }
                    break;
                case 67:
                    if (i(i11, i10, t10)) {
                        y5Var.a(i11, s(t10, iR & 1048575));
                    }
                    break;
                case 68:
                    if (i(i11, i10, t10)) {
                        y5Var.b(i11, p8.f11111c.m(t10, iR & 1048575), t(i10));
                    }
                    break;
            }
        }
        this.j.c(t10);
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final int d(T t10) {
        return this.f11069e ? o(t10) : n(t10);
    }

    /* JADX WARN: Code duplicated, block: B:42:0x00e1 A[PHI: r3
      0x00e1: PHI (r3v32 int) = (r3v10 int), (r3v33 int) binds: [B:83:0x0217, B:41:0x00df] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // com.google.android.gms.internal.cast.t7
    public final int e(i6 i6Var) {
        int i10;
        int iA;
        int i11;
        int[] iArr = this.f11065a;
        int length = iArr.length;
        int i12 = 0;
        for (int i13 = 0; i13 < length; i13 += 3) {
            int iR = r(i13);
            int i14 = iArr[i13];
            long j = 1048575 & iR;
            int i15 = 1237;
            int iHashCode = 37;
            switch (q(iR)) {
                case 0:
                    i10 = i12 * 53;
                    iA = p6.a(Double.doubleToLongBits(p8.f11111c.a(i6Var, j)));
                    i12 = iA + i10;
                    break;
                case 1:
                    i10 = i12 * 53;
                    iA = Float.floatToIntBits(p8.f11111c.b(i6Var, j));
                    i12 = iA + i10;
                    break;
                case 2:
                    i10 = i12 * 53;
                    iA = p6.a(p8.f11111c.k(i6Var, j));
                    i12 = iA + i10;
                    break;
                case 3:
                    i10 = i12 * 53;
                    iA = p6.a(p8.f11111c.k(i6Var, j));
                    i12 = iA + i10;
                    break;
                case 4:
                    i10 = i12 * 53;
                    iA = p8.f11111c.j(i6Var, j);
                    i12 = iA + i10;
                    break;
                case 5:
                    i10 = i12 * 53;
                    iA = p6.a(p8.f11111c.k(i6Var, j));
                    i12 = iA + i10;
                    break;
                case 6:
                    i10 = i12 * 53;
                    iA = p8.f11111c.j(i6Var, j);
                    i12 = iA + i10;
                    break;
                case 7:
                    i11 = i12 * 53;
                    boolean zG = p8.f11111c.g(i6Var, j);
                    Charset charset = p6.f11107a;
                    if (zG) {
                        i15 = 1231;
                    }
                    i12 = i15 + i11;
                    break;
                case 8:
                    i10 = i12 * 53;
                    iA = ((String) p8.f11111c.m(i6Var, j)).hashCode();
                    i12 = iA + i10;
                    break;
                case 9:
                    Object objM = p8.f11111c.m(i6Var, j);
                    if (objM != null) {
                        iHashCode = objM.hashCode();
                    }
                    i12 = (i12 * 53) + iHashCode;
                    break;
                case 10:
                    i10 = i12 * 53;
                    iA = p8.f11111c.m(i6Var, j).hashCode();
                    i12 = iA + i10;
                    break;
                case 11:
                    i10 = i12 * 53;
                    iA = p8.f11111c.j(i6Var, j);
                    i12 = iA + i10;
                    break;
                case 12:
                    i10 = i12 * 53;
                    iA = p8.f11111c.j(i6Var, j);
                    i12 = iA + i10;
                    break;
                case 13:
                    i10 = i12 * 53;
                    iA = p8.f11111c.j(i6Var, j);
                    i12 = iA + i10;
                    break;
                case 14:
                    i10 = i12 * 53;
                    iA = p6.a(p8.f11111c.k(i6Var, j));
                    i12 = iA + i10;
                    break;
                case 15:
                    i10 = i12 * 53;
                    iA = p8.f11111c.j(i6Var, j);
                    i12 = iA + i10;
                    break;
                case 16:
                    i10 = i12 * 53;
                    iA = p6.a(p8.f11111c.k(i6Var, j));
                    i12 = iA + i10;
                    break;
                case 17:
                    Object objM2 = p8.f11111c.m(i6Var, j);
                    if (objM2 != null) {
                        iHashCode = objM2.hashCode();
                    }
                    i12 = (i12 * 53) + iHashCode;
                    break;
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                case 49:
                    i10 = i12 * 53;
                    iA = p8.f11111c.m(i6Var, j).hashCode();
                    i12 = iA + i10;
                    break;
                case 50:
                    i10 = i12 * 53;
                    iA = p8.f11111c.m(i6Var, j).hashCode();
                    i12 = iA + i10;
                    break;
                case 51:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p6.a(Double.doubleToLongBits(((Double) p8.f11111c.m(i6Var, j)).doubleValue()));
                        i12 = iA + i10;
                    }
                    break;
                case 52:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = Float.floatToIntBits(((Float) p8.f11111c.m(i6Var, j)).floatValue());
                        i12 = iA + i10;
                    }
                    break;
                case 53:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p6.a(s(i6Var, j));
                        i12 = iA + i10;
                    }
                    break;
                case 54:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p6.a(s(i6Var, j));
                        i12 = iA + i10;
                    }
                    break;
                case 55:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p(i6Var, j);
                        i12 = iA + i10;
                    }
                    break;
                case 56:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p6.a(s(i6Var, j));
                        i12 = iA + i10;
                    }
                    break;
                case 57:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p(i6Var, j);
                        i12 = iA + i10;
                    }
                    break;
                case 58:
                    if (i(i14, i13, i6Var)) {
                        i11 = i12 * 53;
                        boolean zBooleanValue = ((Boolean) p8.f11111c.m(i6Var, j)).booleanValue();
                        Charset charset2 = p6.f11107a;
                        if (zBooleanValue) {
                            i15 = 1231;
                        }
                        i12 = i15 + i11;
                    }
                    break;
                case 59:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = ((String) p8.f11111c.m(i6Var, j)).hashCode();
                        i12 = iA + i10;
                    }
                    break;
                case 60:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p8.f11111c.m(i6Var, j).hashCode();
                        i12 = iA + i10;
                    }
                    break;
                case 61:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p8.f11111c.m(i6Var, j).hashCode();
                        i12 = iA + i10;
                    }
                    break;
                case 62:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p(i6Var, j);
                        i12 = iA + i10;
                    }
                    break;
                case 63:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p(i6Var, j);
                        i12 = iA + i10;
                    }
                    break;
                case 64:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p(i6Var, j);
                        i12 = iA + i10;
                    }
                    break;
                case 65:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p6.a(s(i6Var, j));
                        i12 = iA + i10;
                    }
                    break;
                case 66:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p(i6Var, j);
                        i12 = iA + i10;
                    }
                    break;
                case 67:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p6.a(s(i6Var, j));
                        i12 = iA + i10;
                    }
                    break;
                case 68:
                    if (i(i14, i13, i6Var)) {
                        i10 = i12 * 53;
                        iA = p8.f11111c.m(i6Var, j).hashCode();
                        i12 = iA + i10;
                    }
                    break;
            }
        }
        this.j.c(i6Var).getClass();
        int i16 = 506991 + (i12 * 53);
        if (!this.f11068d) {
            return i16;
        }
        this.f11074k.a(i6Var);
        throw null;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final boolean f(i6 i6Var, i6 i6Var2) {
        boolean zA;
        int[] iArr = this.f11065a;
        int length = iArr.length;
        for (int i10 = 0; i10 < length; i10 += 3) {
            int iR = r(i10);
            long j = iR & 1048575;
            switch (q(iR)) {
                case 0:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var = p8.f11111c;
                        if (Double.doubleToLongBits(o8Var.a(i6Var, j)) == Double.doubleToLongBits(o8Var.a(i6Var2, j))) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 1:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var2 = p8.f11111c;
                        if (Float.floatToIntBits(o8Var2.b(i6Var, j)) == Float.floatToIntBits(o8Var2.b(i6Var2, j))) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 2:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var3 = p8.f11111c;
                        if (o8Var3.k(i6Var, j) == o8Var3.k(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 3:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var4 = p8.f11111c;
                        if (o8Var4.k(i6Var, j) == o8Var4.k(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 4:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var5 = p8.f11111c;
                        if (o8Var5.j(i6Var, j) == o8Var5.j(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 5:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var6 = p8.f11111c;
                        if (o8Var6.k(i6Var, j) == o8Var6.k(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 6:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var7 = p8.f11111c;
                        if (o8Var7.j(i6Var, j) == o8Var7.j(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 7:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var8 = p8.f11111c;
                        if (o8Var8.g(i6Var, j) == o8Var8.g(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 8:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var9 = p8.f11111c;
                        if (u7.a(o8Var9.m(i6Var, j), o8Var9.m(i6Var2, j))) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 9:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var10 = p8.f11111c;
                        if (u7.a(o8Var10.m(i6Var, j), o8Var10.m(i6Var2, j))) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 10:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var11 = p8.f11111c;
                        if (u7.a(o8Var11.m(i6Var, j), o8Var11.m(i6Var2, j))) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 11:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var12 = p8.f11111c;
                        if (o8Var12.j(i6Var, j) == o8Var12.j(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 12:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var13 = p8.f11111c;
                        if (o8Var13.j(i6Var, j) == o8Var13.j(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 13:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var14 = p8.f11111c;
                        if (o8Var14.j(i6Var, j) == o8Var14.j(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 14:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var15 = p8.f11111c;
                        if (o8Var15.k(i6Var, j) == o8Var15.k(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 15:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var16 = p8.f11111c;
                        if (o8Var16.j(i6Var, j) == o8Var16.j(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 16:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var17 = p8.f11111c;
                        if (o8Var17.k(i6Var, j) == o8Var17.k(i6Var2, j)) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 17:
                    if (y(i6Var, i6Var2, i10)) {
                        o8 o8Var18 = p8.f11111c;
                        if (u7.a(o8Var18.m(i6Var, j), o8Var18.m(i6Var2, j))) {
                            continue;
                            break;
                        }
                    }
                    return false;
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                case 49:
                    o8 o8Var19 = p8.f11111c;
                    zA = u7.a(o8Var19.m(i6Var, j), o8Var19.m(i6Var2, j));
                    break;
                case 50:
                    o8 o8Var20 = p8.f11111c;
                    zA = u7.a(o8Var20.m(i6Var, j), o8Var20.m(i6Var2, j));
                    break;
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                case 58:
                case 59:
                case 60:
                case 61:
                case 62:
                case 63:
                case 64:
                case 65:
                case 66:
                case 67:
                case 68:
                    long j10 = iArr[i10 + 2] & 1048575;
                    o8 o8Var21 = p8.f11111c;
                    if (o8Var21.j(i6Var, j10) != o8Var21.j(i6Var2, j10) || !u7.a(o8Var21.m(i6Var, j), o8Var21.m(i6Var2, j))) {
                        return false;
                    }
                    continue;
                    break;
                    break;
                default:
                    continue;
                    break;
            }
            if (!zA) {
                return false;
            }
        }
        f8<?, ?> f8Var = this.j;
        if (f8Var.c(i6Var).equals(f8Var.c(i6Var2))) {
            if (!this.f11068d) {
                return true;
            }
            this.f11074k.a(i6Var);
            throw null;
        }
        return false;
    }

    @Override // com.google.android.gms.internal.cast.t7
    public final void g(i6 i6Var, i6 i6Var2) {
        i6 i6Var3;
        i6Var2.getClass();
        int i10 = 0;
        while (true) {
            int[] iArr = this.f11065a;
            if (i10 >= iArr.length) {
                break;
            }
            int iR = r(i10);
            long j = iR & 1048575;
            int i11 = iArr[i10];
            switch (q(iR)) {
                case 0:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var = p8.f11111c;
                        o8Var.e(i6Var3, j, o8Var.a(i6Var2, j));
                        x(i10, i6Var3);
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 1:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var2 = p8.f11111c;
                        o8Var2.f(i6Var3, j, o8Var2.b(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 2:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var3 = p8.f11111c;
                        o8Var3.o(i6Var3, j, o8Var3.k(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 3:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var4 = p8.f11111c;
                        o8Var4.o(i6Var3, j, o8Var4.k(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 4:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.g(i6Var3, j, p8.f11111c.j(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 5:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var5 = p8.f11111c;
                        o8Var5.o(i6Var3, j, o8Var5.k(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 6:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.g(i6Var3, j, p8.f11111c.j(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 7:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var6 = p8.f11111c;
                        o8Var6.c(i6Var3, j, o8Var6.g(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 8:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.h(j, i6Var3, p8.f11111c.m(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 9:
                    i6Var3 = i6Var;
                    v(i10, i6Var3, i6Var2);
                    continue;
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 10:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.h(j, i6Var3, p8.f11111c.m(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 11:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.g(i6Var3, j, p8.f11111c.j(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 12:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.g(i6Var3, j, p8.f11111c.j(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 13:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.g(i6Var3, j, p8.f11111c.j(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 14:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        o8 o8Var7 = p8.f11111c;
                        o8Var7.o(i6Var3, j, o8Var7.k(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 15:
                    i6Var3 = i6Var;
                    if (h(i10, i6Var2)) {
                        p8.g(i6Var3, j, p8.f11111c.j(i6Var2, j));
                        x(i10, i6Var3);
                    } else {
                        continue;
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 16:
                    if (h(i10, i6Var2)) {
                        o8 o8Var8 = p8.f11111c;
                        i6Var3 = i6Var;
                        o8Var8.o(i6Var3, j, o8Var8.k(i6Var2, j));
                        x(i10, i6Var3);
                    }
                    i10 += 3;
                    i6Var = i6Var3;
                    break;
                case 17:
                    v(i10, i6Var, i6Var2);
                    break;
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                case 49:
                    this.f11073i.b(j, i6Var, i6Var2);
                    break;
                case 50:
                    Class<?> cls = u7.f11202a;
                    o8 o8Var9 = p8.f11111c;
                    c7 c7Var = (c7) o8Var9.m(i6Var, j);
                    c7 c7Var2 = (c7) o8Var9.m(i6Var2, j);
                    if (!c7Var2.isEmpty()) {
                        if (!c7Var.f10970a) {
                            if (c7Var.isEmpty()) {
                                c7Var = new c7();
                            } else {
                                c7 c7Var3 = new c7(c7Var);
                                c7Var3.f10970a = true;
                                c7Var = c7Var3;
                            }
                        }
                        c7Var.k();
                        if (!c7Var2.isEmpty()) {
                            c7Var.putAll(c7Var2);
                        }
                    }
                    p8.h(j, i6Var, c7Var);
                    break;
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                case 58:
                case 59:
                    if (i(i11, i10, i6Var2)) {
                        p8.h(j, i6Var, p8.f11111c.m(i6Var2, j));
                        p8.g(i6Var, iArr[i10 + 2] & 1048575, i11);
                    }
                    break;
                case 60:
                    w(i10, i6Var, i6Var2);
                    break;
                case 61:
                case 62:
                case 63:
                case 64:
                case 65:
                case 66:
                case 67:
                    if (i(i11, i10, i6Var2)) {
                        p8.h(j, i6Var, p8.f11111c.m(i6Var2, j));
                        p8.g(i6Var, iArr[i10 + 2] & 1048575, i11);
                    }
                    break;
                case 68:
                    w(i10, i6Var, i6Var2);
                    break;
            }
            i6Var3 = i6Var;
            i10 += 3;
            i6Var = i6Var3;
        }
        i6 i6Var4 = i6Var;
        Class<?> cls2 = u7.f11202a;
        f8<?, ?> f8Var = this.j;
        f8Var.f(i6Var4, f8Var.d(f8Var.c(i6Var4), f8Var.c(i6Var2)));
        if (this.f11068d) {
            this.f11074k.a(i6Var2);
            throw null;
        }
    }

    public final boolean h(int i10, Object obj) {
        int i11 = this.f11065a[i10 + 2];
        long j = i11 & 1048575;
        if (j == 1048575) {
            int iR = r(i10);
            long j10 = iR & 1048575;
            switch (q(iR)) {
                case 0:
                    if (Double.doubleToRawLongBits(p8.f11111c.a(obj, j10)) == 0) {
                        return false;
                    }
                    break;
                case 1:
                    if (Float.floatToRawIntBits(p8.f11111c.b(obj, j10)) == 0) {
                        return false;
                    }
                    break;
                case 2:
                    if (p8.f11111c.k(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 3:
                    if (p8.f11111c.k(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 4:
                    if (p8.f11111c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 5:
                    if (p8.f11111c.k(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 6:
                    if (p8.f11111c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 7:
                    return p8.f11111c.g(obj, j10);
                case 8:
                    Object objM = p8.f11111c.m(obj, j10);
                    if (objM instanceof String) {
                        if (((String) objM).isEmpty()) {
                            return false;
                        }
                    } else {
                        if (!(objM instanceof u5)) {
                            throw new IllegalArgumentException();
                        }
                        if (u5.f11199b.equals(objM)) {
                            return false;
                        }
                    }
                case 9:
                    if (p8.f11111c.m(obj, j10) == null) {
                        return false;
                    }
                    break;
                case 10:
                    if (u5.f11199b.equals(p8.f11111c.m(obj, j10))) {
                        return false;
                    }
                    break;
                case 11:
                    if (p8.f11111c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 12:
                    if (p8.f11111c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 13:
                    if (p8.f11111c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 14:
                    if (p8.f11111c.k(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 15:
                    if (p8.f11111c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 16:
                    if (p8.f11111c.k(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 17:
                    if (p8.f11111c.m(obj, j10) == null) {
                        return false;
                    }
                    break;
                default:
                    throw new IllegalArgumentException();
            }
        } else if ((p8.f11111c.j(obj, j) & (1 << (i11 >>> 20))) == 0) {
            return false;
        }
        return true;
    }

    public final boolean i(int i10, int i11, Object obj) {
        return p8.f11111c.j(obj, (long) (this.f11065a[i11 + 2] & 1048575)) == i10;
    }

    public final void j(T t10, y5 y5Var) throws IOException {
        int i10;
        int i11;
        if (this.f11068d) {
            this.f11074k.a(t10);
            throw null;
        }
        int[] iArr = this.f11065a;
        int length = iArr.length;
        Unsafe unsafe = f11064m;
        int i12 = 0;
        int i13 = 0;
        int i14 = 1048575;
        while (i12 < length) {
            int iR = r(i12);
            int i15 = iArr[i12];
            int iQ = q(iR);
            if (iQ <= 17) {
                int i16 = iArr[i12 + 2];
                i10 = 1048575;
                int i17 = i16 & 1048575;
                if (i17 != i14) {
                    i13 = unsafe.getInt(t10, i17);
                    i14 = i17;
                }
                i11 = 1 << (i16 >>> 20);
            } else {
                i10 = 1048575;
                i11 = 0;
            }
            int i18 = length;
            long j = iR & i10;
            switch (iQ) {
                case 0:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.m(i15, Double.doubleToRawLongBits(p8.f11111c.a(t10, j)));
                    }
                    break;
                case 1:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.k(i15, Float.floatToRawIntBits(p8.f11111c.b(t10, j)));
                    }
                    break;
                case 2:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.u(i15, unsafe.getLong(t10, j));
                    }
                    break;
                case 3:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.u(i15, unsafe.getLong(t10, j));
                    }
                    break;
                case 4:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.o(i15, unsafe.getInt(t10, j));
                    }
                    break;
                case 5:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.m(i15, unsafe.getLong(t10, j));
                    }
                    break;
                case 6:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.k(i15, unsafe.getInt(t10, j));
                    }
                    break;
                case 7:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.i(i15, p8.f11111c.g(t10, j));
                    }
                    break;
                case 8:
                    if ((i11 & i13) != 0) {
                        k(i15, unsafe.getObject(t10, j), y5Var);
                    }
                    break;
                case 9:
                    if ((i11 & i13) != 0) {
                        y5Var.c(i15, unsafe.getObject(t10, j), t(i12));
                    }
                    break;
                case 10:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.j(i15, (u5) unsafe.getObject(t10, j));
                    }
                    break;
                case 11:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.s(i15, unsafe.getInt(t10, j));
                    }
                    break;
                case 12:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.o(i15, unsafe.getInt(t10, j));
                    }
                    break;
                case 13:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.k(i15, unsafe.getInt(t10, j));
                    }
                    break;
                case 14:
                    if ((i11 & i13) != 0) {
                        y5Var.f11239a.m(i15, unsafe.getLong(t10, j));
                    }
                    break;
                case 15:
                    if ((i11 & i13) != 0) {
                        y5Var.d(i15, unsafe.getInt(t10, j));
                    }
                    break;
                case 16:
                    if ((i11 & i13) != 0) {
                        y5Var.a(i15, unsafe.getLong(t10, j));
                    }
                    break;
                case 17:
                    if ((i11 & i13) != 0) {
                        y5Var.b(i15, unsafe.getObject(t10, j), t(i12));
                    }
                    break;
                case 18:
                    u7.d(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 19:
                    u7.h(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 20:
                    u7.j(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 21:
                    u7.q(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 22:
                    u7.i(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 23:
                    u7.g(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 24:
                    u7.f(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 25:
                    u7.b(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 26:
                    u7.o(iArr[i12], (List) unsafe.getObject(t10, j), y5Var);
                    break;
                case 27:
                    int i19 = iArr[i12];
                    List list = (List) unsafe.getObject(t10, j);
                    t7 t7VarT = t(i12);
                    Class<?> cls = u7.f11202a;
                    if (list != null && !list.isEmpty()) {
                        for (int i20 = 0; i20 < list.size(); i20++) {
                            y5Var.c(i19, list.get(i20), t7VarT);
                        }
                    }
                    break;
                case 28:
                    u7.c(iArr[i12], (List) unsafe.getObject(t10, j), y5Var);
                    break;
                case 29:
                    u7.p(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 30:
                    u7.e(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 31:
                    u7.k(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 32:
                    u7.l(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 33:
                    u7.m(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 34:
                    u7.n(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, false);
                    break;
                case 35:
                    u7.d(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 36:
                    u7.h(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 37:
                    u7.j(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 38:
                    u7.q(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 39:
                    u7.i(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 40:
                    u7.g(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 41:
                    u7.f(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 42:
                    u7.b(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 43:
                    u7.p(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 44:
                    u7.e(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 45:
                    u7.k(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 46:
                    u7.l(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 47:
                    u7.m(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 48:
                    u7.n(iArr[i12], (List) unsafe.getObject(t10, j), y5Var, true);
                    break;
                case 49:
                    int i21 = iArr[i12];
                    List list2 = (List) unsafe.getObject(t10, j);
                    t7 t7VarT2 = t(i12);
                    Class<?> cls2 = u7.f11202a;
                    if (list2 != null && !list2.isEmpty()) {
                        for (int i22 = 0; i22 < list2.size(); i22++) {
                            y5Var.b(i21, list2.get(i22), t7VarT2);
                        }
                    }
                    break;
                case 50:
                    if (unsafe.getObject(t10, j) != null) {
                        int i23 = i12 / 3;
                        throw null;
                    }
                    break;
                    break;
                case 51:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.m(i15, Double.doubleToRawLongBits(((Double) p8.f11111c.m(t10, j)).doubleValue()));
                    }
                    break;
                case 52:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.k(i15, Float.floatToRawIntBits(((Float) p8.f11111c.m(t10, j)).floatValue()));
                    }
                    break;
                case 53:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.u(i15, s(t10, j));
                    }
                    break;
                case 54:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.u(i15, s(t10, j));
                    }
                    break;
                case 55:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.o(i15, p(t10, j));
                    }
                    break;
                case 56:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.m(i15, s(t10, j));
                    }
                    break;
                case 57:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.k(i15, p(t10, j));
                    }
                    break;
                case 58:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.i(i15, ((Boolean) p8.f11111c.m(t10, j)).booleanValue());
                    }
                    break;
                case 59:
                    if (i(i15, i12, t10)) {
                        k(i15, unsafe.getObject(t10, j), y5Var);
                    }
                    break;
                case 60:
                    if (i(i15, i12, t10)) {
                        y5Var.c(i15, unsafe.getObject(t10, j), t(i12));
                    }
                    break;
                case 61:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.j(i15, (u5) unsafe.getObject(t10, j));
                    }
                    break;
                case 62:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.s(i15, p(t10, j));
                    }
                    break;
                case 63:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.o(i15, p(t10, j));
                    }
                    break;
                case 64:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.k(i15, p(t10, j));
                    }
                    break;
                case 65:
                    if (i(i15, i12, t10)) {
                        y5Var.f11239a.m(i15, s(t10, j));
                    }
                    break;
                case 66:
                    if (i(i15, i12, t10)) {
                        y5Var.d(i15, p(t10, j));
                    }
                    break;
                case 67:
                    if (i(i15, i12, t10)) {
                        y5Var.a(i15, s(t10, j));
                    }
                    break;
                case 68:
                    if (i(i15, i12, t10)) {
                        y5Var.b(i15, unsafe.getObject(t10, j), t(i12));
                    }
                    break;
            }
            i12 += 3;
            length = i18;
        }
        this.j.c(t10);
    }

    /* JADX WARN: Code duplicated, block: B:126:0x0338  */
    public final int n(T t10) {
        int i10;
        int iA;
        int iB;
        int iA2;
        int iD;
        int iA3;
        int iC;
        Unsafe unsafe = f11064m;
        int i11 = 1048575;
        int i12 = 0;
        int iA4 = 0;
        int i13 = 0;
        int i14 = 1048575;
        while (true) {
            int[] iArr = this.f11065a;
            if (i12 >= iArr.length) {
                break;
            }
            int iR = r(i12);
            int i15 = iArr[i12];
            int iQ = q(iR);
            if (iQ <= 17) {
                int i16 = iArr[i12 + 2];
                int i17 = i16 & i11;
                i10 = 1 << (i16 >>> 20);
                if (i17 != i14) {
                    i13 = unsafe.getInt(t10, i17);
                    i14 = i17;
                }
            } else {
                i10 = 0;
            }
            long j = iR & i11;
            switch (iQ) {
                case 0:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 8, iA4);
                    }
                    break;
                case 1:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 4, iA4);
                    }
                    break;
                case 2:
                    if ((i10 & i13) != 0) {
                        long j10 = unsafe.getLong(t10, j);
                        iA = x5.a(i15 << 3);
                        iB = x5.b(j10);
                        iA3 = iB + iA;
                        iA4 += iA3;
                    }
                    break;
                case 3:
                    if ((i10 & i13) != 0) {
                        long j11 = unsafe.getLong(t10, j);
                        iA = x5.a(i15 << 3);
                        iB = x5.b(j11);
                        iA3 = iB + iA;
                        iA4 += iA3;
                    }
                    break;
                case 4:
                    if ((i10 & i13) != 0) {
                        int i18 = unsafe.getInt(t10, j);
                        iA2 = x5.a(i15 << 3);
                        iD = x5.d(i18);
                        iA3 = iD + iA2;
                        iA4 += iA3;
                    }
                    break;
                case 5:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 8, iA4);
                    }
                    break;
                case 6:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 4, iA4);
                    }
                    break;
                case 7:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 1, iA4);
                    }
                    break;
                case 8:
                    if ((i10 & i13) != 0) {
                        Object object = unsafe.getObject(t10, j);
                        if (object instanceof u5) {
                            int iA5 = x5.a(i15 << 3);
                            int iU = ((u5) object).u();
                            iA4 = androidx.transition.j.d(iU, iU, iA5, iA4);
                        } else {
                            iA2 = x5.a(i15 << 3);
                            iD = x5.e((String) object);
                            iA3 = iD + iA2;
                            iA4 += iA3;
                        }
                    }
                    break;
                case 9:
                    if ((i10 & i13) != 0) {
                        iA3 = u7.A(i15, unsafe.getObject(t10, j), t(i12));
                        iA4 += iA3;
                    }
                    break;
                case 10:
                    if ((i10 & i13) != 0) {
                        u5 u5Var = (u5) unsafe.getObject(t10, j);
                        int iA6 = x5.a(i15 << 3);
                        int iU2 = u5Var.u();
                        iA4 = androidx.transition.j.d(iU2, iU2, iA6, iA4);
                    }
                    break;
                case 11:
                    if ((i10 & i13) != 0) {
                        iA4 = androidx.appcompat.app.t.a(unsafe.getInt(t10, j), x5.a(i15 << 3), iA4);
                    }
                    break;
                case 12:
                    if ((i10 & i13) != 0) {
                        int i19 = unsafe.getInt(t10, j);
                        iA2 = x5.a(i15 << 3);
                        iD = x5.d(i19);
                        iA3 = iD + iA2;
                        iA4 += iA3;
                    }
                    break;
                case 13:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 4, iA4);
                    }
                    break;
                case 14:
                    if ((i13 & i10) != 0) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 8, iA4);
                    }
                    break;
                case 15:
                    if ((i10 & i13) != 0) {
                        int i20 = unsafe.getInt(t10, j);
                        iA4 = androidx.appcompat.app.t.a((i20 >> 31) ^ (i20 + i20), x5.a(i15 << 3), iA4);
                    }
                    break;
                case 16:
                    if ((i10 & i13) != 0) {
                        long j12 = unsafe.getLong(t10, j);
                        iA = x5.a(i15 << 3);
                        iB = x5.b((j12 >> 63) ^ (j12 + j12));
                        iA3 = iB + iA;
                        iA4 += iA3;
                    }
                    break;
                case 17:
                    if ((i10 & i13) != 0) {
                        iA3 = x5.c(i15, (i7) unsafe.getObject(t10, j), t(i12));
                        iA4 += iA3;
                    }
                    break;
                case 18:
                    iA3 = u7.w(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 19:
                    iA3 = u7.u(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 20:
                    List list = (List) unsafe.getObject(t10, j);
                    Class<?> cls = u7.f11202a;
                    if (list.size() == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, list.size(), u7.z(list));
                    }
                    iA4 += iA3;
                    break;
                case 21:
                    List list2 = (List) unsafe.getObject(t10, j);
                    Class<?> cls2 = u7.f11202a;
                    int size = list2.size();
                    if (size == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, size, u7.G(list2));
                    }
                    iA4 += iA3;
                    break;
                case 22:
                    List list3 = (List) unsafe.getObject(t10, j);
                    Class<?> cls3 = u7.f11202a;
                    int size2 = list3.size();
                    if (size2 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, size2, u7.y(list3));
                    }
                    iA4 += iA3;
                    break;
                case 23:
                    iA3 = u7.w(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 24:
                    iA3 = u7.u(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 25:
                    List list4 = (List) unsafe.getObject(t10, j);
                    Class<?> cls4 = u7.f11202a;
                    int size3 = list4.size();
                    iA4 += size3 == 0 ? 0 : (x5.a(i15 << 3) + 1) * size3;
                    break;
                case 26:
                    iA3 = u7.E(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 27:
                    iA3 = u7.B(i15, (List) unsafe.getObject(t10, j), t(i12));
                    iA4 += iA3;
                    break;
                case 28:
                    iA3 = u7.s(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 29:
                    List list5 = (List) unsafe.getObject(t10, j);
                    Class<?> cls5 = u7.f11202a;
                    int size4 = list5.size();
                    if (size4 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, size4, u7.F(list5));
                    }
                    iA4 += iA3;
                    break;
                case 30:
                    List list6 = (List) unsafe.getObject(t10, j);
                    Class<?> cls6 = u7.f11202a;
                    int size5 = list6.size();
                    if (size5 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, size5, u7.t(list6));
                    }
                    iA4 += iA3;
                    break;
                case 31:
                    iA3 = u7.u(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 32:
                    iA3 = u7.w(i15, (List) unsafe.getObject(t10, j));
                    iA4 += iA3;
                    break;
                case 33:
                    List list7 = (List) unsafe.getObject(t10, j);
                    Class<?> cls7 = u7.f11202a;
                    int size6 = list7.size();
                    if (size6 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, size6, u7.C(list7));
                    }
                    iA4 += iA3;
                    break;
                case 34:
                    List list8 = (List) unsafe.getObject(t10, j);
                    Class<?> cls8 = u7.f11202a;
                    int size7 = list8.size();
                    if (size7 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i15, size7, u7.D(list8));
                    }
                    iA4 += iA3;
                    break;
                case 35:
                    int iX = u7.x((List) unsafe.getObject(t10, j));
                    if (iX > 0) {
                        iA4 = androidx.transition.j.d(iX, x5.f(i15), iX, iA4);
                    }
                    break;
                case 36:
                    int iV = u7.v((List) unsafe.getObject(t10, j));
                    if (iV > 0) {
                        iA4 = androidx.transition.j.d(iV, x5.f(i15), iV, iA4);
                    }
                    break;
                case 37:
                    int iZ = u7.z((List) unsafe.getObject(t10, j));
                    if (iZ > 0) {
                        iA4 = androidx.transition.j.d(iZ, x5.f(i15), iZ, iA4);
                    }
                    break;
                case 38:
                    int iG = u7.G((List) unsafe.getObject(t10, j));
                    if (iG > 0) {
                        iA4 = androidx.transition.j.d(iG, x5.f(i15), iG, iA4);
                    }
                    break;
                case 39:
                    int iY = u7.y((List) unsafe.getObject(t10, j));
                    if (iY > 0) {
                        iA4 = androidx.transition.j.d(iY, x5.f(i15), iY, iA4);
                    }
                    break;
                case 40:
                    int iX2 = u7.x((List) unsafe.getObject(t10, j));
                    if (iX2 > 0) {
                        iA4 = androidx.transition.j.d(iX2, x5.f(i15), iX2, iA4);
                    }
                    break;
                case 41:
                    int iV2 = u7.v((List) unsafe.getObject(t10, j));
                    if (iV2 > 0) {
                        iA4 = androidx.transition.j.d(iV2, x5.f(i15), iV2, iA4);
                    }
                    break;
                case 42:
                    List list9 = (List) unsafe.getObject(t10, j);
                    Class<?> cls9 = u7.f11202a;
                    int size8 = list9.size();
                    if (size8 > 0) {
                        iA4 = androidx.transition.j.d(size8, x5.f(i15), size8, iA4);
                    }
                    break;
                case 43:
                    int iF = u7.F((List) unsafe.getObject(t10, j));
                    if (iF > 0) {
                        iA4 = androidx.transition.j.d(iF, x5.f(i15), iF, iA4);
                    }
                    break;
                case 44:
                    int iT = u7.t((List) unsafe.getObject(t10, j));
                    if (iT > 0) {
                        iA4 = androidx.transition.j.d(iT, x5.f(i15), iT, iA4);
                    }
                    break;
                case 45:
                    int iV3 = u7.v((List) unsafe.getObject(t10, j));
                    if (iV3 > 0) {
                        iA4 = androidx.transition.j.d(iV3, x5.f(i15), iV3, iA4);
                    }
                    break;
                case 46:
                    int iX3 = u7.x((List) unsafe.getObject(t10, j));
                    if (iX3 > 0) {
                        iA4 = androidx.transition.j.d(iX3, x5.f(i15), iX3, iA4);
                    }
                    break;
                case 47:
                    int iC2 = u7.C((List) unsafe.getObject(t10, j));
                    if (iC2 > 0) {
                        iA4 = androidx.transition.j.d(iC2, x5.f(i15), iC2, iA4);
                    }
                    break;
                case 48:
                    int iD2 = u7.D((List) unsafe.getObject(t10, j));
                    if (iD2 > 0) {
                        iA4 = androidx.transition.j.d(iD2, x5.f(i15), iD2, iA4);
                    }
                    break;
                case 49:
                    List list10 = (List) unsafe.getObject(t10, j);
                    t7 t7VarT = t(i12);
                    Class<?> cls10 = u7.f11202a;
                    int size9 = list10.size();
                    if (size9 != 0) {
                        iC = 0;
                        for (int i21 = 0; i21 < size9; i21++) {
                            iC += x5.c(i15, (i7) list10.get(i21), t7VarT);
                        }
                    } else {
                        iC = 0;
                    }
                    iA4 += iC;
                    break;
                case 50:
                    int i22 = i12 / 3;
                    d7.a(unsafe.getObject(t10, j), this.f11066b[i22 + i22]);
                    break;
                case 51:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 8, iA4);
                    }
                    break;
                case 52:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 4, iA4);
                    }
                    break;
                case 53:
                    if (i(i15, i12, t10)) {
                        long jS = s(t10, j);
                        iA = x5.a(i15 << 3);
                        iB = x5.b(jS);
                        iA3 = iB + iA;
                        iA4 += iA3;
                    }
                    break;
                case 54:
                    if (i(i15, i12, t10)) {
                        long jS2 = s(t10, j);
                        iA = x5.a(i15 << 3);
                        iB = x5.b(jS2);
                        iA3 = iB + iA;
                        iA4 += iA3;
                    }
                    break;
                case 55:
                    if (i(i15, i12, t10)) {
                        int iP = p(t10, j);
                        iA2 = x5.a(i15 << 3);
                        iD = x5.d(iP);
                        iA3 = iD + iA2;
                        iA4 += iA3;
                    }
                    break;
                case 56:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 8, iA4);
                    }
                    break;
                case 57:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 4, iA4);
                    }
                    break;
                case 58:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 1, iA4);
                    }
                    break;
                case 59:
                    if (i(i15, i12, t10)) {
                        Object object2 = unsafe.getObject(t10, j);
                        if (object2 instanceof u5) {
                            int iA7 = x5.a(i15 << 3);
                            int iU3 = ((u5) object2).u();
                            iA4 = androidx.transition.j.d(iU3, iU3, iA7, iA4);
                        } else {
                            iA2 = x5.a(i15 << 3);
                            iD = x5.e((String) object2);
                            iA3 = iD + iA2;
                            iA4 += iA3;
                        }
                    }
                    break;
                case 60:
                    if (i(i15, i12, t10)) {
                        iA3 = u7.A(i15, unsafe.getObject(t10, j), t(i12));
                        iA4 += iA3;
                    }
                    break;
                case 61:
                    if (i(i15, i12, t10)) {
                        u5 u5Var2 = (u5) unsafe.getObject(t10, j);
                        int iA8 = x5.a(i15 << 3);
                        int iU4 = u5Var2.u();
                        iA4 = androidx.transition.j.d(iU4, iU4, iA8, iA4);
                    }
                    break;
                case 62:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(p(t10, j), x5.a(i15 << 3), iA4);
                    }
                    break;
                case 63:
                    if (i(i15, i12, t10)) {
                        int iP2 = p(t10, j);
                        iA2 = x5.a(i15 << 3);
                        iD = x5.d(iP2);
                        iA3 = iD + iA2;
                        iA4 += iA3;
                    }
                    break;
                case 64:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 4, iA4);
                    }
                    break;
                case 65:
                    if (i(i15, i12, t10)) {
                        iA4 = androidx.appcompat.app.t.a(i15 << 3, 8, iA4);
                    }
                    break;
                case 66:
                    if (i(i15, i12, t10)) {
                        int iP3 = p(t10, j);
                        iA4 = androidx.appcompat.app.t.a((iP3 >> 31) ^ (iP3 + iP3), x5.a(i15 << 3), iA4);
                    }
                    break;
                case 67:
                    if (i(i15, i12, t10)) {
                        long jS3 = s(t10, j);
                        iA = x5.a(i15 << 3);
                        iB = x5.b((jS3 >> 63) ^ (jS3 + jS3));
                        iA3 = iB + iA;
                        iA4 += iA3;
                    }
                    break;
                case 68:
                    if (i(i15, i12, t10)) {
                        iA3 = x5.c(i15, (i7) unsafe.getObject(t10, j), t(i12));
                        iA4 += iA3;
                    }
                    break;
            }
            i12 += 3;
            i11 = 1048575;
        }
        f8<?, ?> f8Var = this.j;
        int iA9 = f8Var.a(f8Var.c(t10)) + iA4;
        if (!this.f11068d) {
            return iA9;
        }
        this.f11074k.a(t10);
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:126:0x0339  */
    public final int o(T t10) {
        int iA;
        int iB;
        int iA2;
        int iD;
        int iA3;
        int iA4;
        int iB2;
        int iC;
        Unsafe unsafe = f11064m;
        int i10 = 0;
        int iA5 = 0;
        while (true) {
            int[] iArr = this.f11065a;
            if (i10 >= iArr.length) {
                f8<?, ?> f8Var = this.j;
                return f8Var.a(f8Var.c(t10)) + iA5;
            }
            int iR = r(i10);
            int iQ = q(iR);
            int i11 = iArr[i10];
            long j = iR & 1048575;
            if (iQ >= e6.f10984b.f10988a && iQ <= e6.f10985c.f10988a) {
                int i12 = iArr[i10 + 2];
            }
            switch (iQ) {
                case 0:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 8, iA5);
                    }
                    break;
                case 1:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 4, iA5);
                    }
                    break;
                case 2:
                    if (h(i10, t10)) {
                        long jK = p8.f11111c.k(t10, j);
                        iA = x5.a(i11 << 3);
                        iB = x5.b(jK);
                        iA3 = iB + iA;
                        iA5 += iA3;
                    }
                    break;
                case 3:
                    if (h(i10, t10)) {
                        long jK2 = p8.f11111c.k(t10, j);
                        iA = x5.a(i11 << 3);
                        iB = x5.b(jK2);
                        iA3 = iB + iA;
                        iA5 += iA3;
                    }
                    break;
                case 4:
                    if (h(i10, t10)) {
                        int iJ = p8.f11111c.j(t10, j);
                        iA2 = x5.a(i11 << 3);
                        iD = x5.d(iJ);
                        iA3 = iD + iA2;
                        iA5 += iA3;
                    }
                    break;
                case 5:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 8, iA5);
                    }
                    break;
                case 6:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 4, iA5);
                    }
                    break;
                case 7:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 1, iA5);
                    }
                    break;
                case 8:
                    if (h(i10, t10)) {
                        Object objM = p8.f11111c.m(t10, j);
                        if (objM instanceof u5) {
                            int iA6 = x5.a(i11 << 3);
                            int iU = ((u5) objM).u();
                            iA5 = androidx.transition.j.d(iU, iU, iA6, iA5);
                        } else {
                            iA2 = x5.a(i11 << 3);
                            iD = x5.e((String) objM);
                            iA3 = iD + iA2;
                            iA5 += iA3;
                        }
                    }
                    break;
                case 9:
                    if (h(i10, t10)) {
                        iA3 = u7.A(i11, p8.f11111c.m(t10, j), t(i10));
                        iA5 += iA3;
                    }
                    break;
                case 10:
                    if (h(i10, t10)) {
                        u5 u5Var = (u5) p8.f11111c.m(t10, j);
                        int iA7 = x5.a(i11 << 3);
                        int iU2 = u5Var.u();
                        iA5 = androidx.transition.j.d(iU2, iU2, iA7, iA5);
                    }
                    break;
                case 11:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(p8.f11111c.j(t10, j), x5.a(i11 << 3), iA5);
                    }
                    break;
                case 12:
                    if (h(i10, t10)) {
                        int iJ2 = p8.f11111c.j(t10, j);
                        iA2 = x5.a(i11 << 3);
                        iD = x5.d(iJ2);
                        iA3 = iD + iA2;
                        iA5 += iA3;
                    }
                    break;
                case 13:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 4, iA5);
                    }
                    break;
                case 14:
                    if (h(i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 8, iA5);
                    }
                    break;
                case 15:
                    if (h(i10, t10)) {
                        int iJ3 = p8.f11111c.j(t10, j);
                        iA5 = androidx.appcompat.app.t.a((iJ3 >> 31) ^ (iJ3 + iJ3), x5.a(i11 << 3), iA5);
                    }
                    break;
                case 16:
                    if (h(i10, t10)) {
                        long jK3 = p8.f11111c.k(t10, j);
                        iA4 = x5.a(i11 << 3);
                        iB2 = x5.b((jK3 + jK3) ^ (jK3 >> 63));
                        iA5 += iB2 + iA4;
                    }
                    break;
                case 17:
                    if (h(i10, t10)) {
                        iA3 = x5.c(i11, (i7) p8.f11111c.m(t10, j), t(i10));
                        iA5 += iA3;
                    }
                    break;
                case 18:
                    iA3 = u7.w(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 19:
                    iA3 = u7.u(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 20:
                    List list = (List) p8.f11111c.m(t10, j);
                    Class<?> cls = u7.f11202a;
                    if (list.size() == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, list.size(), u7.z(list));
                    }
                    iA5 += iA3;
                    break;
                case 21:
                    List list2 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls2 = u7.f11202a;
                    int size = list2.size();
                    if (size == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, size, u7.G(list2));
                    }
                    iA5 += iA3;
                    break;
                case 22:
                    List list3 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls3 = u7.f11202a;
                    int size2 = list3.size();
                    if (size2 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, size2, u7.y(list3));
                    }
                    iA5 += iA3;
                    break;
                case 23:
                    iA3 = u7.w(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 24:
                    iA3 = u7.u(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 25:
                    List list4 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls4 = u7.f11202a;
                    int size3 = list4.size();
                    iA5 += size3 == 0 ? 0 : (x5.a(i11 << 3) + 1) * size3;
                    break;
                case 26:
                    iA3 = u7.E(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 27:
                    iA3 = u7.B(i11, (List) p8.f11111c.m(t10, j), t(i10));
                    iA5 += iA3;
                    break;
                case 28:
                    iA3 = u7.s(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 29:
                    List list5 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls5 = u7.f11202a;
                    int size4 = list5.size();
                    if (size4 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, size4, u7.F(list5));
                    }
                    iA5 += iA3;
                    break;
                case 30:
                    List list6 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls6 = u7.f11202a;
                    int size5 = list6.size();
                    if (size5 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, size5, u7.t(list6));
                    }
                    iA5 += iA3;
                    break;
                case 31:
                    iA3 = u7.u(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 32:
                    iA3 = u7.w(i11, (List) p8.f11111c.m(t10, j));
                    iA5 += iA3;
                    break;
                case 33:
                    List list7 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls7 = u7.f11202a;
                    int size6 = list7.size();
                    if (size6 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, size6, u7.C(list7));
                    }
                    iA5 += iA3;
                    break;
                case 34:
                    List list8 = (List) p8.f11111c.m(t10, j);
                    Class<?> cls8 = u7.f11202a;
                    int size7 = list8.size();
                    if (size7 == 0) {
                        iA3 = 0;
                    } else {
                        iA3 = a3.c.a(i11, size7, u7.D(list8));
                    }
                    iA5 += iA3;
                    break;
                case 35:
                    int iX = u7.x((List) unsafe.getObject(t10, j));
                    if (iX > 0) {
                        iA5 = androidx.transition.j.d(iX, x5.f(i11), iX, iA5);
                    }
                    break;
                case 36:
                    int iV = u7.v((List) unsafe.getObject(t10, j));
                    if (iV > 0) {
                        iA5 = androidx.transition.j.d(iV, x5.f(i11), iV, iA5);
                    }
                    break;
                case 37:
                    int iZ = u7.z((List) unsafe.getObject(t10, j));
                    if (iZ > 0) {
                        iA5 = androidx.transition.j.d(iZ, x5.f(i11), iZ, iA5);
                    }
                    break;
                case 38:
                    int iG = u7.G((List) unsafe.getObject(t10, j));
                    if (iG > 0) {
                        iA5 = androidx.transition.j.d(iG, x5.f(i11), iG, iA5);
                    }
                    break;
                case 39:
                    int iY = u7.y((List) unsafe.getObject(t10, j));
                    if (iY > 0) {
                        iA5 = androidx.transition.j.d(iY, x5.f(i11), iY, iA5);
                    }
                    break;
                case 40:
                    int iX2 = u7.x((List) unsafe.getObject(t10, j));
                    if (iX2 > 0) {
                        iA5 = androidx.transition.j.d(iX2, x5.f(i11), iX2, iA5);
                    }
                    break;
                case 41:
                    int iV2 = u7.v((List) unsafe.getObject(t10, j));
                    if (iV2 > 0) {
                        iA5 = androidx.transition.j.d(iV2, x5.f(i11), iV2, iA5);
                    }
                    break;
                case 42:
                    List list9 = (List) unsafe.getObject(t10, j);
                    Class<?> cls9 = u7.f11202a;
                    int size8 = list9.size();
                    if (size8 > 0) {
                        iA5 = androidx.transition.j.d(size8, x5.f(i11), size8, iA5);
                    }
                    break;
                case 43:
                    int iF = u7.F((List) unsafe.getObject(t10, j));
                    if (iF > 0) {
                        iA5 = androidx.transition.j.d(iF, x5.f(i11), iF, iA5);
                    }
                    break;
                case 44:
                    int iT = u7.t((List) unsafe.getObject(t10, j));
                    if (iT > 0) {
                        iA5 = androidx.transition.j.d(iT, x5.f(i11), iT, iA5);
                    }
                    break;
                case 45:
                    int iV3 = u7.v((List) unsafe.getObject(t10, j));
                    if (iV3 > 0) {
                        iA5 = androidx.transition.j.d(iV3, x5.f(i11), iV3, iA5);
                    }
                    break;
                case 46:
                    int iX3 = u7.x((List) unsafe.getObject(t10, j));
                    if (iX3 > 0) {
                        iA5 = androidx.transition.j.d(iX3, x5.f(i11), iX3, iA5);
                    }
                    break;
                case 47:
                    int iC2 = u7.C((List) unsafe.getObject(t10, j));
                    if (iC2 > 0) {
                        iA5 = androidx.transition.j.d(iC2, x5.f(i11), iC2, iA5);
                    }
                    break;
                case 48:
                    int iD2 = u7.D((List) unsafe.getObject(t10, j));
                    if (iD2 > 0) {
                        iA5 = androidx.transition.j.d(iD2, x5.f(i11), iD2, iA5);
                    }
                    break;
                case 49:
                    List list10 = (List) p8.f11111c.m(t10, j);
                    t7 t7VarT = t(i10);
                    Class<?> cls10 = u7.f11202a;
                    int size9 = list10.size();
                    if (size9 != 0) {
                        iC = 0;
                        for (int i13 = 0; i13 < size9; i13++) {
                            iC += x5.c(i11, (i7) list10.get(i13), t7VarT);
                        }
                    } else {
                        iC = 0;
                    }
                    iA5 += iC;
                    break;
                case 50:
                    int i14 = i10 / 3;
                    d7.a(p8.f11111c.m(t10, j), this.f11066b[i14 + i14]);
                    break;
                case 51:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 8, iA5);
                    }
                    break;
                case 52:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 4, iA5);
                    }
                    break;
                case 53:
                    if (i(i11, i10, t10)) {
                        long jS = s(t10, j);
                        iA = x5.a(i11 << 3);
                        iB = x5.b(jS);
                        iA3 = iB + iA;
                        iA5 += iA3;
                    }
                    break;
                case 54:
                    if (i(i11, i10, t10)) {
                        long jS2 = s(t10, j);
                        iA = x5.a(i11 << 3);
                        iB = x5.b(jS2);
                        iA3 = iB + iA;
                        iA5 += iA3;
                    }
                    break;
                case 55:
                    if (i(i11, i10, t10)) {
                        int iP = p(t10, j);
                        iA2 = x5.a(i11 << 3);
                        iD = x5.d(iP);
                        iA3 = iD + iA2;
                        iA5 += iA3;
                    }
                    break;
                case 56:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 8, iA5);
                    }
                    break;
                case 57:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 4, iA5);
                    }
                    break;
                case 58:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 1, iA5);
                    }
                    break;
                case 59:
                    if (i(i11, i10, t10)) {
                        Object objM2 = p8.f11111c.m(t10, j);
                        if (objM2 instanceof u5) {
                            int iA8 = x5.a(i11 << 3);
                            int iU3 = ((u5) objM2).u();
                            iA5 = androidx.transition.j.d(iU3, iU3, iA8, iA5);
                        } else {
                            iA2 = x5.a(i11 << 3);
                            iD = x5.e((String) objM2);
                            iA3 = iD + iA2;
                            iA5 += iA3;
                        }
                    }
                    break;
                case 60:
                    if (i(i11, i10, t10)) {
                        iA3 = u7.A(i11, p8.f11111c.m(t10, j), t(i10));
                        iA5 += iA3;
                    }
                    break;
                case 61:
                    if (i(i11, i10, t10)) {
                        u5 u5Var2 = (u5) p8.f11111c.m(t10, j);
                        int iA9 = x5.a(i11 << 3);
                        int iU4 = u5Var2.u();
                        iA5 = androidx.transition.j.d(iU4, iU4, iA9, iA5);
                    }
                    break;
                case 62:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(p(t10, j), x5.a(i11 << 3), iA5);
                    }
                    break;
                case 63:
                    if (i(i11, i10, t10)) {
                        int iP2 = p(t10, j);
                        iA2 = x5.a(i11 << 3);
                        iD = x5.d(iP2);
                        iA3 = iD + iA2;
                        iA5 += iA3;
                    }
                    break;
                case 64:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 4, iA5);
                    }
                    break;
                case 65:
                    if (i(i11, i10, t10)) {
                        iA5 = androidx.appcompat.app.t.a(i11 << 3, 8, iA5);
                    }
                    break;
                case 66:
                    if (i(i11, i10, t10)) {
                        int iP3 = p(t10, j);
                        iA5 = androidx.appcompat.app.t.a((iP3 >> 31) ^ (iP3 + iP3), x5.a(i11 << 3), iA5);
                    }
                    break;
                case 67:
                    if (i(i11, i10, t10)) {
                        long jS3 = s(t10, j);
                        iA4 = x5.a(i11 << 3);
                        iB2 = x5.b((jS3 + jS3) ^ (jS3 >> 63));
                        iA5 += iB2 + iA4;
                    }
                    break;
                case 68:
                    if (i(i11, i10, t10)) {
                        iA3 = x5.c(i11, (i7) p8.f11111c.m(t10, j), t(i10));
                        iA5 += iA3;
                    }
                    break;
            }
            i10 += 3;
        }
    }

    public final int r(int i10) {
        return this.f11065a[i10 + 1];
    }

    public final t7 t(int i10) {
        int i11 = i10 / 3;
        int i12 = i11 + i11;
        Object[] objArr = this.f11066b;
        t7 t7Var = (t7) objArr[i12];
        if (t7Var != null) {
            return t7Var;
        }
        t7 t7VarA = q7.f11139c.a((Class) objArr[i12 + 1]);
        objArr[i12] = t7VarA;
        return t7VarA;
    }

    public final void v(int i10, Object obj, Object obj2) {
        long jR = r(i10) & 1048575;
        if (h(i10, obj2)) {
            o8 o8Var = p8.f11111c;
            Object objM = o8Var.m(obj, jR);
            Object objM2 = o8Var.m(obj2, jR);
            if (objM != null && objM2 != null) {
                p8.h(jR, obj, p6.b(objM, objM2));
                x(i10, obj);
            } else if (objM2 != null) {
                p8.h(jR, obj, objM2);
                x(i10, obj);
            }
        }
    }

    public final void w(int i10, Object obj, Object obj2) {
        int iR = r(i10);
        int[] iArr = this.f11065a;
        int i11 = iArr[i10];
        long j = iR & 1048575;
        if (i(i11, i10, obj2)) {
            Object objM = i(i11, i10, obj) ? p8.f11111c.m(obj, j) : null;
            Object objM2 = p8.f11111c.m(obj2, j);
            if (objM != null && objM2 != null) {
                p8.h(j, obj, p6.b(objM, objM2));
                p8.g(obj, iArr[i10 + 2] & 1048575, i11);
            } else if (objM2 != null) {
                p8.h(j, obj, objM2);
                p8.g(obj, iArr[i10 + 2] & 1048575, i11);
            }
        }
    }

    public final void x(int i10, Object obj) {
        int i11 = this.f11065a[i10 + 2];
        long j = 1048575 & i11;
        if (j == 1048575) {
            return;
        }
        p8.g(obj, j, (1 << (i11 >>> 20)) | p8.f11111c.j(obj, j));
    }

    public final boolean y(i6 i6Var, i6 i6Var2, int i10) {
        return h(i10, i6Var) == h(i10, i6Var2);
    }
}
