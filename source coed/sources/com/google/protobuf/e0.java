package com.google.protobuf;

import java.io.IOException;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.iq80.snappy.SnappyFramed;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements r0 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int[] f12485q = new int[0];

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final Unsafe f12486r = x0.l();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f12487a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f12488b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12489c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f12490d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MessageLite f12491e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f12492f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f12493g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f12494h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int[] f12495i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f12496k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final g0 f12497l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final v f12498m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final v0<?, ?> f12499n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j<?> f12500o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final y f12501p;

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f12502a;

        static {
            int[] iArr = new int[WireFormat.FieldType.values().length];
            f12502a = iArr;
            try {
                iArr[WireFormat.FieldType.BOOL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f12502a[WireFormat.FieldType.BYTES.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f12502a[WireFormat.FieldType.DOUBLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f12502a[WireFormat.FieldType.FIXED32.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f12502a[WireFormat.FieldType.SFIXED32.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f12502a[WireFormat.FieldType.FIXED64.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f12502a[WireFormat.FieldType.SFIXED64.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f12502a[WireFormat.FieldType.FLOAT.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f12502a[WireFormat.FieldType.ENUM.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f12502a[WireFormat.FieldType.INT32.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f12502a[WireFormat.FieldType.UINT32.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f12502a[WireFormat.FieldType.INT64.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f12502a[WireFormat.FieldType.UINT64.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f12502a[WireFormat.FieldType.MESSAGE.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f12502a[WireFormat.FieldType.SINT32.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                f12502a[WireFormat.FieldType.SINT64.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                f12502a[WireFormat.FieldType.STRING.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
        }
    }

    public e0(int[] iArr, Object[] objArr, int i10, int i11, MessageLite messageLite, boolean z10, int[] iArr2, int i12, int i13, g0 g0Var, v vVar, v0 v0Var, j jVar, y yVar) {
        this.f12487a = iArr;
        this.f12488b = objArr;
        this.f12489c = i10;
        this.f12490d = i11;
        this.f12493g = messageLite instanceof GeneratedMessageLite;
        this.f12492f = jVar != null && jVar.e(messageLite);
        this.f12494h = z10;
        this.f12495i = iArr2;
        this.j = i12;
        this.f12496k = i13;
        this.f12497l = g0Var;
        this.f12498m = vVar;
        this.f12499n = v0Var;
        this.f12500o = jVar;
        this.f12491e = messageLite;
        this.f12501p = yVar;
    }

    /* JADX WARN: Code duplicated, block: B:67:0x0125  */
    /* JADX WARN: Code duplicated, block: B:69:0x012f  */
    /* JADX WARN: Code duplicated, block: B:71:0x0138 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:72:0x013a  */
    /* JADX WARN: Code duplicated, block: B:73:0x013f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:74:0x0141  */
    /* JADX WARN: Code duplicated, block: B:75:0x014e  */
    /* JADX WARN: Code duplicated, block: B:77:0x0154  */
    /* JADX WARN: Code duplicated, block: B:85:0x016c  */
    /* JADX WARN: Code duplicated, block: B:86:0x0177  */
    public static e0 A(b0 b0Var, g0 g0Var, v vVar, v0 v0Var, j jVar, y yVar) {
        int i10;
        int i11;
        int i12;
        int iN;
        int iNumberOfTrailingZeros;
        Class<?> type;
        Object obj;
        int i13;
        if (b0Var instanceof o0) {
            return B((o0) b0Var, g0Var, vVar, v0Var, jVar, yVar);
        }
        StructuralMessageInfo structuralMessageInfo = (StructuralMessageInfo) b0Var;
        FieldInfo[] fieldInfoArr = structuralMessageInfo.f12454d;
        if (fieldInfoArr.length == 0) {
            i10 = 0;
            i11 = 0;
        } else {
            i10 = fieldInfoArr[0].f12392c;
            i11 = fieldInfoArr[fieldInfoArr.length - 1].f12392c;
        }
        int length = fieldInfoArr.length;
        int[] iArr = new int[length * 3];
        Object[] objArr = new Object[length * 2];
        int i14 = 0;
        int i15 = 0;
        for (FieldInfo fieldInfo : fieldInfoArr) {
            FieldType fieldType = fieldInfo.f12391b;
            if (fieldType == FieldType.MAP) {
                i14++;
            } else if (fieldType.id() >= 18 && fieldInfo.f12391b.id() <= 49) {
                i15++;
            }
        }
        int[] iArr2 = i14 > 0 ? new int[i14] : null;
        int[] iArr3 = i15 > 0 ? new int[i15] : null;
        int[] iArr4 = structuralMessageInfo.f12453c;
        int[] iArr5 = f12485q;
        if (iArr4 == null) {
            iArr4 = iArr5;
        }
        int i16 = 0;
        int i17 = 0;
        int i18 = 0;
        int i19 = 0;
        int i20 = 0;
        while (i17 < fieldInfoArr.length) {
            FieldInfo fieldInfo2 = fieldInfoArr[i17];
            int i21 = fieldInfo2.f12392c;
            java.lang.reflect.Field field = fieldInfo2.f12390a;
            FieldInfo[] fieldInfoArr2 = fieldInfoArr;
            FieldType fieldType2 = fieldInfo2.f12391b;
            int i22 = i10;
            Internal.EnumVerifier enumVerifier = fieldInfo2.j;
            x0.e eVar = x0.f12606c;
            int i23 = i11;
            Object[] objArr2 = objArr;
            int iN2 = (int) eVar.n(field);
            int iId = fieldType2.id();
            if (fieldType2.isList() || fieldType2.isMap()) {
                i12 = iId;
                iN2 = iN2;
                java.lang.reflect.Field field2 = fieldInfo2.f12397h;
                if (field2 == null) {
                    iNumberOfTrailingZeros = 0;
                    iN = 0;
                } else {
                    iN = (int) eVar.n(field2);
                    iNumberOfTrailingZeros = 0;
                }
            } else {
                i12 = iId;
                java.lang.reflect.Field field3 = fieldInfo2.f12393d;
                int iN3 = field3 == null ? 1048575 : (int) eVar.n(field3);
                iNumberOfTrailingZeros = Integer.numberOfTrailingZeros(fieldInfo2.f12394e);
                iN = iN3;
            }
            iArr[i18] = fieldInfo2.f12392c;
            iArr[i18 + 1] = (fieldInfo2.f12396g ? 536870912 : 0) | (fieldInfo2.f12395f ? 268435456 : 0) | (i12 << 20) | iN2;
            iArr[i18 + 2] = (iNumberOfTrailingZeros << 20) | iN;
            int i24 = FieldInfo.a.f12399a[fieldType2.ordinal()];
            if (i24 == 1 || i24 == 2) {
                type = field != null ? field.getType() : null;
                obj = fieldInfo2.f12398i;
                if (obj != null) {
                    i13 = (i18 / 3) * 2;
                    objArr2[i13] = obj;
                    if (type != null) {
                        objArr2[i13 + 1] = type;
                    } else if (enumVerifier != null) {
                        objArr2[i13 + 1] = enumVerifier;
                    }
                } else if (type != null) {
                    objArr2[((i18 / 3) * 2) + 1] = type;
                } else if (enumVerifier != null) {
                    objArr2[((i18 / 3) * 2) + 1] = enumVerifier;
                }
                if (i16 < iArr4.length && iArr4[i16] == i21) {
                    iArr4[i16] = i18;
                    i16++;
                }
                if (fieldType2 == FieldType.MAP) {
                    iArr2[i19] = i18;
                    i19++;
                } else if (fieldType2.id() >= 18 && fieldType2.id() <= 49) {
                    iArr3[i20] = (int) eVar.n(field);
                    i20++;
                }
                i17++;
                i18 += 3;
                fieldInfoArr = fieldInfoArr2;
                i10 = i22;
                i11 = i23;
                objArr = objArr2;
            } else if (i24 != 3) {
            }
            obj = fieldInfo2.f12398i;
            if (obj != null) {
                i13 = (i18 / 3) * 2;
                objArr2[i13] = obj;
                if (type != null) {
                    objArr2[i13 + 1] = type;
                } else if (enumVerifier != null) {
                    objArr2[i13 + 1] = enumVerifier;
                }
            } else if (type != null) {
                objArr2[((i18 / 3) * 2) + 1] = type;
            } else if (enumVerifier != null) {
                objArr2[((i18 / 3) * 2) + 1] = enumVerifier;
            }
            if (i16 < iArr4.length) {
                iArr4[i16] = i18;
                i16++;
            }
            if (fieldType2 == FieldType.MAP) {
                iArr2[i19] = i18;
                i19++;
            } else if (fieldType2.id() >= 18) {
                iArr3[i20] = (int) eVar.n(field);
                i20++;
            }
            i17++;
            i18 += 3;
            fieldInfoArr = fieldInfoArr2;
            i10 = i22;
            i11 = i23;
            objArr = objArr2;
        }
        int i25 = i10;
        int i26 = i11;
        Object[] objArr3 = objArr;
        if (iArr2 == null) {
            iArr2 = iArr5;
        }
        if (iArr3 == null) {
            iArr3 = iArr5;
        }
        int[] iArr6 = new int[iArr4.length + iArr2.length + iArr3.length];
        System.arraycopy(iArr4, 0, iArr6, 0, iArr4.length);
        System.arraycopy(iArr2, 0, iArr6, iArr4.length, iArr2.length);
        System.arraycopy(iArr3, 0, iArr6, iArr4.length + iArr2.length, iArr3.length);
        return new e0(iArr, objArr3, i25, i26, structuralMessageInfo.f12455e, true, iArr6, iArr4.length, iArr4.length + iArr2.length, g0Var, vVar, v0Var, jVar, yVar);
    }

    /* JADX WARN: Code duplicated, block: B:121:0x025e  */
    /* JADX WARN: Code duplicated, block: B:123:0x0262  */
    /* JADX WARN: Code duplicated, block: B:126:0x027c  */
    /* JADX WARN: Code duplicated, block: B:128:0x0281  */
    /* JADX WARN: Code duplicated, block: B:165:0x033c  */
    /* JADX WARN: Code duplicated, block: B:181:0x038a  */
    /* JADX WARN: Code duplicated, block: B:184:0x0398  */
    public static <T> e0<T> B(o0 o0Var, g0 g0Var, v vVar, v0<?, ?> v0Var, j<?> jVar, y yVar) {
        int i10;
        int iCharAt;
        int i11;
        int i12;
        int i13;
        int i14;
        int[] iArr;
        int i15;
        int i16;
        int i17;
        char cCharAt;
        int i18;
        char cCharAt2;
        int i19;
        char cCharAt3;
        int i20;
        char cCharAt4;
        int i21;
        char cCharAt5;
        int i22;
        char cCharAt6;
        int i23;
        char cCharAt7;
        int i24;
        char cCharAt8;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int iObjectFieldOffset;
        int i30;
        int i31;
        int iObjectFieldOffset2;
        java.lang.reflect.Field fieldN;
        char cCharAt9;
        int i32;
        int i33;
        int i34;
        Object obj;
        java.lang.reflect.Field fieldN2;
        int i35;
        Object obj2;
        java.lang.reflect.Field fieldN3;
        int i36;
        char cCharAt10;
        int i37;
        char cCharAt11;
        int i38;
        char cCharAt12;
        int i39;
        char cCharAt13;
        String str = o0Var.f12539b;
        int length = str.length();
        char c10 = 55296;
        if (str.charAt(0) >= 55296) {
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
                i39 = i41 + 1;
                cCharAt13 = str.charAt(i41);
                if (cCharAt13 < 55296) {
                    break;
                }
                i42 |= (cCharAt13 & 8191) << i43;
                i43 += 13;
                i41 = i39;
            }
            iCharAt2 = i42 | (cCharAt13 << i43);
            i41 = i39;
        }
        if (iCharAt2 == 0) {
            iArr = f12485q;
            i15 = 0;
            i12 = 0;
            i14 = 0;
            iCharAt = 0;
            i11 = 0;
            i13 = 0;
            i16 = 0;
        } else {
            int i44 = i41 + 1;
            int iCharAt3 = str.charAt(i41);
            if (iCharAt3 >= 55296) {
                int i45 = iCharAt3 & 8191;
                int i46 = 13;
                while (true) {
                    i24 = i44 + 1;
                    cCharAt8 = str.charAt(i44);
                    if (cCharAt8 < 55296) {
                        break;
                    }
                    i45 |= (cCharAt8 & 8191) << i46;
                    i46 += 13;
                    i44 = i24;
                }
                iCharAt3 = i45 | (cCharAt8 << i46);
                i44 = i24;
            }
            int i47 = i44 + 1;
            int iCharAt4 = str.charAt(i44);
            if (iCharAt4 >= 55296) {
                int i48 = iCharAt4 & 8191;
                int i49 = 13;
                while (true) {
                    i23 = i47 + 1;
                    cCharAt7 = str.charAt(i47);
                    if (cCharAt7 < 55296) {
                        break;
                    }
                    i48 |= (cCharAt7 & 8191) << i49;
                    i49 += 13;
                    i47 = i23;
                }
                iCharAt4 = i48 | (cCharAt7 << i49);
                i47 = i23;
            }
            int i50 = i47 + 1;
            int iCharAt5 = str.charAt(i47);
            if (iCharAt5 >= 55296) {
                int i51 = iCharAt5 & 8191;
                int i52 = 13;
                while (true) {
                    i22 = i50 + 1;
                    cCharAt6 = str.charAt(i50);
                    if (cCharAt6 < 55296) {
                        break;
                    }
                    i51 |= (cCharAt6 & 8191) << i52;
                    i52 += 13;
                    i50 = i22;
                }
                iCharAt5 = i51 | (cCharAt6 << i52);
                i50 = i22;
            }
            int i53 = i50 + 1;
            int iCharAt6 = str.charAt(i50);
            if (iCharAt6 >= 55296) {
                int i54 = iCharAt6 & 8191;
                int i55 = 13;
                while (true) {
                    i21 = i53 + 1;
                    cCharAt5 = str.charAt(i53);
                    if (cCharAt5 < 55296) {
                        break;
                    }
                    i54 |= (cCharAt5 & 8191) << i55;
                    i55 += 13;
                    i53 = i21;
                }
                iCharAt6 = i54 | (cCharAt5 << i55);
                i53 = i21;
            }
            int i56 = i53 + 1;
            iCharAt = str.charAt(i53);
            if (iCharAt >= 55296) {
                int i57 = iCharAt & 8191;
                int i58 = 13;
                while (true) {
                    i20 = i56 + 1;
                    cCharAt4 = str.charAt(i56);
                    if (cCharAt4 < 55296) {
                        break;
                    }
                    i57 |= (cCharAt4 & 8191) << i58;
                    i58 += 13;
                    i56 = i20;
                }
                iCharAt = i57 | (cCharAt4 << i58);
                i56 = i20;
            }
            int i59 = i56 + 1;
            int iCharAt7 = str.charAt(i56);
            if (iCharAt7 >= 55296) {
                int i60 = iCharAt7 & 8191;
                int i61 = 13;
                while (true) {
                    i19 = i59 + 1;
                    cCharAt3 = str.charAt(i59);
                    if (cCharAt3 < 55296) {
                        break;
                    }
                    i60 |= (cCharAt3 & 8191) << i61;
                    i61 += 13;
                    i59 = i19;
                }
                iCharAt7 = i60 | (cCharAt3 << i61);
                i59 = i19;
            }
            int i62 = i59 + 1;
            int iCharAt8 = str.charAt(i59);
            if (iCharAt8 >= 55296) {
                int i63 = iCharAt8 & 8191;
                int i64 = 13;
                while (true) {
                    i18 = i62 + 1;
                    cCharAt2 = str.charAt(i62);
                    if (cCharAt2 < 55296) {
                        break;
                    }
                    i63 |= (cCharAt2 & 8191) << i64;
                    i64 += 13;
                    i62 = i18;
                }
                iCharAt8 = i63 | (cCharAt2 << i64);
                i62 = i18;
            }
            int i65 = i62 + 1;
            int iCharAt9 = str.charAt(i62);
            if (iCharAt9 >= 55296) {
                int i66 = iCharAt9 & 8191;
                int i67 = 13;
                while (true) {
                    i17 = i65 + 1;
                    cCharAt = str.charAt(i65);
                    if (cCharAt < 55296) {
                        break;
                    }
                    i66 |= (cCharAt & 8191) << i67;
                    i67 += 13;
                    i65 = i17;
                }
                iCharAt9 = i66 | (cCharAt << i67);
                i65 = i17;
            }
            int[] iArr2 = new int[iCharAt9 + iCharAt7 + iCharAt8];
            int i68 = (iCharAt3 * 2) + iCharAt4;
            int i69 = iCharAt7;
            i11 = iCharAt5;
            i12 = i69;
            i13 = iCharAt6;
            i14 = i68;
            iArr = iArr2;
            i15 = iCharAt3;
            i16 = iCharAt9;
            i41 = i65;
        }
        Unsafe unsafe = f12486r;
        Object[] objArr = o0Var.f12540c;
        Class<?> cls = o0Var.f12538a.getClass();
        int[] iArr3 = new int[iCharAt * 3];
        Object[] objArr2 = new Object[iCharAt * 2];
        int i70 = i16 + i12;
        int i71 = i70;
        int i72 = i16;
        int i73 = 0;
        int i74 = 0;
        while (i41 < length) {
            int i75 = i41 + 1;
            int iCharAt10 = str.charAt(i41);
            if (iCharAt10 >= c10) {
                int i76 = iCharAt10 & 8191;
                int i77 = i75;
                int i78 = 13;
                while (true) {
                    i38 = i77 + 1;
                    cCharAt12 = str.charAt(i77);
                    if (cCharAt12 < c10) {
                        break;
                    }
                    i76 |= (cCharAt12 & 8191) << i78;
                    i78 += 13;
                    i77 = i38;
                }
                iCharAt10 = i76 | (cCharAt12 << i78);
                i25 = i38;
            } else {
                i25 = i75;
            }
            int i79 = i25 + 1;
            int iCharAt11 = str.charAt(i25);
            if (iCharAt11 >= c10) {
                int i80 = iCharAt11 & 8191;
                int i81 = i79;
                int i82 = 13;
                while (true) {
                    i37 = i81 + 1;
                    cCharAt11 = str.charAt(i81);
                    i26 = length;
                    if (cCharAt11 < 55296) {
                        break;
                    }
                    i80 |= (cCharAt11 & 8191) << i82;
                    i82 += 13;
                    i81 = i37;
                    length = i26;
                }
                iCharAt11 = i80 | (cCharAt11 << i82);
                i27 = i37;
            } else {
                i26 = length;
                i27 = i79;
            }
            int i83 = iCharAt11 & SnappyFramed.STREAM_IDENTIFIER_FLAG;
            int i84 = iCharAt10;
            if ((iCharAt11 & 1024) != 0) {
                iArr[i73] = i74;
                i73++;
            }
            int[] iArr4 = iArr3;
            if (i83 >= 51) {
                int i85 = i27 + 1;
                int iCharAt12 = str.charAt(i27);
                char c11 = 55296;
                if (iCharAt12 >= 55296) {
                    int i86 = iCharAt12 & 8191;
                    int i87 = 13;
                    while (true) {
                        i36 = i85 + 1;
                        cCharAt10 = str.charAt(i85);
                        if (cCharAt10 < c11) {
                            break;
                        }
                        i86 |= (cCharAt10 & 8191) << i87;
                        i87 += 13;
                        i85 = i36;
                        c11 = 55296;
                    }
                    iCharAt12 = i86 | (cCharAt10 << i87);
                    i85 = i36;
                }
                int i88 = i83 - 51;
                int i89 = iCharAt12;
                if (i88 == 9 || i88 == 17) {
                    i33 = i14 + 1;
                    objArr2[((i74 / 3) * 2) + 1] = objArr[i14];
                } else {
                    if (i88 == 12 && (o0Var.getSyntax().equals(ProtoSyntax.PROTO2) || (iCharAt11 & 2048) != 0)) {
                        i33 = i14 + 1;
                        objArr2[((i74 / 3) * 2) + 1] = objArr[i14];
                    }
                    i34 = i89 * 2;
                    obj = objArr[i34];
                    if (obj instanceof java.lang.reflect.Field) {
                        fieldN2 = (java.lang.reflect.Field) obj;
                    } else {
                        fieldN2 = N(cls, (String) obj);
                        objArr[i34] = fieldN2;
                    }
                    int i90 = i85;
                    int iObjectFieldOffset3 = (int) unsafe.objectFieldOffset(fieldN2);
                    i35 = i34 + 1;
                    obj2 = objArr[i35];
                    if (obj2 instanceof java.lang.reflect.Field) {
                        fieldN3 = (java.lang.reflect.Field) obj2;
                    } else {
                        fieldN3 = N(cls, (String) obj2);
                        objArr[i35] = fieldN3;
                    }
                    iObjectFieldOffset2 = (int) unsafe.objectFieldOffset(fieldN3);
                    i41 = i90;
                    iObjectFieldOffset = iObjectFieldOffset3;
                    i28 = i15;
                    i29 = i14;
                    str = str;
                    i31 = 0;
                }
                i14 = i33;
                i34 = i89 * 2;
                obj = objArr[i34];
                if (obj instanceof java.lang.reflect.Field) {
                    fieldN2 = (java.lang.reflect.Field) obj;
                } else {
                    fieldN2 = N(cls, (String) obj);
                    objArr[i34] = fieldN2;
                }
                int i91 = i85;
                int iObjectFieldOffset4 = (int) unsafe.objectFieldOffset(fieldN2);
                i35 = i34 + 1;
                obj2 = objArr[i35];
                if (obj2 instanceof java.lang.reflect.Field) {
                    fieldN3 = (java.lang.reflect.Field) obj2;
                } else {
                    fieldN3 = N(cls, (String) obj2);
                    objArr[i35] = fieldN3;
                }
                iObjectFieldOffset2 = (int) unsafe.objectFieldOffset(fieldN3);
                i41 = i91;
                iObjectFieldOffset = iObjectFieldOffset4;
                i28 = i15;
                i29 = i14;
                str = str;
                i31 = 0;
            } else {
                int i92 = i14 + 1;
                java.lang.reflect.Field fieldN4 = N(cls, (String) objArr[i14]);
                if (i83 == 9 || i83 == 17) {
                    i28 = i15;
                    objArr2[((i74 / 3) * 2) + 1] = fieldN4.getType();
                } else {
                    if (i83 == 27 || i83 == 49) {
                        i28 = i15;
                        i32 = i14 + 2;
                        objArr2[((i74 / 3) * 2) + 1] = objArr[i92];
                    } else if (i83 == 12 || i83 == 30 || i83 == 44) {
                        i28 = i15;
                        if (o0Var.getSyntax() == ProtoSyntax.PROTO2 || (iCharAt11 & 2048) != 0) {
                            i32 = i14 + 2;
                            objArr2[((i74 / 3) * 2) + 1] = objArr[i92];
                        }
                        iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldN4);
                        if ((iCharAt11 & 4096) != 0 || i83 > 17) {
                            i30 = i27;
                            i31 = 0;
                            iObjectFieldOffset2 = 1048575;
                        } else {
                            int i93 = i27 + 1;
                            int iCharAt13 = str.charAt(i27);
                            if (iCharAt13 >= 55296) {
                                int i94 = iCharAt13 & 8191;
                                int i95 = 13;
                                while (true) {
                                    i30 = i93 + 1;
                                    cCharAt9 = str.charAt(i93);
                                    if (cCharAt9 < 55296) {
                                        break;
                                    }
                                    i94 |= (cCharAt9 & 8191) << i95;
                                    i95 += 13;
                                    i93 = i30;
                                }
                                iCharAt13 = i94 | (cCharAt9 << i95);
                            } else {
                                i30 = i93;
                            }
                            int i96 = (iCharAt13 / 32) + (i28 * 2);
                            Object obj3 = objArr[i96];
                            if (obj3 instanceof java.lang.reflect.Field) {
                                fieldN = (java.lang.reflect.Field) obj3;
                            } else {
                                fieldN = N(cls, (String) obj3);
                                objArr[i96] = fieldN;
                            }
                            int i97 = iCharAt13;
                            iObjectFieldOffset2 = (int) unsafe.objectFieldOffset(fieldN);
                            i31 = i97 % 32;
                        }
                        if (i83 >= 18 && i83 <= 49) {
                            iArr[i71] = iObjectFieldOffset;
                            i71++;
                        }
                        i41 = i30;
                    } else {
                        if (i83 == 50) {
                            int i98 = i72 + 1;
                            iArr[i72] = i74;
                            int i99 = (i74 / 3) * 2;
                            int i100 = i14 + 2;
                            objArr2[i99] = objArr[i92];
                            if ((iCharAt11 & 2048) != 0) {
                                objArr2[i99 + 1] = objArr[i100];
                                i28 = i15;
                                i72 = i98;
                                i29 = i14 + 3;
                            } else {
                                i28 = i15;
                                i29 = i100;
                                i72 = i98;
                            }
                        } else {
                            i28 = i15;
                        }
                        iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldN4);
                        if ((iCharAt11 & 4096) != 0) {
                            i30 = i27;
                            i31 = 0;
                            iObjectFieldOffset2 = 1048575;
                        } else {
                            i30 = i27;
                            i31 = 0;
                            iObjectFieldOffset2 = 1048575;
                        }
                        if (i83 >= 18) {
                            iArr[i71] = iObjectFieldOffset;
                            i71++;
                        }
                        i41 = i30;
                    }
                    i29 = i32;
                    iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldN4);
                    if ((iCharAt11 & 4096) != 0) {
                        i30 = i27;
                        i31 = 0;
                        iObjectFieldOffset2 = 1048575;
                    } else {
                        i30 = i27;
                        i31 = 0;
                        iObjectFieldOffset2 = 1048575;
                    }
                    if (i83 >= 18) {
                        iArr[i71] = iObjectFieldOffset;
                        i71++;
                    }
                    i41 = i30;
                }
                i29 = i92;
                iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldN4);
                if ((iCharAt11 & 4096) != 0) {
                    i30 = i27;
                    i31 = 0;
                    iObjectFieldOffset2 = 1048575;
                } else {
                    i30 = i27;
                    i31 = 0;
                    iObjectFieldOffset2 = 1048575;
                }
                if (i83 >= 18) {
                    iArr[i71] = iObjectFieldOffset;
                    i71++;
                }
                i41 = i30;
            }
            int i101 = i74 + 1;
            iArr4[i74] = i84;
            int i102 = i74 + 2;
            int i103 = i31;
            iArr4[i101] = ((iCharAt11 & 512) != 0 ? 536870912 : 0) | ((iCharAt11 & 256) != 0 ? 268435456 : 0) | ((iCharAt11 & 2048) != 0 ? Integer.MIN_VALUE : 0) | (i83 << 20) | iObjectFieldOffset;
            i74 += 3;
            iArr4[i102] = (i103 << 20) | iObjectFieldOffset2;
            str = str;
            length = i26;
            iArr3 = iArr4;
            c10 = 55296;
            i14 = i29;
            i15 = i28;
        }
        MessageLite messageLite = o0Var.f12538a;
        o0Var.getSyntax();
        return new e0(iArr3, objArr2, i11, i13, messageLite, false, iArr, i16, i70, g0Var, vVar, v0Var, jVar, yVar);
    }

    public static long C(int i10) {
        return i10 & 1048575;
    }

    public static <T> int D(T t10, long j) {
        return ((Integer) x0.f12606c.m(t10, j)).intValue();
    }

    public static <T> long E(T t10, long j) {
        return ((Long) x0.f12606c.m(t10, j)).longValue();
    }

    public static java.lang.reflect.Field N(Class<?> cls, String str) {
        try {
            return cls.getDeclaredField(str);
        } catch (NoSuchFieldException unused) {
            java.lang.reflect.Field[] declaredFields = cls.getDeclaredFields();
            for (java.lang.reflect.Field field : declaredFields) {
                if (str.equals(field.getName())) {
                    return field;
                }
            }
            StringBuilder sbB = androidx.appcompat.app.r.b("Field ", str, " for ");
            sbB.append(cls.getName());
            sbB.append(" not found. Known fields are ");
            sbB.append(Arrays.toString(declaredFields));
            throw new RuntimeException(sbB.toString());
        }
    }

    public static int T(int i10) {
        return (i10 & 267386880) >>> 20;
    }

    public static void X(int i10, Object obj, Writer writer) throws IOException {
        if (obj instanceof String) {
            ((g) writer).f12512a.writeString(i10, (String) obj);
        } else {
            ((g) writer).a(i10, (ByteString) obj);
        }
    }

    public static void k(Object obj) {
        if (t(obj)) {
            return;
        }
        throw new IllegalArgumentException("Mutating immutable message: " + obj);
    }

    public static int l(byte[] bArr, int i10, int i11, WireFormat.FieldType fieldType, Class cls, c.b bVar) throws IOException {
        switch (a.f12502a[fieldType.ordinal()]) {
            case 1:
                int iT = c.t(bArr, i10, bVar);
                bVar.f12475c = Boolean.valueOf(bVar.f12474b != 0);
                return iT;
            case 2:
                return c.a(bArr, i10, bVar);
            case 3:
                bVar.f12475c = Double.valueOf(Double.longBitsToDouble(c.c(i10, bArr)));
                return i10 + 8;
            case 4:
            case 5:
                bVar.f12475c = Integer.valueOf(c.b(i10, bArr));
                return i10 + 4;
            case 6:
            case 7:
                bVar.f12475c = Long.valueOf(c.c(i10, bArr));
                return i10 + 8;
            case 8:
                bVar.f12475c = Float.valueOf(Float.intBitsToFloat(c.b(i10, bArr)));
                return i10 + 4;
            case 9:
            case 10:
            case 11:
                int iR = c.r(bArr, i10, bVar);
                bVar.f12475c = Integer.valueOf(bVar.f12473a);
                return iR;
            case 12:
            case 13:
                int iT2 = c.t(bArr, i10, bVar);
                bVar.f12475c = Long.valueOf(bVar.f12474b);
                return iT2;
            case 14:
                return c.e(m0.f12528c.a(cls), bArr, i10, i11, bVar);
            case 15:
                int iR2 = c.r(bArr, i10, bVar);
                bVar.f12475c = Integer.valueOf(CodedInputStream.decodeZigZag32(bVar.f12473a));
                return iR2;
            case 16:
                int iT3 = c.t(bArr, i10, bVar);
                bVar.f12475c = Long.valueOf(CodedInputStream.decodeZigZag64(bVar.f12474b));
                return iT3;
            case 17:
                int iR3 = c.r(bArr, i10, bVar);
                int i12 = bVar.f12473a;
                if (i12 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                if (i12 == 0) {
                    bVar.f12475c = "";
                    return iR3;
                }
                bVar.f12475c = y0.f12613a.a(iR3, bArr, i12);
                return iR3 + i12;
            default:
                throw new RuntimeException("unsupported field type.");
        }
    }

    public static UnknownFieldSetLite q(Object obj) {
        GeneratedMessageLite generatedMessageLite = (GeneratedMessageLite) obj;
        UnknownFieldSetLite unknownFieldSetLite = generatedMessageLite.unknownFields;
        if (unknownFieldSetLite != UnknownFieldSetLite.getDefaultInstance()) {
            return unknownFieldSetLite;
        }
        UnknownFieldSetLite unknownFieldSetLiteNewInstance = UnknownFieldSetLite.newInstance();
        generatedMessageLite.unknownFields = unknownFieldSetLiteNewInstance;
        return unknownFieldSetLiteNewInstance;
    }

    public static boolean t(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj instanceof GeneratedMessageLite) {
            return ((GeneratedMessageLite) obj).isMutable();
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final <K, V> int F(T t10, byte[] bArr, int i10, int i11, int i12, long j, c.b bVar) throws IOException {
        int iL;
        Unsafe unsafe = f12486r;
        Object objO = o(i12);
        Object object = unsafe.getObject(t10, j);
        y yVar = this.f12501p;
        if (yVar.h(object)) {
            MapFieldLite mapFieldLiteF = yVar.f();
            yVar.a(mapFieldLiteF, object);
            unsafe.putObject(t10, j, mapFieldLiteF);
            object = mapFieldLiteF;
        }
        MapEntryLite.b<?, ?> bVarB = yVar.b(objO);
        MapFieldLite mapFieldLiteC = yVar.c(object);
        int iR = c.r(bArr, i10, bVar);
        int i13 = bVar.f12473a;
        if (i13 < 0 || i13 > i11 - iR) {
            throw InvalidProtocolBufferException.truncatedMessage();
        }
        int i14 = iR + i13;
        K k10 = bVarB.f12440b;
        V v3 = bVarB.f12442d;
        Object obj = k10;
        Object obj2 = v3;
        while (iR < i14) {
            int iQ = iR + 1;
            int i15 = bArr[iR];
            if (i15 < 0) {
                iQ = c.q(i15, bArr, iQ, bVar);
                i15 = bVar.f12473a;
            }
            int i16 = i15 >>> 3;
            int i17 = i15 & 7;
            if (i16 != 1) {
                if (i16 == 2 && i17 == bVarB.f12441c.getWireType()) {
                    iL = l(bArr, iQ, i11, bVarB.f12441c, v3.getClass(), bVar);
                    obj2 = bVar.f12475c;
                    iR = iL;
                } else {
                    iR = c.w(i15, bArr, iQ, i11, bVar);
                }
            } else if (i17 == bVarB.f12439a.getWireType()) {
                iL = l(bArr, iQ, i11, bVarB.f12439a, null, bVar);
                obj = bVar.f12475c;
                iR = iL;
            } else {
                iR = c.w(i15, bArr, iQ, i11, bVar);
            }
        }
        if (iR != i14) {
            throw InvalidProtocolBufferException.parseFailure();
        }
        mapFieldLiteC.put(obj, obj2);
        return i14;
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 23341. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    public final int G(T r31, byte[] r32, int r33, int r34, int r35, com.google.protobuf.c.b r36) throws java.io.IOException {
        /*
            Method dump skipped, instruction units count: 2334
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.google.protobuf.e0.G(java.lang.Object, byte[], int, int, int, com.google.protobuf.c$b):int");
    }

    public final int H(T t10, byte[] bArr, int i10, int i11, int i12, int i13, int i14, int i15, int i16, long j, int i17, c.b bVar) throws IOException {
        Unsafe unsafe = f12486r;
        long j10 = this.f12487a[i17 + 2] & 1048575;
        switch (i16) {
            case 51:
                if (i14 != 1) {
                    return i10;
                }
                unsafe.putObject(t10, j, Double.valueOf(Double.longBitsToDouble(c.c(i10, bArr))));
                int i18 = i10 + 8;
                unsafe.putInt(t10, j10, i13);
                return i18;
            case 52:
                if (i14 != 5) {
                    return i10;
                }
                unsafe.putObject(t10, j, Float.valueOf(Float.intBitsToFloat(c.b(i10, bArr))));
                int i19 = i10 + 4;
                unsafe.putInt(t10, j10, i13);
                return i19;
            case 53:
            case 54:
                if (i14 != 0) {
                    return i10;
                }
                int iT = c.t(bArr, i10, bVar);
                unsafe.putObject(t10, j, Long.valueOf(bVar.f12474b));
                unsafe.putInt(t10, j10, i13);
                return iT;
            case 55:
            case 62:
                if (i14 != 0) {
                    return i10;
                }
                int iR = c.r(bArr, i10, bVar);
                unsafe.putObject(t10, j, Integer.valueOf(bVar.f12473a));
                unsafe.putInt(t10, j10, i13);
                return iR;
            case 56:
            case 65:
                if (i14 != 1) {
                    return i10;
                }
                unsafe.putObject(t10, j, Long.valueOf(c.c(i10, bArr)));
                int i20 = i10 + 8;
                unsafe.putInt(t10, j10, i13);
                return i20;
            case 57:
            case 64:
                if (i14 != 5) {
                    return i10;
                }
                unsafe.putObject(t10, j, Integer.valueOf(c.b(i10, bArr)));
                int i21 = i10 + 4;
                unsafe.putInt(t10, j10, i13);
                return i21;
            case 58:
                if (i14 != 0) {
                    return i10;
                }
                int iT2 = c.t(bArr, i10, bVar);
                unsafe.putObject(t10, j, Boolean.valueOf(bVar.f12474b != 0));
                unsafe.putInt(t10, j10, i13);
                return iT2;
            case 59:
                if (i14 != 2) {
                    return i10;
                }
                int iR2 = c.r(bArr, i10, bVar);
                int i22 = bVar.f12473a;
                if (i22 == 0) {
                    unsafe.putObject(t10, j, "");
                } else {
                    if ((i15 & 536870912) != 0) {
                        if (!y0.f12613a.g(iR2, bArr, iR2 + i22)) {
                            throw InvalidProtocolBufferException.invalidUtf8();
                        }
                    }
                    unsafe.putObject(t10, j, new String(bArr, iR2, i22, Internal.UTF_8));
                    iR2 += i22;
                }
                unsafe.putInt(t10, j10, i13);
                return iR2;
            case 60:
                if (i14 != 2) {
                    return i10;
                }
                Object objZ = z(i13, i17, t10);
                int iV = c.v(objZ, p(i17), bArr, i10, i11, bVar);
                S(i13, i17, t10, objZ);
                return iV;
            case 61:
                if (i14 != 2) {
                    return i10;
                }
                int iA = c.a(bArr, i10, bVar);
                unsafe.putObject(t10, j, bVar.f12475c);
                unsafe.putInt(t10, j10, i13);
                return iA;
            case 63:
                if (i14 != 0) {
                    return i10;
                }
                int iR3 = c.r(bArr, i10, bVar);
                int i23 = bVar.f12473a;
                Internal.EnumVerifier enumVerifierN = n(i17);
                if (enumVerifierN != null && !enumVerifierN.isInRange(i23)) {
                    q(t10).storeField(i12, Long.valueOf(i23));
                    return iR3;
                }
                unsafe.putObject(t10, j, Integer.valueOf(i23));
                unsafe.putInt(t10, j10, i13);
                return iR3;
            case 66:
                if (i14 != 0) {
                    return i10;
                }
                int iR4 = c.r(bArr, i10, bVar);
                unsafe.putObject(t10, j, Integer.valueOf(CodedInputStream.decodeZigZag32(bVar.f12473a)));
                unsafe.putInt(t10, j10, i13);
                return iR4;
            case 67:
                if (i14 != 0) {
                    return i10;
                }
                int iT3 = c.t(bArr, i10, bVar);
                unsafe.putObject(t10, j, Long.valueOf(CodedInputStream.decodeZigZag64(bVar.f12474b)));
                unsafe.putInt(t10, j10, i13);
                return iT3;
            case 68:
                if (i14 == 3) {
                    Object objZ2 = z(i13, i17, t10);
                    int iU = c.u(objZ2, p(i17), bArr, i10, i11, (i12 & (-8)) | 4, bVar);
                    S(i13, i17, t10, objZ2);
                    return iU;
                }
                break;
        }
        return i10;
    }

    public final int I(T t10, byte[] bArr, int i10, int i11, int i12, int i13, int i14, int i15, long j, int i16, long j10, c.b bVar) throws IOException {
        int i17;
        int iS;
        Unsafe unsafe = f12486r;
        Internal.ProtobufList protobufListMutableCopyWithCapacity2 = (Internal.ProtobufList) unsafe.getObject(t10, j10);
        if (!protobufListMutableCopyWithCapacity2.isModifiable()) {
            int size = protobufListMutableCopyWithCapacity2.size();
            protobufListMutableCopyWithCapacity2 = protobufListMutableCopyWithCapacity2.mutableCopyWithCapacity2(size == 0 ? 10 : size * 2);
            unsafe.putObject(t10, j10, protobufListMutableCopyWithCapacity2);
        }
        Internal.ProtobufList protobufList = protobufListMutableCopyWithCapacity2;
        switch (i16) {
            case 18:
            case 35:
                if (i14 == 2) {
                    return c.h(bArr, i10, protobufList, bVar);
                }
                if (i14 != 1) {
                    return i10;
                }
                h hVar = (h) protobufList;
                hVar.addDouble(Double.longBitsToDouble(c.c(i10, bArr)));
                int i18 = i10 + 8;
                while (i18 < i11) {
                    int iR = c.r(bArr, i18, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    hVar.addDouble(Double.longBitsToDouble(c.c(iR, bArr)));
                    i18 = iR + 8;
                }
                return i18;
            case 19:
            case 36:
                if (i14 == 2) {
                    return c.k(bArr, i10, protobufList, bVar);
                }
                if (i14 != 5) {
                    return i10;
                }
                m mVar = (m) protobufList;
                mVar.addFloat(Float.intBitsToFloat(c.b(i10, bArr)));
                int i19 = i10 + 4;
                while (i19 < i11) {
                    int iR2 = c.r(bArr, i19, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    mVar.addFloat(Float.intBitsToFloat(c.b(iR2, bArr)));
                    i19 = iR2 + 4;
                }
                return i19;
            case 20:
            case 21:
            case 37:
            case 38:
                if (i14 == 2) {
                    w wVar = (w) protobufList;
                    int iR3 = c.r(bArr, i10, bVar);
                    int i20 = bVar.f12473a + iR3;
                    while (iR3 < i20) {
                        iR3 = c.t(bArr, iR3, bVar);
                        wVar.addLong(bVar.f12474b);
                    }
                    if (iR3 == i20) {
                        return iR3;
                    }
                    throw InvalidProtocolBufferException.truncatedMessage();
                }
                if (i14 != 0) {
                    return i10;
                }
                w wVar2 = (w) protobufList;
                int iT = c.t(bArr, i10, bVar);
                wVar2.addLong(bVar.f12474b);
                while (iT < i11) {
                    int iR4 = c.r(bArr, iT, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    iT = c.t(bArr, iR4, bVar);
                    wVar2.addLong(bVar.f12474b);
                }
                return iT;
            case 22:
            case 29:
            case 39:
            case 43:
                if (i14 == 2) {
                    return c.n(bArr, i10, protobufList, bVar);
                }
                return i14 == 0 ? c.s(i12, bArr, i10, i11, protobufList, bVar) : i10;
            case 23:
            case 32:
            case 40:
            case 46:
                if (i14 == 2) {
                    return c.j(bArr, i10, protobufList, bVar);
                }
                if (i14 != 1) {
                    return i10;
                }
                w wVar3 = (w) protobufList;
                wVar3.addLong(c.c(i10, bArr));
                int i21 = i10 + 8;
                while (i21 < i11) {
                    int iR5 = c.r(bArr, i21, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    wVar3.addLong(c.c(iR5, bArr));
                    i21 = iR5 + 8;
                }
                return i21;
            case 24:
            case 31:
            case 41:
            case 45:
                if (i14 == 2) {
                    return c.i(bArr, i10, protobufList, bVar);
                }
                if (i14 != 5) {
                    return i10;
                }
                o oVar = (o) protobufList;
                oVar.addInt(c.b(i10, bArr));
                int i22 = i10 + 4;
                while (i22 < i11) {
                    int iR6 = c.r(bArr, i22, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    oVar.addInt(c.b(iR6, bArr));
                    i22 = iR6 + 4;
                }
                return i22;
            case 25:
            case 42:
                if (i14 == 2) {
                    return c.g(bArr, i10, protobufList, bVar);
                }
                if (i14 != 0) {
                    return i10;
                }
                d dVar = (d) protobufList;
                int iT2 = c.t(bArr, i10, bVar);
                dVar.addBoolean(bVar.f12474b != 0);
                while (iT2 < i11) {
                    int iR7 = c.r(bArr, iT2, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    iT2 = c.t(bArr, iR7, bVar);
                    dVar.addBoolean(bVar.f12474b != 0);
                }
                return iT2;
            case 26:
                if (i14 != 2) {
                    return i10;
                }
                if ((j & 536870912) == 0) {
                    int iR8 = c.r(bArr, i10, bVar);
                    int i23 = bVar.f12473a;
                    if (i23 < 0) {
                        throw InvalidProtocolBufferException.negativeSize();
                    }
                    if (i23 == 0) {
                        protobufList.add("");
                    } else {
                        protobufList.add(new String(bArr, iR8, i23, Internal.UTF_8));
                        iR8 += i23;
                    }
                    while (iR8 < i11) {
                        int iR9 = c.r(bArr, iR8, bVar);
                        if (i12 != bVar.f12473a) {
                            break;
                        }
                        iR8 = c.r(bArr, iR9, bVar);
                        int i24 = bVar.f12473a;
                        if (i24 < 0) {
                            throw InvalidProtocolBufferException.negativeSize();
                        }
                        if (i24 == 0) {
                            protobufList.add("");
                        } else {
                            protobufList.add(new String(bArr, iR8, i24, Internal.UTF_8));
                            iR8 += i24;
                        }
                    }
                    return iR8;
                }
                int iR10 = c.r(bArr, i10, bVar);
                int i25 = bVar.f12473a;
                if (i25 < 0) {
                    throw InvalidProtocolBufferException.negativeSize();
                }
                if (i25 == 0) {
                    protobufList.add("");
                } else {
                    int i26 = iR10 + i25;
                    if (!y0.f12613a.g(iR10, bArr, i26)) {
                        throw InvalidProtocolBufferException.invalidUtf8();
                    }
                    protobufList.add(new String(bArr, iR10, i25, Internal.UTF_8));
                    iR10 = i26;
                }
                while (iR10 < i11) {
                    int iR11 = c.r(bArr, iR10, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    iR10 = c.r(bArr, iR11, bVar);
                    int i27 = bVar.f12473a;
                    if (i27 < 0) {
                        throw InvalidProtocolBufferException.negativeSize();
                    }
                    if (i27 == 0) {
                        protobufList.add("");
                    } else {
                        int i28 = iR10 + i27;
                        if (!y0.f12613a.g(iR10, bArr, i28)) {
                            throw InvalidProtocolBufferException.invalidUtf8();
                        }
                        protobufList.add(new String(bArr, iR10, i27, Internal.UTF_8));
                        iR10 = i28;
                    }
                }
                return iR10;
            case 27:
                i17 = i10;
                if (i14 == 2) {
                    return c.f(p(i15), i12, bArr, i17, i11, protobufList, bVar);
                }
                break;
            case 28:
                i17 = i10;
                if (i14 == 2) {
                    int iR12 = c.r(bArr, i10, bVar);
                    int i29 = bVar.f12473a;
                    if (i29 < 0) {
                        throw InvalidProtocolBufferException.negativeSize();
                    }
                    if (i29 > bArr.length - iR12) {
                        throw InvalidProtocolBufferException.truncatedMessage();
                    }
                    if (i29 == 0) {
                        protobufList.add(ByteString.EMPTY);
                    } else {
                        protobufList.add(ByteString.copyFrom(bArr, iR12, i29));
                        iR12 += i29;
                    }
                    while (iR12 < i11) {
                        int iR13 = c.r(bArr, iR12, bVar);
                        if (i12 != bVar.f12473a) {
                            break;
                        }
                        iR12 = c.r(bArr, iR13, bVar);
                        int i30 = bVar.f12473a;
                        if (i30 < 0) {
                            throw InvalidProtocolBufferException.negativeSize();
                        }
                        if (i30 > bArr.length - iR12) {
                            throw InvalidProtocolBufferException.truncatedMessage();
                        }
                        if (i30 == 0) {
                            protobufList.add(ByteString.EMPTY);
                        } else {
                            protobufList.add(ByteString.copyFrom(bArr, iR12, i30));
                            iR12 += i30;
                        }
                    }
                    return iR12;
                }
                break;
            case 30:
            case 44:
                if (i14 == 2) {
                    iS = c.n(bArr, i10, protobufList, bVar);
                } else {
                    if (i14 != 0) {
                        return i10;
                    }
                    iS = c.s(i12, bArr, i10, i11, protobufList, bVar);
                }
                s0.k(t10, i13, protobufList, n(i15), null, this.f12499n);
                return iS;
            case 33:
            case 47:
                if (i14 == 2) {
                    return c.l(bArr, i10, protobufList, bVar);
                }
                if (i14 != 0) {
                    return i10;
                }
                o oVar2 = (o) protobufList;
                int iR14 = c.r(bArr, i10, bVar);
                oVar2.addInt(CodedInputStream.decodeZigZag32(bVar.f12473a));
                while (iR14 < i11) {
                    int iR15 = c.r(bArr, iR14, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    iR14 = c.r(bArr, iR15, bVar);
                    oVar2.addInt(CodedInputStream.decodeZigZag32(bVar.f12473a));
                }
                return iR14;
            case 34:
            case 48:
                if (i14 == 2) {
                    return c.m(bArr, i10, protobufList, bVar);
                }
                if (i14 != 0) {
                    return i10;
                }
                w wVar4 = (w) protobufList;
                int iT3 = c.t(bArr, i10, bVar);
                wVar4.addLong(CodedInputStream.decodeZigZag64(bVar.f12474b));
                while (iT3 < i11) {
                    int iR16 = c.r(bArr, iT3, bVar);
                    if (i12 != bVar.f12473a) {
                        break;
                    }
                    iT3 = c.t(bArr, iR16, bVar);
                    wVar4.addLong(CodedInputStream.decodeZigZag64(bVar.f12474b));
                }
                return iT3;
            case 49:
                if (i14 == 3) {
                    r0 r0VarP = p(i15);
                    int i31 = (i12 & (-8)) | 4;
                    int iD = c.d(r0VarP, bArr, i10, i11, i31, bVar);
                    r0 r0Var = r0VarP;
                    protobufList.add(bVar.f12475c);
                    while (iD < i11) {
                        int iR17 = c.r(bArr, iD, bVar);
                        if (i12 != bVar.f12473a) {
                            break;
                        }
                        r0 r0Var2 = r0Var;
                        iD = c.d(r0Var2, bArr, iR17, i11, i31, bVar);
                        protobufList.add(bVar.f12475c);
                        r0Var = r0Var2;
                    }
                    return iD;
                }
            default:
                return i10;
        }
        return i17;
    }

    public final void J(Object obj, long j, f fVar, r0 r0Var, ExtensionRegistryLite extensionRegistryLite) throws IOException {
        int tag;
        List listC = this.f12498m.c(obj, j);
        CodedInputStream codedInputStream = fVar.f12503a;
        if (WireFormat.getTagWireType(fVar.f12504b) != 3) {
            throw InvalidProtocolBufferException.invalidWireType();
        }
        int i10 = fVar.f12504b;
        do {
            Object objNewInstance = r0Var.newInstance();
            fVar.b(objNewInstance, r0Var, extensionRegistryLite);
            r0Var.b(objNewInstance);
            listC.add(objNewInstance);
            if (codedInputStream.isAtEnd() || fVar.f12506d != 0) {
                return;
            } else {
                tag = codedInputStream.readTag();
            }
        } while (tag == i10);
        fVar.f12506d = tag;
    }

    public final void K(Object obj, int i10, f fVar, r0 r0Var, ExtensionRegistryLite extensionRegistryLite) throws IOException {
        int tag;
        List listC = this.f12498m.c(obj, i10 & 1048575);
        CodedInputStream codedInputStream = fVar.f12503a;
        if (WireFormat.getTagWireType(fVar.f12504b) != 2) {
            throw InvalidProtocolBufferException.invalidWireType();
        }
        int i11 = fVar.f12504b;
        do {
            Object objNewInstance = r0Var.newInstance();
            fVar.c(objNewInstance, r0Var, extensionRegistryLite);
            r0Var.b(objNewInstance);
            listC.add(objNewInstance);
            if (codedInputStream.isAtEnd() || fVar.f12506d != 0) {
                return;
            } else {
                tag = codedInputStream.readTag();
            }
        } while (tag == i11);
        fVar.f12506d = tag;
    }

    public final void L(Object obj, int i10, f fVar) throws IOException {
        if ((536870912 & i10) != 0) {
            fVar.x(2);
            x0.s(i10 & 1048575, obj, fVar.f12503a.readStringRequireUtf8());
        } else if (!this.f12493g) {
            x0.s(i10 & 1048575, obj, fVar.e());
        } else {
            fVar.x(2);
            x0.s(i10 & 1048575, obj, fVar.f12503a.readString());
        }
    }

    public final void M(Object obj, int i10, f fVar) throws IOException {
        int i11 = 536870912 & i10;
        v vVar = this.f12498m;
        if (i11 != 0) {
            fVar.t(vVar.c(obj, i10 & 1048575), true);
        } else {
            fVar.t(vVar.c(obj, i10 & 1048575), false);
        }
    }

    public final void O(int i10, Object obj) {
        int i11 = this.f12487a[i10 + 2];
        long j = 1048575 & i11;
        if (j == 1048575) {
            return;
        }
        x0.q(obj, j, (1 << (i11 >>> 20)) | x0.f12606c.j(obj, j));
    }

    public final void P(int i10, int i11, Object obj) {
        x0.q(obj, this.f12487a[i11 + 2] & 1048575, i10);
    }

    public final int Q(int i10, int i11) {
        int[] iArr = this.f12487a;
        int length = (iArr.length / 3) - 1;
        while (i11 <= length) {
            int i12 = (length + i11) >>> 1;
            int i13 = i12 * 3;
            int i14 = iArr[i13];
            if (i10 == i14) {
                return i13;
            }
            if (i10 < i14) {
                length = i12 - 1;
            } else {
                i11 = i12 + 1;
            }
        }
        return -1;
    }

    public final void R(int i10, Object obj, Object obj2) {
        f12486r.putObject(obj, U(i10) & 1048575, obj2);
        O(i10, obj);
    }

    public final void S(int i10, int i11, Object obj, Object obj2) {
        f12486r.putObject(obj, U(i11) & 1048575, obj2);
        P(i10, i11, obj);
    }

    public final int U(int i10) {
        return this.f12487a[i10 + 1];
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:7:0x0024  */
    public final void V(T t10, Writer writer) throws IOException {
        Map.Entry<?, ?> entry;
        Iterator it;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        e0 e0Var = this;
        boolean z10 = e0Var.f12492f;
        j<?> jVar = e0Var.f12500o;
        if (z10) {
            FieldSet fieldSetC = jVar.c(t10);
            if (fieldSetC.f12402a.isEmpty()) {
                entry = null;
                it = null;
            } else {
                Iterator itL = fieldSetC.l();
                entry = (Map.Entry) itL.next();
                it = itL;
            }
        } else {
            entry = null;
            it = null;
        }
        int[] iArr = e0Var.f12487a;
        int length = iArr.length;
        Unsafe unsafe = f12486r;
        int i15 = 0;
        int i16 = 1048575;
        int i17 = 0;
        while (i15 < length) {
            int iU = e0Var.U(i15);
            int i18 = iArr[i15];
            int iT = T(iU);
            Map.Entry<?, ?> entry2 = entry;
            if (iT <= 17) {
                int i19 = iArr[i15 + 2];
                int i20 = i19 & 1048575;
                if (i20 != i16) {
                    i17 = i20 == 1048575 ? 0 : unsafe.getInt(t10, i20);
                    i16 = i20;
                }
                int i21 = 1 << (i19 >>> 20);
                int i22 = i17;
                i12 = i21;
                i11 = i16;
                i10 = i22;
            } else {
                int i23 = i16;
                i10 = i17;
                i11 = i23;
                i12 = 0;
            }
            while (true) {
                i13 = i11;
                if (entry2 == null || jVar.a(entry2) > i18) {
                    break;
                }
                jVar.j(writer, entry2);
                entry2 = it.hasNext() ? (Map.Entry) it.next() : null;
                i11 = i13;
            }
            int i24 = iU & 1048575;
            Iterator it2 = it;
            int[] iArr2 = iArr;
            long j = i24;
            switch (iT) {
                case 0:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeDouble(i18, x0.f12606c.h(t10, j));
                    }
                    break;
                case 1:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeFloat(i18, x0.f12606c.i(t10, j));
                    }
                    e0Var = this;
                    break;
                case 2:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f(i18, unsafe.getLong(t10, j));
                    }
                    e0Var = this;
                    break;
                case 3:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeUInt64(i18, unsafe.getLong(t10, j));
                    }
                    e0Var = this;
                    break;
                case 4:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).e(i18, unsafe.getInt(t10, j));
                    }
                    e0Var = this;
                    break;
                case 5:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).c(i18, unsafe.getLong(t10, j));
                    }
                    e0Var = this;
                    break;
                case 6:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).b(i18, unsafe.getInt(t10, j));
                    }
                    e0Var = this;
                    break;
                case 7:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeBool(i18, x0.f12606c.e(t10, j));
                    }
                    e0Var = this;
                    break;
                case 8:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        X(i18, unsafe.getObject(t10, j), writer);
                    }
                    e0Var = this;
                    break;
                case 9:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).g(i18, unsafe.getObject(t10, j), e0Var.p(i15));
                    }
                    break;
                case 10:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).a(i18, (ByteString) unsafe.getObject(t10, j));
                    }
                    e0Var = this;
                    break;
                case 11:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeUInt32(i18, unsafe.getInt(t10, j));
                    }
                    e0Var = this;
                    break;
                case 12:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeEnum(i18, unsafe.getInt(t10, j));
                    }
                    e0Var = this;
                    break;
                case 13:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeSFixed32(i18, unsafe.getInt(t10, j));
                    }
                    e0Var = this;
                    break;
                case 14:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeSFixed64(i18, unsafe.getLong(t10, j));
                    }
                    e0Var = this;
                    break;
                case 15:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeSInt32(i18, unsafe.getInt(t10, j));
                    }
                    e0Var = this;
                    break;
                case 16:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).f12512a.writeSInt64(i18, unsafe.getLong(t10, j));
                    }
                    e0Var = this;
                    break;
                case 17:
                    i14 = i13;
                    if (e0Var.s(t10, i15, i14, i10, i12)) {
                        ((g) writer).d(i18, unsafe.getObject(t10, j), e0Var.p(i15));
                    }
                    break;
                case 18:
                    s0.p(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 19:
                    s0.t(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 20:
                    s0.w(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 21:
                    s0.E(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 22:
                    s0.v(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 23:
                    s0.s(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 24:
                    s0.r(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 25:
                    s0.n(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 26:
                    s0.C(iArr2[i15], (List) unsafe.getObject(t10, j), writer);
                    i14 = i13;
                    break;
                case 27:
                    s0.x(iArr2[i15], (List) unsafe.getObject(t10, j), writer, e0Var.p(i15));
                    i14 = i13;
                    break;
                case 28:
                    s0.o(iArr2[i15], (List) unsafe.getObject(t10, j), writer);
                    i14 = i13;
                    break;
                case 29:
                    s0.D(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 30:
                    s0.q(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 31:
                    s0.y(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 32:
                    s0.z(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 33:
                    s0.A(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 34:
                    s0.B(iArr2[i15], (List) unsafe.getObject(t10, j), writer, false);
                    i14 = i13;
                    break;
                case 35:
                    s0.p(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 36:
                    s0.t(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 37:
                    s0.w(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 38:
                    s0.E(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 39:
                    s0.v(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 40:
                    s0.s(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 41:
                    s0.r(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 42:
                    s0.n(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 43:
                    s0.D(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 44:
                    s0.q(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 45:
                    s0.y(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 46:
                    s0.z(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 47:
                    s0.A(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 48:
                    s0.B(iArr2[i15], (List) unsafe.getObject(t10, j), writer, true);
                    i14 = i13;
                    break;
                case 49:
                    s0.u(iArr2[i15], (List) unsafe.getObject(t10, j), writer, e0Var.p(i15));
                    i14 = i13;
                    break;
                case 50:
                    e0Var.W(writer, i18, unsafe.getObject(t10, j), i15);
                    i14 = i13;
                    break;
                case 51:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeDouble(i18, ((Double) x0.f12606c.m(t10, j)).doubleValue());
                    }
                    i14 = i13;
                    break;
                case 52:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeFloat(i18, ((Float) x0.f12606c.m(t10, j)).floatValue());
                    }
                    i14 = i13;
                    break;
                case 53:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f(i18, E(t10, j));
                    }
                    i14 = i13;
                    break;
                case 54:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeUInt64(i18, E(t10, j));
                    }
                    i14 = i13;
                    break;
                case 55:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).e(i18, D(t10, j));
                    }
                    i14 = i13;
                    break;
                case 56:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).c(i18, E(t10, j));
                    }
                    i14 = i13;
                    break;
                case 57:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).b(i18, D(t10, j));
                    }
                    i14 = i13;
                    break;
                case 58:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeBool(i18, ((Boolean) x0.f12606c.m(t10, j)).booleanValue());
                    }
                    i14 = i13;
                    break;
                case 59:
                    if (e0Var.u(i18, i15, t10)) {
                        X(i18, unsafe.getObject(t10, j), writer);
                    }
                    i14 = i13;
                    break;
                case 60:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).g(i18, unsafe.getObject(t10, j), e0Var.p(i15));
                    }
                    i14 = i13;
                    break;
                case 61:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).a(i18, (ByteString) unsafe.getObject(t10, j));
                    }
                    i14 = i13;
                    break;
                case 62:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeUInt32(i18, D(t10, j));
                    }
                    i14 = i13;
                    break;
                case 63:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeEnum(i18, D(t10, j));
                    }
                    i14 = i13;
                    break;
                case 64:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeSFixed32(i18, D(t10, j));
                    }
                    i14 = i13;
                    break;
                case 65:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeSFixed64(i18, E(t10, j));
                    }
                    i14 = i13;
                    break;
                case 66:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeSInt32(i18, D(t10, j));
                    }
                    i14 = i13;
                    break;
                case 67:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).f12512a.writeSInt64(i18, E(t10, j));
                    }
                    i14 = i13;
                    break;
                case 68:
                    if (e0Var.u(i18, i15, t10)) {
                        ((g) writer).d(i18, unsafe.getObject(t10, j), e0Var.p(i15));
                    }
                    i14 = i13;
                    break;
                default:
                    i14 = i13;
                    break;
            }
            i15 += 3;
            i17 = i10;
            it = it2;
            iArr = iArr2;
            i16 = i14;
            entry = entry2;
        }
        Iterator it3 = it;
        while (entry != null) {
            jVar.j(writer, entry);
            entry = it3.hasNext() ? (Map.Entry) it3.next() : null;
        }
        v0<?, ?> v0Var = e0Var.f12499n;
        v0Var.r(v0Var.g(t10), writer);
    }

    public final <K, V> void W(Writer writer, int i10, Object obj, int i11) throws IOException {
        if (obj != null) {
            Object objO = o(i11);
            y yVar = this.f12501p;
            MapEntryLite.b<?, ?> bVarB = yVar.b(objO);
            MapFieldLite mapFieldLiteD = yVar.d(obj);
            g gVar = (g) writer;
            CodedOutputStream codedOutputStream = gVar.f12512a;
            CodedOutputStream codedOutputStream2 = gVar.f12512a;
            if (!codedOutputStream.isSerializationDeterministic()) {
                for (Map.Entry<K, V> entry : mapFieldLiteD.entrySet()) {
                    codedOutputStream.writeTag(i10, 2);
                    codedOutputStream.writeUInt32NoTag(MapEntryLite.computeSerializedSize(bVarB, entry.getKey(), entry.getValue()));
                    MapEntryLite.writeTo(codedOutputStream, bVarB, entry.getKey(), entry.getValue());
                }
                return;
            }
            int i12 = 0;
            switch (g.a.f12513a[bVarB.f12439a.ordinal()]) {
                case 1:
                    Boolean bool = Boolean.FALSE;
                    Object obj2 = mapFieldLiteD.get(bool);
                    if (obj2 != null) {
                        codedOutputStream2.writeTag(i10, 2);
                        codedOutputStream2.writeUInt32NoTag(MapEntryLite.computeSerializedSize(bVarB, bool, obj2));
                        MapEntryLite.writeTo(codedOutputStream2, bVarB, bool, obj2);
                    }
                    Boolean bool2 = Boolean.TRUE;
                    Object obj3 = mapFieldLiteD.get(bool2);
                    if (obj3 != null) {
                        codedOutputStream2.writeTag(i10, 2);
                        codedOutputStream2.writeUInt32NoTag(MapEntryLite.computeSerializedSize(bVarB, bool2, obj3));
                        MapEntryLite.writeTo(codedOutputStream2, bVarB, bool2, obj3);
                        return;
                    }
                    return;
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                    int size = mapFieldLiteD.size();
                    int[] iArr = new int[size];
                    Iterator<K> it = mapFieldLiteD.keySet().iterator();
                    int i13 = 0;
                    while (it.hasNext()) {
                        iArr[i13] = ((Integer) it.next()).intValue();
                        i13++;
                    }
                    Arrays.sort(iArr);
                    while (i12 < size) {
                        int i14 = iArr[i12];
                        Object obj4 = mapFieldLiteD.get(Integer.valueOf(i14));
                        codedOutputStream.writeTag(i10, 2);
                        codedOutputStream.writeUInt32NoTag(MapEntryLite.computeSerializedSize(bVarB, Integer.valueOf(i14), obj4));
                        MapEntryLite.writeTo(codedOutputStream, bVarB, Integer.valueOf(i14), obj4);
                        i12++;
                    }
                    return;
                case 7:
                case 8:
                case 9:
                case 10:
                case 11:
                    int size2 = mapFieldLiteD.size();
                    long[] jArr = new long[size2];
                    Iterator<K> it2 = mapFieldLiteD.keySet().iterator();
                    int i15 = 0;
                    while (it2.hasNext()) {
                        jArr[i15] = ((Long) it2.next()).longValue();
                        i15++;
                    }
                    Arrays.sort(jArr);
                    while (i12 < size2) {
                        long j = jArr[i12];
                        Object obj5 = mapFieldLiteD.get(Long.valueOf(j));
                        codedOutputStream.writeTag(i10, 2);
                        codedOutputStream.writeUInt32NoTag(MapEntryLite.computeSerializedSize(bVarB, Long.valueOf(j), obj5));
                        MapEntryLite.writeTo(codedOutputStream, bVarB, Long.valueOf(j), obj5);
                        i12++;
                    }
                    return;
                case 12:
                    int size3 = mapFieldLiteD.size();
                    String[] strArr = new String[size3];
                    Iterator<K> it3 = mapFieldLiteD.keySet().iterator();
                    int i16 = 0;
                    while (it3.hasNext()) {
                        strArr[i16] = (String) it3.next();
                        i16++;
                    }
                    Arrays.sort(strArr);
                    while (i12 < size3) {
                        String str = strArr[i12];
                        Object obj6 = mapFieldLiteD.get(str);
                        codedOutputStream.writeTag(i10, 2);
                        codedOutputStream.writeUInt32NoTag(MapEntryLite.computeSerializedSize(bVarB, str, obj6));
                        MapEntryLite.writeTo(codedOutputStream, bVarB, str, obj6);
                        i12++;
                    }
                    return;
                default:
                    throw new IllegalArgumentException("does not support key type: " + bVarB.f12439a);
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:9:0x0022  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // com.google.protobuf.r0
    public final void a(T t10, T t11) {
        Object obj;
        k(t10);
        t11.getClass();
        int i10 = 0;
        Object obj2 = t10;
        while (true) {
            int[] iArr = this.f12487a;
            if (i10 >= iArr.length) {
                break;
            }
            int iU = U(i10);
            long j = 1048575 & iU;
            int i11 = iArr[i10];
            switch (T(iU)) {
                case 0:
                    if (!r(i10, t11)) {
                        obj = obj2;
                    } else {
                        x0.e eVar = x0.f12606c;
                        obj = obj2;
                        eVar.r(obj, j, eVar.h(t11, j));
                        O(i10, obj);
                    }
                    break;
                case 1:
                    if (r(i10, t11)) {
                        x0.e eVar2 = x0.f12606c;
                        eVar2.s(obj2, j, eVar2.i(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 2:
                    if (r(i10, t11)) {
                        x0.r(obj2, j, x0.f12606c.l(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 3:
                    if (r(i10, t11)) {
                        x0.r(obj2, j, x0.f12606c.l(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 4:
                    if (r(i10, t11)) {
                        x0.q(obj2, j, x0.f12606c.j(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 5:
                    if (r(i10, t11)) {
                        x0.r(obj2, j, x0.f12606c.l(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 6:
                    if (r(i10, t11)) {
                        x0.q(obj2, j, x0.f12606c.j(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 7:
                    if (r(i10, t11)) {
                        x0.e eVar3 = x0.f12606c;
                        eVar3.o(obj2, j, eVar3.e(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 8:
                    if (r(i10, t11)) {
                        x0.s(j, obj2, x0.f12606c.m(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 9:
                    w(i10, obj2, t11);
                    obj = obj2;
                    break;
                case 10:
                    if (r(i10, t11)) {
                        x0.s(j, obj2, x0.f12606c.m(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 11:
                    if (r(i10, t11)) {
                        x0.q(obj2, j, x0.f12606c.j(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 12:
                    if (r(i10, t11)) {
                        x0.q(obj2, j, x0.f12606c.j(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 13:
                    if (r(i10, t11)) {
                        x0.q(obj2, j, x0.f12606c.j(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 14:
                    if (r(i10, t11)) {
                        x0.r(obj2, j, x0.f12606c.l(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 15:
                    if (r(i10, t11)) {
                        x0.q(obj2, j, x0.f12606c.j(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 16:
                    if (r(i10, t11)) {
                        x0.r(obj2, j, x0.f12606c.l(t11, j));
                        O(i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 17:
                    w(i10, obj2, t11);
                    obj = obj2;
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
                    this.f12498m.b(j, obj2, t11);
                    obj = obj2;
                    break;
                case 50:
                    Class<?> cls = s0.f12560a;
                    x0.e eVar4 = x0.f12606c;
                    x0.s(j, obj2, this.f12501p.a(eVar4.m(obj2, j), eVar4.m(t11, j)));
                    obj = obj2;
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
                    if (u(i11, i10, t11)) {
                        x0.s(j, obj2, x0.f12606c.m(t11, j));
                        P(i11, i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 60:
                    x(i10, obj2, t11);
                    obj = obj2;
                    break;
                case 61:
                case 62:
                case 63:
                case 64:
                case 65:
                case 66:
                case 67:
                    if (u(i11, i10, t11)) {
                        x0.s(j, obj2, x0.f12606c.m(t11, j));
                        P(i11, i10, obj2);
                    }
                    obj = obj2;
                    break;
                case 68:
                    x(i10, obj2, t11);
                    obj = obj2;
                    break;
                default:
                    obj = obj2;
                    break;
            }
            i10 += 3;
            obj2 = obj;
        }
        Object obj3 = obj2;
        Class<?> cls2 = s0.f12560a;
        v0<?, ?> v0Var = this.f12499n;
        v0Var.o(obj3, v0Var.k(v0Var.g(obj3), v0Var.g(t11)));
        if (this.f12492f) {
            j<?> jVar = this.f12500o;
            FieldSet fieldSetC = jVar.c(t11);
            if (fieldSetC.f12402a.isEmpty()) {
                return;
            }
            jVar.d(obj3).n(fieldSetC);
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0069  */
    /* JADX WARN: Code duplicated, block: B:27:0x006f  */
    /* JADX WARN: Code duplicated, block: B:40:0x007c A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.protobuf.r0
    public final void b(T t10) {
        if (t(t10)) {
            if (t10 instanceof GeneratedMessageLite) {
                GeneratedMessageLite generatedMessageLite = (GeneratedMessageLite) t10;
                generatedMessageLite.clearMemoizedSerializedSize();
                generatedMessageLite.clearMemoizedHashCode();
                generatedMessageLite.markImmutable();
            }
            int[] iArr = this.f12487a;
            int length = iArr.length;
            for (int i10 = 0; i10 < length; i10 += 3) {
                int iU = U(i10);
                long j = 1048575 & iU;
                int iT = T(iU);
                if (iT != 9) {
                    if (iT != 60 && iT != 68) {
                        switch (iT) {
                            case 17:
                                if (r(i10, t10)) {
                                    p(i10).b(f12486r.getObject(t10, j));
                                }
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
                                this.f12498m.a(t10, j);
                                break;
                            case 50:
                                Unsafe unsafe = f12486r;
                                Object object = unsafe.getObject(t10, j);
                                if (object != null) {
                                    unsafe.putObject(t10, j, this.f12501p.e(object));
                                }
                                break;
                        }
                    } else if (u(iArr[i10], i10, t10)) {
                        p(i10).b(f12486r.getObject(t10, j));
                    }
                } else if (r(i10, t10)) {
                    p(i10).b(f12486r.getObject(t10, j));
                }
            }
            this.f12499n.j(t10);
            if (this.f12492f) {
                this.f12500o.f(t10);
            }
        }
    }

    @Override // com.google.protobuf.r0
    public final boolean c(T t10) {
        int i10;
        int i11;
        int i12 = 1048575;
        int i13 = 0;
        int i14 = 0;
        while (i14 < this.j) {
            int i15 = this.f12495i[i14];
            int[] iArr = this.f12487a;
            int i16 = iArr[i15];
            int iU = U(i15);
            int i17 = iArr[i15 + 2];
            int i18 = i17 & 1048575;
            int i19 = 1 << (i17 >>> 20);
            if (i18 != i12) {
                if (i18 != 1048575) {
                    i13 = f12486r.getInt(t10, i18);
                }
                i11 = i13;
                i10 = i18;
            } else {
                int i20 = i13;
                i10 = i12;
                i11 = i20;
            }
            if ((268435456 & iU) == 0 || s(t10, i15, i10, i11, i19)) {
                int iT = T(iU);
                if (iT == 9 || iT == 17) {
                    if (!s(t10, i15, i10, i11, i19)) {
                        continue;
                    } else if (!p(i15).c(x0.f12606c.m(t10, iU & 1048575))) {
                    }
                    i14++;
                    i12 = i10;
                    i13 = i11;
                } else {
                    if (iT != 27) {
                        if (iT == 60 || iT == 68) {
                            if (!u(i16, i15, t10)) {
                                continue;
                            } else if (!p(i15).c(x0.f12606c.m(t10, iU & 1048575))) {
                            }
                            i14++;
                            i12 = i10;
                            i13 = i11;
                        } else if (iT != 49) {
                            if (iT != 50) {
                                continue;
                            } else {
                                Object objM = x0.f12606c.m(t10, iU & 1048575);
                                y yVar = this.f12501p;
                                MapFieldLite mapFieldLiteD = yVar.d(objM);
                                if (!mapFieldLiteD.isEmpty() && yVar.b(o(i15)).f12441c.getJavaType() == WireFormat.JavaType.MESSAGE) {
                                    r0 r0VarA = null;
                                    for (Object obj : mapFieldLiteD.values()) {
                                        if (r0VarA == null) {
                                            r0VarA = m0.f12528c.a(obj.getClass());
                                        }
                                        if (!r0VarA.c(obj)) {
                                        }
                                    }
                                }
                            }
                            i14++;
                            i12 = i10;
                            i13 = i11;
                        }
                    }
                    List list = (List) x0.f12606c.m(t10, iU & 1048575);
                    if (list.isEmpty()) {
                        continue;
                    } else {
                        r0 r0VarP = p(i15);
                        for (int i21 = 0; i21 < list.size(); i21++) {
                            if (r0VarP.c(list.get(i21))) {
                            }
                        }
                    }
                    i14++;
                    i12 = i10;
                    i13 = i11;
                }
            }
        }
        return !this.f12492f || this.f12500o.c(t10).j();
    }

    /* JADX WARN: Code duplicated, block: B:19:0x005f  */
    @Override // com.google.protobuf.r0
    public final void d(MessageLite messageLite, Writer writer) throws IOException {
        Iterator it;
        Map.Entry<?, ?> entry;
        g gVar = (g) writer;
        gVar.getClass();
        if (Writer.FieldOrder.ASCENDING != Writer.FieldOrder.DESCENDING) {
            V(messageLite, writer);
            return;
        }
        j<?> jVar = this.f12500o;
        int[] iArr = this.f12487a;
        v0<?, ?> v0Var = this.f12499n;
        v0Var.r(v0Var.g(messageLite), writer);
        if (this.f12492f) {
            FieldSet fieldSetC = jVar.c(messageLite);
            if (fieldSetC.f12402a.isEmpty()) {
                it = null;
                entry = null;
            } else {
                t0 t0Var = fieldSetC.f12402a;
                if (fieldSetC.f12404c) {
                    if (t0Var.f12579g == null) {
                        t0Var.f12579g = new u0.b();
                    }
                    it = new LazyField.b(t0Var.f12579g.iterator());
                } else {
                    if (t0Var.f12579g == null) {
                        t0Var.f12579g = new u0.b();
                    }
                    it = t0Var.f12579g.iterator();
                }
                entry = (Map.Entry) it.next();
            }
        } else {
            it = null;
            entry = null;
        }
        for (int length = iArr.length - 3; length >= 0; length -= 3) {
            int iU = U(length);
            int i10 = iArr[length];
            while (entry != null && jVar.a(entry) > i10) {
                jVar.j(writer, entry);
                entry = it.hasNext() ? (Map.Entry) it.next() : null;
            }
            switch (T(iU)) {
                case 0:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeDouble(i10, x0.f12606c.h(messageLite, iU & 1048575));
                    }
                    break;
                case 1:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeFloat(i10, x0.f12606c.i(messageLite, iU & 1048575));
                    }
                    break;
                case 2:
                    if (r(length, messageLite)) {
                        gVar.f(i10, x0.f12606c.l(messageLite, iU & 1048575));
                    }
                    break;
                case 3:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeUInt64(i10, x0.f12606c.l(messageLite, iU & 1048575));
                    }
                    break;
                case 4:
                    if (r(length, messageLite)) {
                        gVar.e(i10, x0.f12606c.j(messageLite, iU & 1048575));
                    }
                    break;
                case 5:
                    if (r(length, messageLite)) {
                        gVar.c(i10, x0.f12606c.l(messageLite, iU & 1048575));
                    }
                    break;
                case 6:
                    if (r(length, messageLite)) {
                        gVar.b(i10, x0.f12606c.j(messageLite, iU & 1048575));
                    }
                    break;
                case 7:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeBool(i10, x0.f12606c.e(messageLite, iU & 1048575));
                    }
                    break;
                case 8:
                    if (r(length, messageLite)) {
                        X(i10, x0.f12606c.m(messageLite, iU & 1048575), writer);
                    }
                    break;
                case 9:
                    if (r(length, messageLite)) {
                        gVar.g(i10, x0.f12606c.m(messageLite, iU & 1048575), p(length));
                    }
                    break;
                case 10:
                    if (r(length, messageLite)) {
                        gVar.a(i10, (ByteString) x0.f12606c.m(messageLite, iU & 1048575));
                    }
                    break;
                case 11:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeUInt32(i10, x0.f12606c.j(messageLite, iU & 1048575));
                    }
                    break;
                case 12:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeEnum(i10, x0.f12606c.j(messageLite, iU & 1048575));
                    }
                    break;
                case 13:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeSFixed32(i10, x0.f12606c.j(messageLite, iU & 1048575));
                    }
                    break;
                case 14:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeSFixed64(i10, x0.f12606c.l(messageLite, iU & 1048575));
                    }
                    break;
                case 15:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeSInt32(i10, x0.f12606c.j(messageLite, iU & 1048575));
                    }
                    break;
                case 16:
                    if (r(length, messageLite)) {
                        gVar.f12512a.writeSInt64(i10, x0.f12606c.l(messageLite, iU & 1048575));
                    }
                    break;
                case 17:
                    if (r(length, messageLite)) {
                        gVar.d(i10, x0.f12606c.m(messageLite, iU & 1048575), p(length));
                    }
                    break;
                case 18:
                    s0.p(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 19:
                    s0.t(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 20:
                    s0.w(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 21:
                    s0.E(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 22:
                    s0.v(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 23:
                    s0.s(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 24:
                    s0.r(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 25:
                    s0.n(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 26:
                    s0.C(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer);
                    break;
                case 27:
                    s0.x(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, p(length));
                    break;
                case 28:
                    s0.o(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer);
                    break;
                case 29:
                    s0.D(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 30:
                    s0.q(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 31:
                    s0.y(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 32:
                    s0.z(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 33:
                    s0.A(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 34:
                    s0.B(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, false);
                    break;
                case 35:
                    s0.p(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 36:
                    s0.t(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 37:
                    s0.w(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 38:
                    s0.E(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 39:
                    s0.v(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 40:
                    s0.s(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 41:
                    s0.r(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 42:
                    s0.n(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 43:
                    s0.D(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 44:
                    s0.q(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 45:
                    s0.y(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 46:
                    s0.z(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 47:
                    s0.A(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 48:
                    s0.B(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, true);
                    break;
                case 49:
                    s0.u(iArr[length], (List) x0.f12606c.m(messageLite, iU & 1048575), writer, p(length));
                    break;
                case 50:
                    W(writer, i10, x0.f12606c.m(messageLite, iU & 1048575), length);
                    break;
                case 51:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeDouble(i10, ((Double) x0.f12606c.m(messageLite, iU & 1048575)).doubleValue());
                    }
                    break;
                case 52:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeFloat(i10, ((Float) x0.f12606c.m(messageLite, iU & 1048575)).floatValue());
                    }
                    break;
                case 53:
                    if (u(i10, length, messageLite)) {
                        gVar.f(i10, E(messageLite, iU & 1048575));
                    }
                    break;
                case 54:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeUInt64(i10, E(messageLite, iU & 1048575));
                    }
                    break;
                case 55:
                    if (u(i10, length, messageLite)) {
                        gVar.e(i10, D(messageLite, iU & 1048575));
                    }
                    break;
                case 56:
                    if (u(i10, length, messageLite)) {
                        gVar.c(i10, E(messageLite, iU & 1048575));
                    }
                    break;
                case 57:
                    if (u(i10, length, messageLite)) {
                        gVar.b(i10, D(messageLite, iU & 1048575));
                    }
                    break;
                case 58:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeBool(i10, ((Boolean) x0.f12606c.m(messageLite, iU & 1048575)).booleanValue());
                    }
                    break;
                case 59:
                    if (u(i10, length, messageLite)) {
                        X(i10, x0.f12606c.m(messageLite, iU & 1048575), writer);
                    }
                    break;
                case 60:
                    if (u(i10, length, messageLite)) {
                        gVar.g(i10, x0.f12606c.m(messageLite, iU & 1048575), p(length));
                    }
                    break;
                case 61:
                    if (u(i10, length, messageLite)) {
                        gVar.a(i10, (ByteString) x0.f12606c.m(messageLite, iU & 1048575));
                    }
                    break;
                case 62:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeUInt32(i10, D(messageLite, iU & 1048575));
                    }
                    break;
                case 63:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeEnum(i10, D(messageLite, iU & 1048575));
                    }
                    break;
                case 64:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeSFixed32(i10, D(messageLite, iU & 1048575));
                    }
                    break;
                case 65:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeSFixed64(i10, E(messageLite, iU & 1048575));
                    }
                    break;
                case 66:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeSInt32(i10, D(messageLite, iU & 1048575));
                    }
                    break;
                case 67:
                    if (u(i10, length, messageLite)) {
                        gVar.f12512a.writeSInt64(i10, E(messageLite, iU & 1048575));
                    }
                    break;
                case 68:
                    if (u(i10, length, messageLite)) {
                        gVar.d(i10, x0.f12606c.m(messageLite, iU & 1048575), p(length));
                    }
                    break;
            }
        }
        while (entry != null) {
            jVar.j(writer, entry);
            entry = it.hasNext() ? (Map.Entry) it.next() : null;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:166:0x0375  */
    /* JADX WARN: Code duplicated, block: B:311:0x0687 A[PHI: r0 r1
      0x0687: PHI (r0v2 com.google.protobuf.e0) = 
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v26 com.google.protobuf.e0)
      (r0v32 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
      (r0v1 com.google.protobuf.e0)
     binds: [B:21:0x0057, B:309:0x067d, B:275:0x05d7, B:261:0x0593, B:253:0x056e, B:246:0x0548, B:160:0x0355, B:155:0x0335, B:150:0x0315, B:145:0x02f9, B:140:0x02dd, B:135:0x02c1, B:130:0x02a1, B:125:0x0281, B:120:0x0263, B:115:0x0248, B:110:0x022d, B:105:0x020e, B:100:0x01ef, B:94:0x01cf, B:83:0x0181, B:80:0x0174, B:77:0x0164, B:74:0x0154, B:71:0x0144, B:68:0x0138, B:65:0x012c, B:62:0x011f, B:55:0x00ff, B:49:0x00db, B:46:0x00ca, B:43:0x00bb, B:40:0x00ac, B:37:0x00a1, B:34:0x0096, B:31:0x0087, B:28:0x0078, B:24:0x0060] A[DONT_GENERATE, DONT_INLINE]
      0x0687: PHI (r1v5 com.google.protobuf.AbstractMessageLite) = 
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v6 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
      (r1v1 com.google.protobuf.AbstractMessageLite)
     binds: [B:21:0x0057, B:309:0x067d, B:275:0x05d7, B:261:0x0593, B:253:0x056e, B:246:0x0548, B:160:0x0355, B:155:0x0335, B:150:0x0315, B:145:0x02f9, B:140:0x02dd, B:135:0x02c1, B:130:0x02a1, B:125:0x0281, B:120:0x0263, B:115:0x0248, B:110:0x022d, B:105:0x020e, B:100:0x01ef, B:94:0x01cf, B:83:0x0181, B:80:0x0174, B:77:0x0164, B:74:0x0154, B:71:0x0144, B:68:0x0138, B:65:0x012c, B:62:0x011f, B:55:0x00ff, B:49:0x00db, B:46:0x00ca, B:43:0x00bb, B:40:0x00ac, B:37:0x00a1, B:34:0x0096, B:31:0x0087, B:28:0x0078, B:24:0x0060] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // com.google.protobuf.r0
    public final int e(AbstractMessageLite abstractMessageLite) {
        int i10;
        int iComputeDoubleSize;
        int iComputeFloatSize;
        int iComputeInt64Size;
        int iComputeTagSize;
        int size;
        int i11;
        int iComputeTagSize2;
        int iComputeTagSize3;
        int size2;
        int iComputeTagSize4;
        int iComputeUInt32SizeNoTag;
        int iComputeGroupSize;
        e0 e0Var = this;
        AbstractMessageLite abstractMessageLite2 = abstractMessageLite;
        Unsafe unsafe = f12486r;
        int i12 = 1048575;
        int i13 = 0;
        int i14 = 1048575;
        int i15 = 0;
        int iComputeBytesSize = 0;
        while (true) {
            int[] iArr = e0Var.f12487a;
            if (i13 >= iArr.length) {
                break;
            }
            int iU = e0Var.U(i13);
            int iT = T(iU);
            int i16 = iArr[i13];
            int i17 = iArr[i13 + 2];
            int i18 = i17 & i12;
            if (iT <= 17) {
                if (i18 != i14) {
                    i15 = i18 == i12 ? 0 : unsafe.getInt(abstractMessageLite2, i18);
                    i14 = i18;
                }
                i10 = 1 << (i17 >>> 20);
            } else {
                i10 = 0;
            }
            int i19 = iComputeBytesSize;
            long j = iU & i12;
            if (iT < FieldType.DOUBLE_LIST_PACKED.id() || iT > FieldType.SINT64_LIST_PACKED.id()) {
                i18 = 0;
            }
            boolean z10 = e0Var.f12494h;
            switch (iT) {
                case 0:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeDoubleSize = CodedOutputStream.computeDoubleSize(i16, 0.0d);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 1:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeFloatSize = CodedOutputStream.computeFloatSize(i16, 0.0f);
                        iComputeBytesSize = iComputeFloatSize + i19;
                        e0Var = this;
                        abstractMessageLite2 = abstractMessageLite;
                    }
                    e0Var = this;
                    abstractMessageLite2 = abstractMessageLite;
                    iComputeBytesSize = i19;
                    break;
                case 2:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeInt64Size(i16, unsafe.getLong(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 3:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeUInt64Size(i16, unsafe.getLong(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 4:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeInt32Size(i16, unsafe.getInt(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 5:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeFloatSize = CodedOutputStream.computeFixed64Size(i16, 0L);
                        iComputeBytesSize = iComputeFloatSize + i19;
                        e0Var = this;
                        abstractMessageLite2 = abstractMessageLite;
                    }
                    e0Var = this;
                    abstractMessageLite2 = abstractMessageLite;
                    iComputeBytesSize = i19;
                    break;
                case 6:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeFloatSize = CodedOutputStream.computeFixed32Size(i16, 0);
                        iComputeBytesSize = iComputeFloatSize + i19;
                        e0Var = this;
                        abstractMessageLite2 = abstractMessageLite;
                    }
                    e0Var = this;
                    abstractMessageLite2 = abstractMessageLite;
                    iComputeBytesSize = i19;
                    break;
                case 7:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeFloatSize = CodedOutputStream.computeBoolSize(i16, true);
                        iComputeBytesSize = iComputeFloatSize + i19;
                        e0Var = this;
                        abstractMessageLite2 = abstractMessageLite;
                    }
                    e0Var = this;
                    abstractMessageLite2 = abstractMessageLite;
                    iComputeBytesSize = i19;
                    break;
                case 8:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        Object object = unsafe.getObject(abstractMessageLite2, j);
                        iComputeBytesSize = (object instanceof ByteString ? CodedOutputStream.computeBytesSize(i16, (ByteString) object) : CodedOutputStream.computeStringSize(i16, (String) object)) + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 9:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        Object object2 = unsafe.getObject(abstractMessageLite2, j);
                        r0 r0VarP = e0Var.p(i13);
                        Class<?> cls = s0.f12560a;
                        iComputeDoubleSize = object2 instanceof LazyFieldLite ? CodedOutputStream.computeLazyFieldSize(i16, (LazyFieldLite) object2) : CodedOutputStream.computeMessageSize(i16, (MessageLite) object2, r0VarP);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 10:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeBytesSize(i16, (ByteString) unsafe.getObject(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 11:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeUInt32Size(i16, unsafe.getInt(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 12:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeEnumSize(i16, unsafe.getInt(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 13:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeFloatSize = CodedOutputStream.computeSFixed32Size(i16, 0);
                        iComputeBytesSize = iComputeFloatSize + i19;
                        e0Var = this;
                        abstractMessageLite2 = abstractMessageLite;
                    }
                    e0Var = this;
                    abstractMessageLite2 = abstractMessageLite;
                    iComputeBytesSize = i19;
                    break;
                case 14:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeFloatSize = CodedOutputStream.computeSFixed64Size(i16, 0L);
                        iComputeBytesSize = iComputeFloatSize + i19;
                        e0Var = this;
                        abstractMessageLite2 = abstractMessageLite;
                    }
                    e0Var = this;
                    abstractMessageLite2 = abstractMessageLite;
                    iComputeBytesSize = i19;
                    break;
                case 15:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeSInt32Size(i16, unsafe.getInt(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 16:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeInt64Size = CodedOutputStream.computeSInt64Size(i16, unsafe.getLong(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeInt64Size + i19;
                        e0Var = this;
                    }
                    e0Var = this;
                    iComputeBytesSize = i19;
                    break;
                case 17:
                    if (e0Var.s(abstractMessageLite2, i13, i14, i15, i10)) {
                        iComputeDoubleSize = CodedOutputStream.computeGroupSize(i16, (MessageLite) unsafe.getObject(abstractMessageLite2, j), e0Var.p(i13));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 18:
                    iComputeDoubleSize = s0.c(i16, (List) unsafe.getObject(abstractMessageLite2, j));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 19:
                    iComputeDoubleSize = s0.b(i16, (List) unsafe.getObject(abstractMessageLite2, j));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 20:
                    List list = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls2 = s0.f12560a;
                    if (list.size() == 0) {
                        iComputeTagSize = 0;
                    } else {
                        iComputeTagSize = (CodedOutputStream.computeTagSize(i16) * list.size()) + s0.e(list);
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 21:
                    List list2 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls3 = s0.f12560a;
                    size = list2.size();
                    if (size == 0) {
                        iComputeTagSize = 0;
                    } else {
                        i11 = s0.i(list2);
                        iComputeTagSize2 = CodedOutputStream.computeTagSize(i16);
                        iComputeTagSize = (iComputeTagSize2 * size) + i11;
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 22:
                    List list3 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls4 = s0.f12560a;
                    size = list3.size();
                    if (size == 0) {
                        iComputeTagSize = 0;
                    } else {
                        i11 = s0.d(list3);
                        iComputeTagSize2 = CodedOutputStream.computeTagSize(i16);
                        iComputeTagSize = (iComputeTagSize2 * size) + i11;
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 23:
                    iComputeDoubleSize = s0.c(i16, (List) unsafe.getObject(abstractMessageLite2, j));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 24:
                    iComputeDoubleSize = s0.b(i16, (List) unsafe.getObject(abstractMessageLite2, j));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 25:
                    List list4 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls5 = s0.f12560a;
                    int size3 = list4.size();
                    iComputeBytesSize = i19 + (size3 == 0 ? 0 : CodedOutputStream.computeBoolSize(i16, true) * size3);
                    break;
                case 26:
                    List list5 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls6 = s0.f12560a;
                    int size4 = list5.size();
                    if (size4 == 0) {
                        iComputeTagSize = 0;
                    } else {
                        iComputeTagSize = CodedOutputStream.computeTagSize(i16) * size4;
                        if (list5 instanceof LazyStringList) {
                            LazyStringList lazyStringList = (LazyStringList) list5;
                            for (int i20 = 0; i20 < size4; i20++) {
                                Object raw = lazyStringList.getRaw(i20);
                                iComputeTagSize = (raw instanceof ByteString ? CodedOutputStream.computeBytesSizeNoTag((ByteString) raw) : CodedOutputStream.computeStringSizeNoTag((String) raw)) + iComputeTagSize;
                            }
                        } else {
                            for (int i21 = 0; i21 < size4; i21++) {
                                Object obj = list5.get(i21);
                                iComputeTagSize = (obj instanceof ByteString ? CodedOutputStream.computeBytesSizeNoTag((ByteString) obj) : CodedOutputStream.computeStringSizeNoTag((String) obj)) + iComputeTagSize;
                            }
                        }
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 27:
                    List list6 = (List) unsafe.getObject(abstractMessageLite2, j);
                    r0 r0VarP2 = e0Var.p(i13);
                    Class<?> cls7 = s0.f12560a;
                    int size5 = list6.size();
                    if (size5 == 0) {
                        iComputeTagSize3 = 0;
                    } else {
                        iComputeTagSize3 = CodedOutputStream.computeTagSize(i16) * size5;
                        for (int i22 = 0; i22 < size5; i22++) {
                            Object obj2 = list6.get(i22);
                            iComputeTagSize3 = (obj2 instanceof LazyFieldLite ? CodedOutputStream.computeLazyFieldSizeNoTag((LazyFieldLite) obj2) : CodedOutputStream.computeMessageSizeNoTag((MessageLite) obj2, r0VarP2)) + iComputeTagSize3;
                        }
                    }
                    iComputeBytesSize = i19 + iComputeTagSize3;
                    break;
                case 28:
                    List list7 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls8 = s0.f12560a;
                    int size6 = list7.size();
                    if (size6 == 0) {
                        iComputeTagSize = 0;
                    } else {
                        iComputeTagSize = CodedOutputStream.computeTagSize(i16) * size6;
                        for (int i23 = 0; i23 < list7.size(); i23++) {
                            iComputeTagSize += CodedOutputStream.computeBytesSizeNoTag((ByteString) list7.get(i23));
                        }
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 29:
                    List list8 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls9 = s0.f12560a;
                    size = list8.size();
                    if (size == 0) {
                        iComputeTagSize = 0;
                    } else {
                        i11 = s0.h(list8);
                        iComputeTagSize2 = CodedOutputStream.computeTagSize(i16);
                        iComputeTagSize = (iComputeTagSize2 * size) + i11;
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 30:
                    List list9 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls10 = s0.f12560a;
                    size = list9.size();
                    if (size == 0) {
                        iComputeTagSize = 0;
                    } else {
                        i11 = s0.a(list9);
                        iComputeTagSize2 = CodedOutputStream.computeTagSize(i16);
                        iComputeTagSize = (iComputeTagSize2 * size) + i11;
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 31:
                    iComputeDoubleSize = s0.b(i16, (List) unsafe.getObject(abstractMessageLite2, j));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 32:
                    iComputeDoubleSize = s0.c(i16, (List) unsafe.getObject(abstractMessageLite2, j));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 33:
                    List list10 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls11 = s0.f12560a;
                    size = list10.size();
                    if (size == 0) {
                        iComputeTagSize = 0;
                    } else {
                        i11 = s0.f(list10);
                        iComputeTagSize2 = CodedOutputStream.computeTagSize(i16);
                        iComputeTagSize = (iComputeTagSize2 * size) + i11;
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 34:
                    List list11 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls12 = s0.f12560a;
                    size = list11.size();
                    if (size == 0) {
                        iComputeTagSize = 0;
                    } else {
                        i11 = s0.g(list11);
                        iComputeTagSize2 = CodedOutputStream.computeTagSize(i16);
                        iComputeTagSize = (iComputeTagSize2 * size) + i11;
                    }
                    iComputeBytesSize = i19 + iComputeTagSize;
                    break;
                case 35:
                    List list12 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls13 = s0.f12560a;
                    size2 = list12.size() * 8;
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 36:
                    List list13 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls14 = s0.f12560a;
                    size2 = list13.size() * 4;
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 37:
                    size2 = s0.e((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 38:
                    size2 = s0.i((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 39:
                    size2 = s0.d((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 40:
                    List list14 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls15 = s0.f12560a;
                    size2 = list14.size() * 8;
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 41:
                    List list15 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls16 = s0.f12560a;
                    size2 = list15.size() * 4;
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 42:
                    List list16 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls17 = s0.f12560a;
                    size2 = list16.size();
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 43:
                    size2 = s0.h((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 44:
                    size2 = s0.a((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 45:
                    List list17 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls18 = s0.f12560a;
                    size2 = list17.size() * 4;
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 46:
                    List list18 = (List) unsafe.getObject(abstractMessageLite2, j);
                    Class<?> cls19 = s0.f12560a;
                    size2 = list18.size() * 8;
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 47:
                    size2 = s0.f((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 48:
                    size2 = s0.g((List) unsafe.getObject(abstractMessageLite2, j));
                    if (size2 > 0) {
                        if (z10) {
                            unsafe.putInt(abstractMessageLite2, i18, size2);
                        }
                        iComputeTagSize4 = CodedOutputStream.computeTagSize(i16);
                        iComputeUInt32SizeNoTag = CodedOutputStream.computeUInt32SizeNoTag(size2);
                        iComputeBytesSize = iComputeUInt32SizeNoTag + iComputeTagSize4 + size2 + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 49:
                    List list19 = (List) unsafe.getObject(abstractMessageLite2, j);
                    r0 r0VarP3 = e0Var.p(i13);
                    Class<?> cls20 = s0.f12560a;
                    int size7 = list19.size();
                    if (size7 == 0) {
                        iComputeGroupSize = 0;
                    } else {
                        iComputeGroupSize = 0;
                        for (int i24 = 0; i24 < size7; i24++) {
                            iComputeGroupSize += CodedOutputStream.computeGroupSize(i16, (MessageLite) list19.get(i24), r0VarP3);
                        }
                    }
                    iComputeBytesSize = i19 + iComputeGroupSize;
                    break;
                case 50:
                    iComputeDoubleSize = e0Var.f12501p.g(i16, unsafe.getObject(abstractMessageLite2, j), e0Var.o(i13));
                    iComputeBytesSize = iComputeDoubleSize + i19;
                    break;
                case 51:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeDoubleSize(i16, 0.0d);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 52:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeFloatSize(i16, 0.0f);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 53:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeInt64Size(i16, E(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 54:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeUInt64Size(i16, E(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 55:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeInt32Size(i16, D(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 56:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeFixed64Size(i16, 0L);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 57:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeFixed32Size(i16, 0);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 58:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeBoolSize(i16, true);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 59:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        Object object3 = unsafe.getObject(abstractMessageLite2, j);
                        iComputeBytesSize = (object3 instanceof ByteString ? CodedOutputStream.computeBytesSize(i16, (ByteString) object3) : CodedOutputStream.computeStringSize(i16, (String) object3)) + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 60:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        Object object4 = unsafe.getObject(abstractMessageLite2, j);
                        r0 r0VarP4 = e0Var.p(i13);
                        Class<?> cls21 = s0.f12560a;
                        iComputeDoubleSize = object4 instanceof LazyFieldLite ? CodedOutputStream.computeLazyFieldSize(i16, (LazyFieldLite) object4) : CodedOutputStream.computeMessageSize(i16, (MessageLite) object4, r0VarP4);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 61:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeBytesSize(i16, (ByteString) unsafe.getObject(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 62:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeUInt32Size(i16, D(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 63:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeEnumSize(i16, D(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 64:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeSFixed32Size(i16, 0);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 65:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeSFixed64Size(i16, 0L);
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 66:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeSInt32Size(i16, D(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 67:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeSInt64Size(i16, E(abstractMessageLite2, j));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                case 68:
                    if (e0Var.u(i16, i13, abstractMessageLite2)) {
                        iComputeDoubleSize = CodedOutputStream.computeGroupSize(i16, (MessageLite) unsafe.getObject(abstractMessageLite2, j), e0Var.p(i13));
                        iComputeBytesSize = iComputeDoubleSize + i19;
                    } else {
                        iComputeBytesSize = i19;
                    }
                    break;
                default:
                    iComputeBytesSize = i19;
                    break;
            }
            i13 += 3;
            i12 = 1048575;
        }
        v0<?, ?> v0Var = e0Var.f12499n;
        int iH = v0Var.h(v0Var.g(abstractMessageLite2)) + iComputeBytesSize;
        return e0Var.f12492f ? e0Var.f12500o.c(abstractMessageLite2).i() + iH : iH;
    }

    /* JADX WARN: Code duplicated, block: B:272:0x0856 A[Catch: all -> 0x085d, TryCatch #43 {all -> 0x085d, blocks: (B:270:0x0851, B:272:0x0856, B:276:0x0860), top: B:345:0x0851 }] */
    /* JADX WARN: Code duplicated, block: B:280:0x086b A[LOOP:2: B:279:0x0869->B:280:0x086b, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:283:0x087d  */
    /* JADX WARN: Code duplicated, block: B:292:0x0898 A[LOOP:3: B:291:0x0896->B:292:0x0898, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:294:0x08a7  */
    /* JADX WARN: Code duplicated, block: B:366:0x0866 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:380:? A[RETURN, SYNTHETIC] */
    @Override // com.google.protobuf.r0
    public final void f(Object obj, f fVar, ExtensionRegistryLite extensionRegistryLite) throws Throwable {
        Object obj2;
        Object objM;
        int i10;
        Object obj3;
        v0<?, ?> v0Var;
        v0<?, ?> v0Var2;
        Object objM2;
        e0 e0Var;
        f fVar2;
        Object objM3;
        int i11;
        v0<?, ?> v0Var3;
        Object obj4;
        v0<?, ?> v0Var4;
        e0 e0Var2 = this;
        ExtensionRegistryLite extensionRegistryLite2 = extensionRegistryLite;
        extensionRegistryLite2.getClass();
        k(obj);
        v0<?, ?> v0Var5 = e0Var2.f12499n;
        int[] iArr = e0Var2.f12495i;
        int i12 = e0Var2.f12496k;
        int i13 = e0Var2.j;
        Object objF = null;
        FieldSet fieldSetD = null;
        while (true) {
            try {
                int iA = fVar.a();
                try {
                    int iQ = (iA < e0Var2.f12489c || iA > e0Var2.f12490d) ? -1 : e0Var2.Q(iA, 0);
                    if (iQ >= 0) {
                        obj2 = obj;
                        v0Var2 = v0Var5;
                        obj3 = objF;
                        ExtensionRegistryLite extensionRegistryLite3 = extensionRegistryLite2;
                        try {
                            int iU = e0Var2.U(iQ);
                            try {
                                int iT = T(iU);
                                v vVar = e0Var2.f12498m;
                                switch (iT) {
                                    case 0:
                                        int i14 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        e0Var = e0Var2;
                                        fVar2 = fVar;
                                        long jC = C(iU);
                                        fVar2.x(1);
                                        obj4 = obj2;
                                        try {
                                            x0.f12606c.r(obj4, jC, fVar2.f12503a.readDouble());
                                            e0Var.O(i14, obj4);
                                            objF = obj3;
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused) {
                                            obj2 = obj4;
                                            objF = obj3;
                                            try {
                                                v0Var2.getClass();
                                                if (objF == null) {
                                                    objF = v0Var2.f(obj2);
                                                }
                                                if (!v0Var2.l(objF, fVar2, 0)) {
                                                    objM3 = objF;
                                                    i11 = i13;
                                                    while (i11 < i12) {
                                                        objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                        i11++;
                                                        e0Var = this;
                                                    }
                                                    v0Var3 = v0Var2;
                                                    if (objM3 != null) {
                                                        v0Var3.n(obj2, objM3);
                                                        return;
                                                    }
                                                    return;
                                                }
                                            } catch (Throwable th2) {
                                                th = th2;
                                                v0Var5 = v0Var2;
                                                objM = objF;
                                                for (i10 = i13; i10 < i12; i10++) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (Throwable th3) {
                                            th = th3;
                                            obj2 = obj4;
                                            v0Var5 = v0Var2;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 1:
                                        int i15 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC2 = C(iU);
                                        fVar.x(5);
                                        x0.f12606c.s(obj2, jC2, fVar.f12503a.readFloat());
                                        e0Var2.O(i15, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 2:
                                        int i16 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC3 = C(iU);
                                        fVar.x(0);
                                        x0.r(obj2, jC3, fVar.f12503a.readInt64());
                                        e0Var2.O(i16, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 3:
                                        int i17 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC4 = C(iU);
                                        fVar.x(0);
                                        x0.r(obj2, jC4, fVar.f12503a.readUInt64());
                                        e0Var2.O(i17, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 4:
                                        int i18 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC5 = C(iU);
                                        fVar.x(0);
                                        x0.q(obj2, jC5, fVar.f12503a.readInt32());
                                        e0Var2.O(i18, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 5:
                                        int i19 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC6 = C(iU);
                                        fVar.x(1);
                                        x0.r(obj2, jC6, fVar.f12503a.readFixed64());
                                        e0Var2.O(i19, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 6:
                                        int i20 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC7 = C(iU);
                                        fVar.x(5);
                                        x0.q(obj2, jC7, fVar.f12503a.readFixed32());
                                        e0Var2.O(i20, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 7:
                                        int i21 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC8 = C(iU);
                                        fVar.x(0);
                                        x0.f12606c.o(obj2, jC8, fVar.f12503a.readBool());
                                        e0Var2.O(i21, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 8:
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        e0 e0Var3 = e0Var2;
                                        e0Var3.L(obj2, iU, fVar);
                                        e0Var3.O(iQ, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 9:
                                        int i22 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        e0 e0Var4 = e0Var2;
                                        MessageLite messageLite = (MessageLite) e0Var4.y(i22, obj2);
                                        r0 r0VarP = e0Var4.p(i22);
                                        fVar.x(2);
                                        fVar.c(messageLite, r0VarP, extensionRegistryLite3);
                                        e0Var4.R(i22, obj2, messageLite);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 10:
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        x0.s(C(iU), obj2, fVar.e());
                                        e0Var2.O(iQ, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 11:
                                        int i23 = iQ;
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        long jC9 = C(iU);
                                        fVar.x(0);
                                        x0.q(obj2, jC9, fVar.f12503a.readUInt32());
                                        e0Var2.O(i23, obj2);
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 12:
                                        e0Var = e0Var2;
                                        obj2 = obj2;
                                        int i24 = iQ;
                                        i13 = i13;
                                        fVar2 = fVar;
                                        try {
                                            try {
                                                fVar2.x(0);
                                                int i25 = fVar2.f12503a.readEnum();
                                                Internal.EnumVerifier enumVerifierN = e0Var.n(i24);
                                                if (enumVerifierN == null || enumVerifierN.isInRange(i25)) {
                                                    v0Var2 = v0Var2;
                                                    fieldSetD = fieldSetD;
                                                    try {
                                                        x0.q(obj2, C(iU), i25);
                                                        e0Var.O(i24, obj2);
                                                        objF = obj3;
                                                    } catch (InvalidProtocolBufferException.InvalidWireTypeException unused2) {
                                                        objF = obj3;
                                                        v0Var2.getClass();
                                                        if (objF == null) {
                                                            objF = v0Var2.f(obj2);
                                                        }
                                                        if (!v0Var2.l(objF, fVar2, 0)) {
                                                            objM3 = objF;
                                                            i11 = i13;
                                                            while (i11 < i12) {
                                                                objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                                i11++;
                                                                e0Var = this;
                                                            }
                                                            v0Var3 = v0Var2;
                                                            if (objM3 != null) {
                                                                v0Var3.n(obj2, objM3);
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                    }
                                                    v0Var5 = v0Var2;
                                                    e0Var2 = this;
                                                    extensionRegistryLite2 = extensionRegistryLite;
                                                    fieldSetD = fieldSetD;
                                                    i13 = i13;
                                                } else {
                                                    v0Var2 = v0Var2;
                                                    objF = s0.m(obj2, iA, i25, obj3, v0Var2);
                                                    fieldSetD = fieldSetD;
                                                    v0Var5 = v0Var2;
                                                    e0Var2 = this;
                                                    extensionRegistryLite2 = extensionRegistryLite;
                                                    fieldSetD = fieldSetD;
                                                    i13 = i13;
                                                }
                                            } catch (Throwable th4) {
                                                th = th4;
                                                v0Var2 = v0Var2;
                                                v0Var5 = v0Var2;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused3) {
                                            v0Var2 = v0Var2;
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                            v0Var5 = v0Var2;
                                            e0Var2 = this;
                                            extensionRegistryLite2 = extensionRegistryLite;
                                            fieldSetD = fieldSetD;
                                            i13 = i13;
                                        }
                                        break;
                                    case 13:
                                        int i26 = iQ;
                                        i13 = i13;
                                        v0Var4 = v0Var2;
                                        long jC10 = C(iU);
                                        fVar.x(5);
                                        x0.q(obj2, jC10, fVar.f12503a.readSFixed32());
                                        e0Var2.O(i26, obj2);
                                        v0Var2 = v0Var4;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 14:
                                        int i27 = iQ;
                                        i13 = i13;
                                        v0Var4 = v0Var2;
                                        long jC11 = C(iU);
                                        fVar.x(1);
                                        x0.r(obj2, jC11, fVar.f12503a.readSFixed64());
                                        e0Var2.O(i27, obj2);
                                        v0Var2 = v0Var4;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 15:
                                        int i28 = iQ;
                                        i13 = i13;
                                        v0Var4 = v0Var2;
                                        long jC12 = C(iU);
                                        fVar.x(0);
                                        x0.q(obj2, jC12, fVar.f12503a.readSInt32());
                                        e0Var2.O(i28, obj2);
                                        v0Var2 = v0Var4;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 16:
                                        int i29 = iQ;
                                        obj2 = obj2;
                                        i13 = i13;
                                        e0Var = e0Var2;
                                        fVar2 = fVar;
                                        try {
                                            long jC13 = C(iU);
                                            try {
                                                fVar2.x(0);
                                                v0Var4 = v0Var2;
                                                try {
                                                    try {
                                                        x0.r(obj2, jC13, fVar2.f12503a.readSInt64());
                                                        e0Var.O(i29, obj2);
                                                        v0Var2 = v0Var4;
                                                        fieldSetD = fieldSetD;
                                                        objF = obj3;
                                                    } catch (InvalidProtocolBufferException.InvalidWireTypeException unused4) {
                                                        v0Var2 = v0Var4;
                                                        fieldSetD = fieldSetD;
                                                        objF = obj3;
                                                        v0Var2.getClass();
                                                        if (objF == null) {
                                                            objF = v0Var2.f(obj2);
                                                        }
                                                        if (!v0Var2.l(objF, fVar2, 0)) {
                                                            objM3 = objF;
                                                            i11 = i13;
                                                            while (i11 < i12) {
                                                                objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                                i11++;
                                                                e0Var = this;
                                                            }
                                                            v0Var3 = v0Var2;
                                                            if (objM3 != null) {
                                                                v0Var3.n(obj2, objM3);
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                    }
                                                } catch (Throwable th5) {
                                                    th = th5;
                                                    v0Var5 = v0Var4;
                                                    objF = obj3;
                                                    objM = objF;
                                                    while (i10 < i12) {
                                                        objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                    }
                                                    if (objM != null) {
                                                        v0Var5.n(obj2, objM);
                                                    }
                                                    throw th;
                                                }
                                            } catch (InvalidProtocolBufferException.InvalidWireTypeException unused5) {
                                                v0Var4 = v0Var2;
                                            }
                                            v0Var5 = v0Var2;
                                            e0Var2 = this;
                                            extensionRegistryLite2 = extensionRegistryLite;
                                            fieldSetD = fieldSetD;
                                            i13 = i13;
                                        } catch (Throwable th6) {
                                            th = th6;
                                            v0Var4 = v0Var2;
                                        }
                                        break;
                                    case 17:
                                        int i30 = iQ;
                                        i13 = i13;
                                        e0 e0Var5 = e0Var2;
                                        MessageLite messageLite2 = (MessageLite) e0Var5.y(i30, obj2);
                                        r0 r0VarP2 = e0Var5.p(i30);
                                        fVar.x(3);
                                        fVar.b(messageLite2, r0VarP2, extensionRegistryLite3);
                                        e0Var5.R(i30, obj2, messageLite2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 18:
                                        i13 = i13;
                                        fVar.g(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 19:
                                        i13 = i13;
                                        fVar.l(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 20:
                                        i13 = i13;
                                        fVar.n(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 21:
                                        i13 = i13;
                                        fVar.v(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 22:
                                        i13 = i13;
                                        fVar.m(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 23:
                                        i13 = i13;
                                        fVar.k(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 24:
                                        i13 = i13;
                                        fVar.j(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 25:
                                        i13 = i13;
                                        fVar.d(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 26:
                                        i13 = i13;
                                        e0Var2.M(obj2, iU, fVar);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 27:
                                        obj2 = obj2;
                                        i13 = i13;
                                        e0Var = e0Var2;
                                        fVar2 = fVar;
                                        try {
                                            try {
                                                e0Var2.K(obj2, iU, fVar, e0Var.p(iQ), extensionRegistryLite);
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                            } catch (InvalidProtocolBufferException.InvalidWireTypeException unused6) {
                                                e0Var = e0Var2;
                                                fVar2 = fVar;
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                                v0Var2.getClass();
                                                if (objF == null) {
                                                    objF = v0Var2.f(obj2);
                                                }
                                                if (!v0Var2.l(objF, fVar2, 0)) {
                                                    objM3 = objF;
                                                    i11 = i13;
                                                    while (i11 < i12) {
                                                        objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                        i11++;
                                                        e0Var = this;
                                                    }
                                                    v0Var3 = v0Var2;
                                                    if (objM3 != null) {
                                                        v0Var3.n(obj2, objM3);
                                                        return;
                                                    }
                                                    return;
                                                }
                                            } catch (Throwable th7) {
                                                th = th7;
                                                v0Var5 = v0Var2;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused7) {
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 28:
                                        i13 = i13;
                                        fVar.f(vVar.c(obj2, C(iU)));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 29:
                                        obj2 = obj2;
                                        i13 = i13;
                                        e0Var = e0Var2;
                                        fVar2 = fVar;
                                        try {
                                            try {
                                                fVar2.u(vVar.c(obj2, C(iU)));
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                            } catch (InvalidProtocolBufferException.InvalidWireTypeException unused8) {
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                                v0Var2.getClass();
                                                if (objF == null) {
                                                    objF = v0Var2.f(obj2);
                                                }
                                                if (!v0Var2.l(objF, fVar2, 0)) {
                                                    objM3 = objF;
                                                    i11 = i13;
                                                    while (i11 < i12) {
                                                        objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                        i11++;
                                                        e0Var = this;
                                                    }
                                                    v0Var3 = v0Var2;
                                                    if (objM3 != null) {
                                                        v0Var3.n(obj2, objM3);
                                                        return;
                                                    }
                                                    return;
                                                }
                                            }
                                            v0Var5 = v0Var2;
                                            e0Var2 = this;
                                            extensionRegistryLite2 = extensionRegistryLite;
                                            fieldSetD = fieldSetD;
                                            i13 = i13;
                                        } catch (Throwable th8) {
                                            th = th8;
                                            v0Var5 = v0Var2;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        break;
                                    case 30:
                                        e0 e0Var6 = e0Var2;
                                        obj2 = obj2;
                                        int i31 = iQ;
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        try {
                                            List<Integer> listC = vVar.c(obj2, C(iU));
                                            fVar.h(listC);
                                            try {
                                                v0Var2 = v0Var5;
                                                objF = s0.k(obj2, iA, listC, e0Var6.n(i31), obj3, v0Var5);
                                                fieldSetD = fieldSetD;
                                                v0Var5 = v0Var2;
                                                e0Var2 = this;
                                                extensionRegistryLite2 = extensionRegistryLite;
                                                fieldSetD = fieldSetD;
                                                i13 = i13;
                                            } catch (Throwable th9) {
                                                th = th9;
                                                obj2 = obj2;
                                                obj3 = obj3;
                                                v0Var2 = v0Var5;
                                                v0Var5 = v0Var2;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (Throwable th10) {
                                            th = th10;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        break;
                                    case 31:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.p(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 32:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.q(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 33:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.r(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 34:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.s(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 35:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.g(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 36:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.l(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 37:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.n(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 38:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.v(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 39:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.m(vVar.c(obj2, C(iU)));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 40:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.k(vVar.c(obj2, iU & 1048575));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 41:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.j(vVar.c(obj2, iU & 1048575));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 42:
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        fVar.d(vVar.c(obj2, iU & 1048575));
                                        v0Var2 = v0Var5;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 43:
                                        obj2 = obj2;
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        e0Var = e0Var2;
                                        fVar2 = fVar;
                                        try {
                                            try {
                                                fVar2.u(vVar.c(obj2, iU & 1048575));
                                                v0Var2 = v0Var5;
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                            } catch (Throwable th11) {
                                                th = th11;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused9) {
                                            v0Var2 = v0Var5;
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 44:
                                        e0Var = e0Var2;
                                        int i32 = iQ;
                                        i13 = i13;
                                        fVar2 = fVar;
                                        List<Integer> listC2 = vVar.c(obj2, iU & 1048575);
                                        fVar2.h(listC2);
                                        try {
                                            try {
                                                objF = s0.k(obj2, iA, listC2, e0Var.n(i32), obj3, v0Var2);
                                                v0Var2 = v0Var2;
                                                fieldSetD = fieldSetD;
                                            } catch (Throwable th12) {
                                                th = th12;
                                                obj2 = obj2;
                                                obj3 = obj3;
                                                v0Var5 = v0Var2;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused10) {
                                            obj3 = obj3;
                                            obj2 = obj2;
                                            v0Var2 = v0Var2;
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 45:
                                        obj4 = obj2;
                                        i13 = i13;
                                        fVar.p(vVar.c(obj4, iU & 1048575));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 46:
                                        obj4 = obj2;
                                        i13 = i13;
                                        fVar.q(vVar.c(obj4, iU & 1048575));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 47:
                                        obj4 = obj2;
                                        i13 = i13;
                                        fVar.r(vVar.c(obj4, iU & 1048575));
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 48:
                                        e0Var = e0Var2;
                                        obj4 = obj2;
                                        i13 = i13;
                                        fVar2 = fVar;
                                        try {
                                            fVar2.s(vVar.c(obj4, iU & 1048575));
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused11) {
                                            obj2 = obj4;
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                        } catch (Throwable th13) {
                                            th = th13;
                                            obj2 = obj4;
                                            v0Var5 = v0Var2;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 49:
                                        i13 = i13;
                                        try {
                                            obj2 = obj;
                                            try {
                                                e0Var2.J(obj2, iU & 1048575, fVar, e0Var2.p(iQ), extensionRegistryLite);
                                                obj4 = obj2;
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                            } catch (InvalidProtocolBufferException.InvalidWireTypeException unused12) {
                                                e0Var = e0Var2;
                                                fVar2 = fVar;
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                                v0Var2.getClass();
                                                if (objF == null) {
                                                    objF = v0Var2.f(obj2);
                                                }
                                                if (!v0Var2.l(objF, fVar2, 0)) {
                                                    objM3 = objF;
                                                    i11 = i13;
                                                    while (i11 < i12) {
                                                        objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                        i11++;
                                                        e0Var = this;
                                                    }
                                                    v0Var3 = v0Var2;
                                                    if (objM3 != null) {
                                                        v0Var3.n(obj2, objM3);
                                                        return;
                                                    }
                                                    return;
                                                }
                                            } catch (Throwable th14) {
                                                th = th14;
                                                v0Var5 = v0Var2;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                            v0Var5 = v0Var2;
                                            e0Var2 = this;
                                            extensionRegistryLite2 = extensionRegistryLite;
                                            fieldSetD = fieldSetD;
                                            i13 = i13;
                                        } catch (Throwable th15) {
                                            th = th15;
                                            obj4 = obj;
                                            obj2 = obj4;
                                            v0Var5 = v0Var2;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        break;
                                    case 50:
                                        i13 = i13;
                                        try {
                                            try {
                                                e0Var2.v(obj2, iQ, e0Var2.o(iQ), extensionRegistryLite3, fVar);
                                                fieldSetD = fieldSetD;
                                                objF = obj3;
                                            } catch (Throwable th16) {
                                                th = th16;
                                                obj2 = obj;
                                                v0Var5 = v0Var2;
                                                objF = obj3;
                                                objM = objF;
                                                while (i10 < i12) {
                                                    objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                                }
                                                if (objM != null) {
                                                    v0Var5.n(obj2, objM);
                                                }
                                                throw th;
                                            }
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused13) {
                                            obj2 = obj;
                                            fVar2 = fVar;
                                            e0Var = e0Var2;
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 51:
                                        i13 = i13;
                                        fVar.x(1);
                                        x0.s(iU & 1048575, obj2, Double.valueOf(fVar.f12503a.readDouble()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 52:
                                        i13 = i13;
                                        fVar.x(5);
                                        x0.s(iU & 1048575, obj2, Float.valueOf(fVar.f12503a.readFloat()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 53:
                                        i13 = i13;
                                        fVar.x(0);
                                        x0.s(iU & 1048575, obj2, Long.valueOf(fVar.f12503a.readInt64()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 54:
                                        i13 = i13;
                                        fVar.x(0);
                                        x0.s(iU & 1048575, obj2, Long.valueOf(fVar.f12503a.readUInt64()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 55:
                                        i13 = i13;
                                        fVar.x(0);
                                        x0.s(iU & 1048575, obj2, Integer.valueOf(fVar.f12503a.readInt32()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 56:
                                        i13 = i13;
                                        fVar.x(1);
                                        x0.s(iU & 1048575, obj2, Long.valueOf(fVar.f12503a.readFixed64()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 57:
                                        i13 = i13;
                                        fVar.x(5);
                                        x0.s(iU & 1048575, obj2, Integer.valueOf(fVar.f12503a.readFixed32()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 58:
                                        i13 = i13;
                                        fVar.x(0);
                                        x0.s(iU & 1048575, obj2, Boolean.valueOf(fVar.f12503a.readBool()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 59:
                                        i13 = i13;
                                        e0Var2.L(obj2, iU, fVar);
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 60:
                                        i13 = i13;
                                        MessageLite messageLite3 = (MessageLite) e0Var2.z(iA, iQ, obj2);
                                        r0 r0VarP3 = e0Var2.p(iQ);
                                        fVar.x(2);
                                        fVar.c(messageLite3, r0VarP3, extensionRegistryLite3);
                                        e0Var2.S(iA, iQ, obj2, messageLite3);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 61:
                                        i13 = i13;
                                        x0.s(iU & 1048575, obj2, fVar.e());
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 62:
                                        i13 = i13;
                                        fVar.x(0);
                                        x0.s(iU & 1048575, obj2, Integer.valueOf(fVar.f12503a.readUInt32()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 63:
                                        i13 = i13;
                                        fVar.x(0);
                                        int i33 = fVar.f12503a.readEnum();
                                        Internal.EnumVerifier enumVerifierN2 = e0Var2.n(iQ);
                                        if (enumVerifierN2 == null || enumVerifierN2.isInRange(i33)) {
                                            x0.s(iU & 1048575, obj2, Integer.valueOf(i33));
                                            e0Var2.P(iA, iQ, obj2);
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                        } else {
                                            objF = s0.m(obj2, iA, i33, obj3, v0Var2);
                                            fieldSetD = fieldSetD;
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 64:
                                        i13 = i13;
                                        fVar.x(5);
                                        x0.s(iU & 1048575, obj2, Integer.valueOf(fVar.f12503a.readSFixed32()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 65:
                                        i13 = i13;
                                        fVar.x(1);
                                        x0.s(iU & 1048575, obj2, Long.valueOf(fVar.f12503a.readSFixed64()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 66:
                                        i13 = i13;
                                        fVar.x(0);
                                        x0.s(iU & 1048575, obj2, Integer.valueOf(fVar.f12503a.readSInt32()));
                                        e0Var2.P(iA, iQ, obj2);
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 67:
                                        i13 = i13;
                                        long j = iU & 1048575;
                                        try {
                                            fVar.x(0);
                                            x0.s(j, obj2, Long.valueOf(fVar.f12503a.readSInt64()));
                                            e0Var2.P(iA, iQ, obj2);
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused14) {
                                            fVar2 = fVar;
                                            obj2 = obj2;
                                            fieldSetD = fieldSetD;
                                            objF = obj3;
                                            e0Var = e0Var2;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                        } catch (Throwable th17) {
                                            th = th17;
                                            obj2 = obj2;
                                            v0Var5 = v0Var2;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    case 68:
                                        MessageLite messageLite4 = (MessageLite) e0Var2.z(iA, iQ, obj2);
                                        r0 r0VarP4 = e0Var2.p(iQ);
                                        fVar.x(3);
                                        fVar.b(messageLite4, r0VarP4, extensionRegistryLite3);
                                        e0Var2.S(iA, iQ, obj2, messageLite4);
                                        i13 = i13;
                                        fieldSetD = fieldSetD;
                                        objF = obj3;
                                        v0Var5 = v0Var2;
                                        e0Var2 = this;
                                        extensionRegistryLite2 = extensionRegistryLite;
                                        fieldSetD = fieldSetD;
                                        i13 = i13;
                                        break;
                                    default:
                                        if (obj3 == null) {
                                            try {
                                                objF = v0Var2.f(obj2);
                                            } catch (InvalidProtocolBufferException.InvalidWireTypeException unused15) {
                                                objF = obj3;
                                                e0Var = e0Var2;
                                                fVar2 = fVar;
                                                v0Var2.getClass();
                                                if (objF == null) {
                                                    objF = v0Var2.f(obj2);
                                                }
                                                if (!v0Var2.l(objF, fVar2, 0)) {
                                                    objM3 = objF;
                                                    i11 = i13;
                                                    while (i11 < i12) {
                                                        objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                        i11++;
                                                        e0Var = this;
                                                    }
                                                    v0Var3 = v0Var2;
                                                    if (objM3 != null) {
                                                        v0Var3.n(obj2, objM3);
                                                        return;
                                                    }
                                                    return;
                                                }
                                                v0Var5 = v0Var2;
                                                e0Var2 = this;
                                                extensionRegistryLite2 = extensionRegistryLite;
                                                fieldSetD = fieldSetD;
                                                i13 = i13;
                                            }
                                        } else {
                                            objF = obj3;
                                        }
                                        try {
                                            if (!v0Var2.l(objF, fVar, 0)) {
                                                objM2 = objF;
                                                while (i13 < i12) {
                                                    objM2 = e0Var2.m(obj2, iArr[i13], objM2, v0Var2, obj);
                                                    i13++;
                                                }
                                                if (objM2 == null) {
                                                    return;
                                                }
                                                v0Var2.n(obj2, objM2);
                                                return;
                                            }
                                            i13 = i13;
                                            fieldSetD = fieldSetD;
                                            v0Var5 = v0Var2;
                                            e0Var2 = this;
                                            extensionRegistryLite2 = extensionRegistryLite;
                                            fieldSetD = fieldSetD;
                                            i13 = i13;
                                        } catch (InvalidProtocolBufferException.InvalidWireTypeException unused16) {
                                            e0Var = e0Var2;
                                            fVar2 = fVar;
                                            v0Var2.getClass();
                                            if (objF == null) {
                                                objF = v0Var2.f(obj2);
                                            }
                                            if (!v0Var2.l(objF, fVar2, 0)) {
                                                objM3 = objF;
                                                i11 = i13;
                                                while (i11 < i12) {
                                                    objM3 = e0Var.m(obj2, iArr[i11], objM3, v0Var2, obj);
                                                    i11++;
                                                    e0Var = this;
                                                }
                                                v0Var3 = v0Var2;
                                                if (objM3 != null) {
                                                    v0Var3.n(obj2, objM3);
                                                    return;
                                                }
                                                return;
                                            }
                                        } catch (Throwable th18) {
                                            th = th18;
                                            obj2 = obj2;
                                            i13 = i13;
                                            v0Var5 = v0Var2;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                        break;
                                }
                            } catch (InvalidProtocolBufferException.InvalidWireTypeException unused17) {
                                obj2 = obj2;
                                i13 = i13;
                                fieldSetD = fieldSetD;
                                e0Var = e0Var2;
                                fVar2 = fVar;
                            } catch (Throwable th19) {
                                th = th19;
                                obj2 = obj2;
                                i13 = i13;
                            }
                        } catch (Throwable th20) {
                            th = th20;
                            obj2 = obj2;
                            i13 = i13;
                            v0Var5 = v0Var2;
                            objF = obj3;
                            objM = objF;
                            while (i10 < i12) {
                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                            }
                            if (objM != null) {
                                v0Var5.n(obj2, objM);
                            }
                            throw th;
                        }
                    } else {
                        if (iA == Integer.MAX_VALUE) {
                            Object objM4 = objF;
                            while (i13 < i12) {
                                objM4 = e0Var2.m(obj, iArr[i13], objM4, v0Var5, obj);
                                i13++;
                                e0Var2 = e0Var2;
                            }
                            if (objM4 != null) {
                                v0Var5.n(obj, objM4);
                                return;
                            }
                            return;
                        }
                        e0 e0Var7 = e0Var2;
                        try {
                            boolean z10 = e0Var7.f12492f;
                            j<?> jVar = e0Var7.f12500o;
                            GeneratedMessageLite.GeneratedExtension generatedExtensionB = !z10 ? null : jVar.b(extensionRegistryLite2, e0Var7.f12491e, iA);
                            if (generatedExtensionB != null) {
                                if (fieldSetD == null) {
                                    try {
                                        fieldSetD = jVar.d(obj);
                                    } catch (Throwable th21) {
                                        th = th21;
                                        obj2 = obj;
                                        i13 = i13;
                                        objM = objF;
                                        while (i10 < i12) {
                                            objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                        }
                                        if (objM != null) {
                                            v0Var5.n(obj2, objM);
                                        }
                                        throw th;
                                    }
                                }
                                v0Var = v0Var5;
                                FieldSet fieldSet = fieldSetD;
                                try {
                                    objF = jVar.g(obj, fVar, generatedExtensionB, extensionRegistryLite2, fieldSet, objF, v0Var);
                                    fieldSetD = fieldSet;
                                } catch (Throwable th22) {
                                    th = th22;
                                    obj2 = obj;
                                    v0Var5 = v0Var;
                                    i13 = i13;
                                    objM = objF;
                                    while (i10 < i12) {
                                        objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                    }
                                    if (objM != null) {
                                        v0Var5.n(obj2, objM);
                                    }
                                    throw th;
                                }
                            } else {
                                obj2 = obj;
                                v0Var = v0Var5;
                                obj3 = objF;
                                try {
                                    v0Var.getClass();
                                    if (obj3 == null) {
                                        try {
                                            objF = v0Var.f(obj2);
                                        } catch (Throwable th23) {
                                            th = th23;
                                            v0Var5 = v0Var;
                                            i13 = i13;
                                            objF = obj3;
                                            objM = objF;
                                            while (i10 < i12) {
                                                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                            }
                                            if (objM != null) {
                                                v0Var5.n(obj2, objM);
                                            }
                                            throw th;
                                        }
                                    } else {
                                        objF = obj3;
                                    }
                                    try {
                                        if (!v0Var.l(objF, fVar, 0)) {
                                            objM2 = objF;
                                            while (i13 < i12) {
                                                v0<?, ?> v0Var6 = v0Var;
                                                e0 e0Var8 = e0Var7;
                                                objM2 = e0Var8.m(obj2, iArr[i13], objM2, v0Var6, obj);
                                                i13++;
                                                v0Var = v0Var6;
                                                e0Var7 = e0Var8;
                                            }
                                            v0Var2 = v0Var;
                                            obj2 = obj2;
                                            if (objM2 == null) {
                                                return;
                                            }
                                            v0Var2.n(obj2, objM2);
                                            return;
                                        }
                                    } catch (Throwable th24) {
                                        th = th24;
                                        v0Var2 = v0Var;
                                        i13 = i13;
                                        v0Var5 = v0Var2;
                                        objM = objF;
                                        while (i10 < i12) {
                                            objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                        }
                                        if (objM != null) {
                                            v0Var5.n(obj2, objM);
                                        }
                                        throw th;
                                    }
                                } catch (Throwable th25) {
                                    th = th25;
                                    v0Var2 = v0Var;
                                    i13 = i13;
                                    v0Var5 = v0Var2;
                                    objF = obj3;
                                    objM = objF;
                                    while (i10 < i12) {
                                        objM = m(obj2, iArr[i10], objM, v0Var5, obj);
                                    }
                                    if (objM != null) {
                                        v0Var5.n(obj2, objM);
                                    }
                                    throw th;
                                }
                            }
                            extensionRegistryLite2 = extensionRegistryLite2;
                            v0Var5 = v0Var;
                            e0Var2 = e0Var7;
                        } catch (Throwable th26) {
                            th = th26;
                            obj2 = obj;
                        }
                    }
                } catch (Throwable th27) {
                    th = th27;
                    obj2 = obj;
                    obj3 = objF;
                }
            } catch (Throwable th28) {
                th = th28;
                obj2 = obj;
            }
            objM = objF;
            while (i10 < i12) {
                objM = m(obj2, iArr[i10], objM, v0Var5, obj);
            }
            if (objM != null) {
                v0Var5.n(obj2, objM);
            }
            throw th;
        }
    }

    @Override // com.google.protobuf.r0
    public final void g(T t10, byte[] bArr, int i10, int i11, c.b bVar) throws IOException {
        G(t10, bArr, i10, i11, 0, bVar);
    }

    @Override // com.google.protobuf.r0
    public final int h(GeneratedMessageLite generatedMessageLite) {
        int i10;
        int iHashLong;
        int[] iArr = this.f12487a;
        int length = iArr.length;
        int i11 = 0;
        for (int i12 = 0; i12 < length; i12 += 3) {
            int iU = U(i12);
            int i13 = iArr[i12];
            long j = 1048575 & iU;
            int iHashCode = 37;
            switch (T(iU)) {
                case 0:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashLong(Double.doubleToLongBits(x0.f12606c.h(generatedMessageLite, j)));
                    i11 = iHashLong + i10;
                    break;
                case 1:
                    i10 = i11 * 53;
                    iHashLong = Float.floatToIntBits(x0.f12606c.i(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 2:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashLong(x0.f12606c.l(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 3:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashLong(x0.f12606c.l(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 4:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.j(generatedMessageLite, j);
                    i11 = iHashLong + i10;
                    break;
                case 5:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashLong(x0.f12606c.l(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 6:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.j(generatedMessageLite, j);
                    i11 = iHashLong + i10;
                    break;
                case 7:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashBoolean(x0.f12606c.e(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 8:
                    i10 = i11 * 53;
                    iHashLong = ((String) x0.f12606c.m(generatedMessageLite, j)).hashCode();
                    i11 = iHashLong + i10;
                    break;
                case 9:
                    Object objM = x0.f12606c.m(generatedMessageLite, j);
                    if (objM != null) {
                        iHashCode = objM.hashCode();
                    }
                    i11 = (i11 * 53) + iHashCode;
                    break;
                case 10:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.m(generatedMessageLite, j).hashCode();
                    i11 = iHashLong + i10;
                    break;
                case 11:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.j(generatedMessageLite, j);
                    i11 = iHashLong + i10;
                    break;
                case 12:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.j(generatedMessageLite, j);
                    i11 = iHashLong + i10;
                    break;
                case 13:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.j(generatedMessageLite, j);
                    i11 = iHashLong + i10;
                    break;
                case 14:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashLong(x0.f12606c.l(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 15:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.j(generatedMessageLite, j);
                    i11 = iHashLong + i10;
                    break;
                case 16:
                    i10 = i11 * 53;
                    iHashLong = Internal.hashLong(x0.f12606c.l(generatedMessageLite, j));
                    i11 = iHashLong + i10;
                    break;
                case 17:
                    Object objM2 = x0.f12606c.m(generatedMessageLite, j);
                    if (objM2 != null) {
                        iHashCode = objM2.hashCode();
                    }
                    i11 = (i11 * 53) + iHashCode;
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
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.m(generatedMessageLite, j).hashCode();
                    i11 = iHashLong + i10;
                    break;
                case 50:
                    i10 = i11 * 53;
                    iHashLong = x0.f12606c.m(generatedMessageLite, j).hashCode();
                    i11 = iHashLong + i10;
                    break;
                case 51:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashLong(Double.doubleToLongBits(((Double) x0.f12606c.m(generatedMessageLite, j)).doubleValue()));
                        i11 = iHashLong + i10;
                    }
                    break;
                case 52:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Float.floatToIntBits(((Float) x0.f12606c.m(generatedMessageLite, j)).floatValue());
                        i11 = iHashLong + i10;
                    }
                    break;
                case 53:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashLong(E(generatedMessageLite, j));
                        i11 = iHashLong + i10;
                    }
                    break;
                case 54:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashLong(E(generatedMessageLite, j));
                        i11 = iHashLong + i10;
                    }
                    break;
                case 55:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = D(generatedMessageLite, j);
                        i11 = iHashLong + i10;
                    }
                    break;
                case 56:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashLong(E(generatedMessageLite, j));
                        i11 = iHashLong + i10;
                    }
                    break;
                case 57:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = D(generatedMessageLite, j);
                        i11 = iHashLong + i10;
                    }
                    break;
                case 58:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashBoolean(((Boolean) x0.f12606c.m(generatedMessageLite, j)).booleanValue());
                        i11 = iHashLong + i10;
                    }
                    break;
                case 59:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = ((String) x0.f12606c.m(generatedMessageLite, j)).hashCode();
                        i11 = iHashLong + i10;
                    }
                    break;
                case 60:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = x0.f12606c.m(generatedMessageLite, j).hashCode();
                        i11 = iHashLong + i10;
                    }
                    break;
                case 61:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = x0.f12606c.m(generatedMessageLite, j).hashCode();
                        i11 = iHashLong + i10;
                    }
                    break;
                case 62:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = D(generatedMessageLite, j);
                        i11 = iHashLong + i10;
                    }
                    break;
                case 63:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = D(generatedMessageLite, j);
                        i11 = iHashLong + i10;
                    }
                    break;
                case 64:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = D(generatedMessageLite, j);
                        i11 = iHashLong + i10;
                    }
                    break;
                case 65:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashLong(E(generatedMessageLite, j));
                        i11 = iHashLong + i10;
                    }
                    break;
                case 66:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = D(generatedMessageLite, j);
                        i11 = iHashLong + i10;
                    }
                    break;
                case 67:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = Internal.hashLong(E(generatedMessageLite, j));
                        i11 = iHashLong + i10;
                    }
                    break;
                case 68:
                    if (u(i13, i12, generatedMessageLite)) {
                        i10 = i11 * 53;
                        iHashLong = x0.f12606c.m(generatedMessageLite, j).hashCode();
                        i11 = iHashLong + i10;
                    }
                    break;
            }
        }
        int iHashCode2 = this.f12499n.g(generatedMessageLite).hashCode() + (i11 * 53);
        if (!this.f12492f) {
            return iHashCode2;
        }
        return this.f12500o.c(generatedMessageLite).f12402a.hashCode() + (iHashCode2 * 53);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x003d  */
    @Override // com.google.protobuf.r0
    public final boolean i(GeneratedMessageLite generatedMessageLite, GeneratedMessageLite generatedMessageLite2) {
        int[] iArr = this.f12487a;
        int length = iArr.length;
        int i10 = 0;
        while (true) {
            boolean zL = true;
            if (i10 >= length) {
                v0<?, ?> v0Var = this.f12499n;
                if (!v0Var.g(generatedMessageLite).equals(v0Var.g(generatedMessageLite2))) {
                    break;
                }
                if (!this.f12492f) {
                    return true;
                }
                j<?> jVar = this.f12500o;
                return jVar.c(generatedMessageLite).equals(jVar.c(generatedMessageLite2));
            }
            int iU = U(i10);
            long j = iU & 1048575;
            switch (T(iU)) {
                case 0:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar = x0.f12606c;
                        if (Double.doubleToLongBits(eVar.h(generatedMessageLite, j)) != Double.doubleToLongBits(eVar.h(generatedMessageLite2, j))) {
                            zL = false;
                        }
                    }
                    break;
                case 1:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar2 = x0.f12606c;
                        if (Float.floatToIntBits(eVar2.i(generatedMessageLite, j)) != Float.floatToIntBits(eVar2.i(generatedMessageLite2, j))) {
                            zL = false;
                        }
                    }
                    break;
                case 2:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar3 = x0.f12606c;
                        if (eVar3.l(generatedMessageLite, j) != eVar3.l(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 3:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar4 = x0.f12606c;
                        if (eVar4.l(generatedMessageLite, j) != eVar4.l(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 4:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar5 = x0.f12606c;
                        if (eVar5.j(generatedMessageLite, j) != eVar5.j(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 5:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar6 = x0.f12606c;
                        if (eVar6.l(generatedMessageLite, j) != eVar6.l(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 6:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar7 = x0.f12606c;
                        if (eVar7.j(generatedMessageLite, j) != eVar7.j(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 7:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar8 = x0.f12606c;
                        if (eVar8.e(generatedMessageLite, j) != eVar8.e(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 8:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar9 = x0.f12606c;
                        if (!s0.l(eVar9.m(generatedMessageLite, j), eVar9.m(generatedMessageLite2, j))) {
                            zL = false;
                        }
                    }
                    break;
                case 9:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar10 = x0.f12606c;
                        if (!s0.l(eVar10.m(generatedMessageLite, j), eVar10.m(generatedMessageLite2, j))) {
                            zL = false;
                        }
                    }
                    break;
                case 10:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar11 = x0.f12606c;
                        if (!s0.l(eVar11.m(generatedMessageLite, j), eVar11.m(generatedMessageLite2, j))) {
                            zL = false;
                        }
                    }
                    break;
                case 11:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar12 = x0.f12606c;
                        if (eVar12.j(generatedMessageLite, j) != eVar12.j(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 12:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar13 = x0.f12606c;
                        if (eVar13.j(generatedMessageLite, j) != eVar13.j(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 13:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar14 = x0.f12606c;
                        if (eVar14.j(generatedMessageLite, j) != eVar14.j(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 14:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar15 = x0.f12606c;
                        if (eVar15.l(generatedMessageLite, j) != eVar15.l(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 15:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar16 = x0.f12606c;
                        if (eVar16.j(generatedMessageLite, j) != eVar16.j(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 16:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar17 = x0.f12606c;
                        if (eVar17.l(generatedMessageLite, j) != eVar17.l(generatedMessageLite2, j)) {
                            zL = false;
                        }
                    }
                    break;
                case 17:
                    if (!j(generatedMessageLite, generatedMessageLite2, i10)) {
                        zL = false;
                    } else {
                        x0.e eVar18 = x0.f12606c;
                        if (!s0.l(eVar18.m(generatedMessageLite, j), eVar18.m(generatedMessageLite2, j))) {
                            zL = false;
                        }
                    }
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
                    x0.e eVar19 = x0.f12606c;
                    zL = s0.l(eVar19.m(generatedMessageLite, j), eVar19.m(generatedMessageLite2, j));
                    break;
                case 50:
                    x0.e eVar20 = x0.f12606c;
                    zL = s0.l(eVar20.m(generatedMessageLite, j), eVar20.m(generatedMessageLite2, j));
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
                    x0.e eVar21 = x0.f12606c;
                    if (eVar21.j(generatedMessageLite, j10) != eVar21.j(generatedMessageLite2, j10) || !s0.l(eVar21.m(generatedMessageLite, j), eVar21.m(generatedMessageLite2, j))) {
                        zL = false;
                    }
                    break;
            }
            if (zL) {
                i10 += 3;
            }
        }
        return false;
    }

    public final boolean j(GeneratedMessageLite generatedMessageLite, GeneratedMessageLite generatedMessageLite2, int i10) {
        return r(i10, generatedMessageLite) == r(i10, generatedMessageLite2);
    }

    public final <UT, UB> UB m(Object obj, int i10, UB ub, v0<UT, UB> v0Var, Object obj2) {
        Internal.EnumVerifier enumVerifierN;
        int i11 = this.f12487a[i10];
        Object objM = x0.f12606c.m(obj, U(i10) & 1048575);
        if (objM == null || (enumVerifierN = n(i10)) == null) {
            return ub;
        }
        y yVar = this.f12501p;
        MapFieldLite mapFieldLiteC = yVar.c(objM);
        MapEntryLite.b<?, ?> bVarB = yVar.b(o(i10));
        Iterator it = mapFieldLiteC.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            if (!enumVerifierN.isInRange(((Integer) entry.getValue()).intValue())) {
                if (ub == null) {
                    ub = (UB) v0Var.f(obj2);
                }
                ByteString.g gVarNewCodedBuilder = ByteString.newCodedBuilder(MapEntryLite.computeSerializedSize(bVarB, entry.getKey(), entry.getValue()));
                try {
                    MapEntryLite.writeTo(gVarNewCodedBuilder.f12313a, bVarB, entry.getKey(), entry.getValue());
                    gVarNewCodedBuilder.f12313a.checkNoSpaceLeft();
                    v0Var.d(ub, i11, new ByteString.i(gVarNewCodedBuilder.f12314b));
                    it.remove();
                } catch (IOException e10) {
                    throw new RuntimeException(e10);
                }
            }
        }
        return ub;
    }

    public final Internal.EnumVerifier n(int i10) {
        return (Internal.EnumVerifier) this.f12488b[((i10 / 3) * 2) + 1];
    }

    /* JADX WARN: Type inference failed for: r0v1, types: [T, com.google.protobuf.GeneratedMessageLite] */
    @Override // com.google.protobuf.r0
    public final T newInstance() {
        return this.f12497l.a(this.f12491e);
    }

    public final Object o(int i10) {
        return this.f12488b[(i10 / 3) * 2];
    }

    public final r0 p(int i10) {
        int i11 = (i10 / 3) * 2;
        Object[] objArr = this.f12488b;
        r0 r0Var = (r0) objArr[i11];
        if (r0Var != null) {
            return r0Var;
        }
        r0 r0VarA = m0.f12528c.a((Class) objArr[i11 + 1]);
        objArr[i11] = r0VarA;
        return r0VarA;
    }

    public final boolean r(int i10, Object obj) {
        int i11 = this.f12487a[i10 + 2];
        long j = i11 & 1048575;
        if (j == 1048575) {
            int iU = U(i10);
            long j10 = iU & 1048575;
            switch (T(iU)) {
                case 0:
                    if (Double.doubleToRawLongBits(x0.f12606c.h(obj, j10)) == 0) {
                        return false;
                    }
                    break;
                case 1:
                    if (Float.floatToRawIntBits(x0.f12606c.i(obj, j10)) == 0) {
                        return false;
                    }
                    break;
                case 2:
                    if (x0.f12606c.l(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 3:
                    if (x0.f12606c.l(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 4:
                    if (x0.f12606c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 5:
                    if (x0.f12606c.l(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 6:
                    if (x0.f12606c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 7:
                    return x0.f12606c.e(obj, j10);
                case 8:
                    Object objM = x0.f12606c.m(obj, j10);
                    if (objM instanceof String) {
                        return !((String) objM).isEmpty();
                    }
                    if (objM instanceof ByteString) {
                        return !ByteString.EMPTY.equals(objM);
                    }
                    throw new IllegalArgumentException();
                case 9:
                    if (x0.f12606c.m(obj, j10) == null) {
                        return false;
                    }
                    break;
                case 10:
                    return !ByteString.EMPTY.equals(x0.f12606c.m(obj, j10));
                case 11:
                    if (x0.f12606c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 12:
                    if (x0.f12606c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 13:
                    if (x0.f12606c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 14:
                    if (x0.f12606c.l(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 15:
                    if (x0.f12606c.j(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 16:
                    if (x0.f12606c.l(obj, j10) == 0) {
                        return false;
                    }
                    break;
                case 17:
                    if (x0.f12606c.m(obj, j10) == null) {
                        return false;
                    }
                    break;
                default:
                    throw new IllegalArgumentException();
            }
        } else if (((1 << (i11 >>> 20)) & x0.f12606c.j(obj, j)) == 0) {
            return false;
        }
        return true;
    }

    public final boolean s(T t10, int i10, int i11, int i12, int i13) {
        if (i11 == 1048575) {
            return r(i10, t10);
        }
        return (i12 & i13) != 0;
    }

    public final boolean u(int i10, int i11, Object obj) {
        return x0.f12606c.j(obj, (long) (this.f12487a[i11 + 2] & 1048575)) == i10;
    }

    public final void v(Object obj, int i10, Object obj2, ExtensionRegistryLite extensionRegistryLite, f fVar) throws IOException {
        long jU = U(i10) & 1048575;
        Object objM = x0.f12606c.m(obj, jU);
        y yVar = this.f12501p;
        if (objM == null) {
            objM = yVar.f();
            x0.s(jU, obj, objM);
        } else if (yVar.h(objM)) {
            MapFieldLite mapFieldLiteF = yVar.f();
            yVar.a(mapFieldLiteF, objM);
            x0.s(jU, obj, mapFieldLiteF);
            objM = mapFieldLiteF;
        }
        MapFieldLite mapFieldLiteC = yVar.c(objM);
        MapEntryLite.b<?, ?> bVarB = yVar.b(obj2);
        fVar.x(2);
        CodedInputStream codedInputStream = fVar.f12503a;
        int iPushLimit = codedInputStream.pushLimit(codedInputStream.readUInt32());
        Object objI = bVarB.f12440b;
        Object obj3 = bVarB.f12442d;
        Object objI2 = obj3;
        while (true) {
            try {
                int iA = fVar.a();
                if (iA == Integer.MAX_VALUE || codedInputStream.isAtEnd()) {
                    break;
                }
                if (iA == 1) {
                    objI = fVar.i(bVarB.f12439a, null, null);
                } else if (iA != 2) {
                    try {
                        if (!fVar.y()) {
                            throw new InvalidProtocolBufferException("Unable to parse map entry.");
                        }
                    } catch (InvalidProtocolBufferException.InvalidWireTypeException unused) {
                        if (!fVar.y()) {
                            throw new InvalidProtocolBufferException("Unable to parse map entry.");
                        }
                    }
                } else {
                    objI2 = fVar.i(bVarB.f12441c, obj3.getClass(), extensionRegistryLite);
                }
            } catch (Throwable th2) {
                codedInputStream.popLimit(iPushLimit);
                throw th2;
            }
        }
        mapFieldLiteC.put(objI, objI2);
        codedInputStream.popLimit(iPushLimit);
    }

    public final void w(int i10, Object obj, Object obj2) {
        if (r(i10, obj2)) {
            long jU = U(i10) & 1048575;
            Unsafe unsafe = f12486r;
            Object object = unsafe.getObject(obj2, jU);
            if (object == null) {
                throw new IllegalStateException("Source subfield " + this.f12487a[i10] + " is present but null: " + obj2);
            }
            r0 r0VarP = p(i10);
            if (!r(i10, obj)) {
                if (t(object)) {
                    Object objNewInstance = r0VarP.newInstance();
                    r0VarP.a(objNewInstance, object);
                    unsafe.putObject(obj, jU, objNewInstance);
                } else {
                    unsafe.putObject(obj, jU, object);
                }
                O(i10, obj);
                return;
            }
            Object object2 = unsafe.getObject(obj, jU);
            if (!t(object2)) {
                Object objNewInstance2 = r0VarP.newInstance();
                r0VarP.a(objNewInstance2, object2);
                unsafe.putObject(obj, jU, objNewInstance2);
                object2 = objNewInstance2;
            }
            r0VarP.a(object2, object);
        }
    }

    public final void x(int i10, Object obj, Object obj2) {
        int[] iArr = this.f12487a;
        int i11 = iArr[i10];
        if (u(i11, i10, obj2)) {
            long jU = U(i10) & 1048575;
            Unsafe unsafe = f12486r;
            Object object = unsafe.getObject(obj2, jU);
            if (object == null) {
                throw new IllegalStateException("Source subfield " + iArr[i10] + " is present but null: " + obj2);
            }
            r0 r0VarP = p(i10);
            if (!u(i11, i10, obj)) {
                if (t(object)) {
                    Object objNewInstance = r0VarP.newInstance();
                    r0VarP.a(objNewInstance, object);
                    unsafe.putObject(obj, jU, objNewInstance);
                } else {
                    unsafe.putObject(obj, jU, object);
                }
                P(i11, i10, obj);
                return;
            }
            Object object2 = unsafe.getObject(obj, jU);
            if (!t(object2)) {
                Object objNewInstance2 = r0VarP.newInstance();
                r0VarP.a(objNewInstance2, object2);
                unsafe.putObject(obj, jU, objNewInstance2);
                object2 = objNewInstance2;
            }
            r0VarP.a(object2, object);
        }
    }

    public final Object y(int i10, Object obj) {
        r0 r0VarP = p(i10);
        long jU = U(i10) & 1048575;
        if (!r(i10, obj)) {
            return r0VarP.newInstance();
        }
        Object object = f12486r.getObject(obj, jU);
        if (t(object)) {
            return object;
        }
        Object objNewInstance = r0VarP.newInstance();
        if (object != null) {
            r0VarP.a(objNewInstance, object);
        }
        return objNewInstance;
    }

    public final Object z(int i10, int i11, Object obj) {
        r0 r0VarP = p(i11);
        if (!u(i10, i11, obj)) {
            return r0VarP.newInstance();
        }
        Object object = f12486r.getObject(obj, U(i11) & 1048575);
        if (t(object)) {
            return object;
        }
        Object objNewInstance = r0VarP.newInstance();
        if (object != null) {
            r0VarP.a(objNewInstance, object);
        }
        return objNewInstance;
    }
}
