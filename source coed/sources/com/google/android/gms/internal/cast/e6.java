package com.google.android.gms.internal.cast;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'EF0' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes.dex */
public final class e6 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final e6 f10984b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e6 f10985c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final e6[] f10986d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ e6[] f10987e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10988a;

    /* JADX INFO: Fake field, exist only in values array */
    e6 EF0;

    static {
        q6 q6Var = q6.DOUBLE;
        e6 e6Var = new e6("DOUBLE", 0, 0, 1, q6Var);
        q6 q6Var2 = q6.FLOAT;
        e6 e6Var2 = new e6("FLOAT", 1, 1, 1, q6Var2);
        q6 q6Var3 = q6.LONG;
        e6 e6Var3 = new e6("INT64", 2, 2, 1, q6Var3);
        e6 e6Var4 = new e6("UINT64", 3, 3, 1, q6Var3);
        q6 q6Var4 = q6.INT;
        e6 e6Var5 = new e6("INT32", 4, 4, 1, q6Var4);
        e6 e6Var6 = new e6("FIXED64", 5, 5, 1, q6Var3);
        e6 e6Var7 = new e6("FIXED32", 6, 6, 1, q6Var4);
        q6 q6Var5 = q6.BOOLEAN;
        e6 e6Var8 = new e6("BOOL", 7, 7, 1, q6Var5);
        q6 q6Var6 = q6.STRING;
        e6 e6Var9 = new e6("STRING", 8, 8, 1, q6Var6);
        q6 q6Var7 = q6.MESSAGE;
        e6 e6Var10 = new e6("MESSAGE", 9, 9, 1, q6Var7);
        q6 q6Var8 = q6.BYTE_STRING;
        e6 e6Var11 = new e6("BYTES", 10, 10, 1, q6Var8);
        e6 e6Var12 = new e6("UINT32", 11, 11, 1, q6Var4);
        q6 q6Var9 = q6.ENUM;
        e6 e6Var13 = new e6("ENUM", 12, 12, 1, q6Var9);
        e6 e6Var14 = new e6("SFIXED32", 13, 13, 1, q6Var4);
        e6 e6Var15 = new e6("SFIXED64", 14, 14, 1, q6Var3);
        e6 e6Var16 = new e6("SINT32", 15, 15, 1, q6Var4);
        e6 e6Var17 = new e6("SINT64", 16, 16, 1, q6Var3);
        e6 e6Var18 = new e6("GROUP", 17, 17, 1, q6Var7);
        e6 e6Var19 = new e6("DOUBLE_LIST", 18, 18, 2, q6Var);
        e6 e6Var20 = new e6("FLOAT_LIST", 19, 19, 2, q6Var2);
        e6 e6Var21 = new e6("INT64_LIST", 20, 20, 2, q6Var3);
        e6 e6Var22 = new e6("UINT64_LIST", 21, 21, 2, q6Var3);
        e6 e6Var23 = new e6("INT32_LIST", 22, 22, 2, q6Var4);
        e6 e6Var24 = new e6("FIXED64_LIST", 23, 23, 2, q6Var3);
        e6 e6Var25 = new e6("FIXED32_LIST", 24, 24, 2, q6Var4);
        e6 e6Var26 = new e6("BOOL_LIST", 25, 25, 2, q6Var5);
        e6 e6Var27 = new e6("STRING_LIST", 26, 26, 2, q6Var6);
        e6 e6Var28 = new e6("MESSAGE_LIST", 27, 27, 2, q6Var7);
        e6 e6Var29 = new e6("BYTES_LIST", 28, 28, 2, q6Var8);
        e6 e6Var30 = new e6("UINT32_LIST", 29, 29, 2, q6Var4);
        e6 e6Var31 = new e6("ENUM_LIST", 30, 30, 2, q6Var9);
        e6 e6Var32 = new e6("SFIXED32_LIST", 31, 31, 2, q6Var4);
        e6 e6Var33 = new e6("SFIXED64_LIST", 32, 32, 2, q6Var3);
        e6 e6Var34 = new e6("SINT32_LIST", 33, 33, 2, q6Var4);
        e6 e6Var35 = new e6("SINT64_LIST", 34, 34, 2, q6Var3);
        e6 e6Var36 = new e6("DOUBLE_LIST_PACKED", 35, 35, 3, q6Var);
        f10984b = e6Var36;
        e6 e6Var37 = new e6("FLOAT_LIST_PACKED", 36, 36, 3, q6Var2);
        e6 e6Var38 = new e6("INT64_LIST_PACKED", 37, 37, 3, q6Var3);
        e6 e6Var39 = new e6("UINT64_LIST_PACKED", 38, 38, 3, q6Var3);
        e6 e6Var40 = new e6("INT32_LIST_PACKED", 39, 39, 3, q6Var4);
        e6 e6Var41 = new e6("FIXED64_LIST_PACKED", 40, 40, 3, q6Var3);
        e6 e6Var42 = new e6("FIXED32_LIST_PACKED", 41, 41, 3, q6Var4);
        e6 e6Var43 = new e6("BOOL_LIST_PACKED", 42, 42, 3, q6Var5);
        e6 e6Var44 = new e6("UINT32_LIST_PACKED", 43, 43, 3, q6Var4);
        e6 e6Var45 = new e6("ENUM_LIST_PACKED", 44, 44, 3, q6Var9);
        e6 e6Var46 = new e6("SFIXED32_LIST_PACKED", 45, 45, 3, q6Var4);
        e6 e6Var47 = new e6("SFIXED64_LIST_PACKED", 46, 46, 3, q6Var3);
        e6 e6Var48 = new e6("SINT32_LIST_PACKED", 47, 47, 3, q6Var4);
        e6 e6Var49 = new e6("SINT64_LIST_PACKED", 48, 48, 3, q6Var3);
        f10985c = e6Var49;
        f10987e = new e6[]{e6Var, e6Var2, e6Var3, e6Var4, e6Var5, e6Var6, e6Var7, e6Var8, e6Var9, e6Var10, e6Var11, e6Var12, e6Var13, e6Var14, e6Var15, e6Var16, e6Var17, e6Var18, e6Var19, e6Var20, e6Var21, e6Var22, e6Var23, e6Var24, e6Var25, e6Var26, e6Var27, e6Var28, e6Var29, e6Var30, e6Var31, e6Var32, e6Var33, e6Var34, e6Var35, e6Var36, e6Var37, e6Var38, e6Var39, e6Var40, e6Var41, e6Var42, e6Var43, e6Var44, e6Var45, e6Var46, e6Var47, e6Var48, e6Var49, new e6("GROUP_LIST", 49, 49, 2, q6Var7), new e6("MAP", 50, 50, 4, q6.VOID)};
        e6[] e6VarArrValues = values();
        f10986d = new e6[e6VarArrValues.length];
        for (e6 e6Var50 : e6VarArrValues) {
            f10986d[e6Var50.f10988a] = e6Var50;
        }
    }

    public e6(String str, int i10, int i11, int i12, q6 q6Var) {
        super(str, i10);
        this.f10988a = i11;
        q6 q6Var2 = q6.VOID;
        int i13 = i12 - 1;
        if (i13 == 1 || i13 == 3) {
            q6Var.getClass();
        }
        if (i12 == 1) {
            q6Var.ordinal();
        }
    }

    public static e6[] values() {
        return (e6[]) f10987e.clone();
    }
}
