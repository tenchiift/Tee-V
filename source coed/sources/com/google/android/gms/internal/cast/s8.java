package com.google.android.gms.internal.cast;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'EF2' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes.dex */
public final class s8 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ s8[] f11175b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t8 f11176a;

    /* JADX INFO: Fake field, exist only in values array */
    s8 EF0;

    /* JADX INFO: Fake field, exist only in values array */
    s8 EF1;

    /* JADX INFO: Fake field, exist only in values array */
    s8 EF2;

    static {
        s8 s8Var = new s8("DOUBLE", 0, t8.DOUBLE);
        s8 s8Var2 = new s8("FLOAT", 1, t8.FLOAT);
        t8 t8Var = t8.LONG;
        s8 s8Var3 = new s8("INT64", 2, t8Var);
        s8 s8Var4 = new s8("UINT64", 3, t8Var);
        t8 t8Var2 = t8.INT;
        s8 s8Var5 = new s8("INT32", 4, t8Var2);
        s8 s8Var6 = new s8("FIXED64", 5, t8Var);
        s8 s8Var7 = new s8("FIXED32", 6, t8Var2);
        s8 s8Var8 = new s8("BOOL", 7, t8.BOOLEAN);
        s8 s8Var9 = new s8("STRING", 8, t8.STRING);
        t8 t8Var3 = t8.MESSAGE;
        f11175b = new s8[]{s8Var, s8Var2, s8Var3, s8Var4, s8Var5, s8Var6, s8Var7, s8Var8, s8Var9, new s8("GROUP", 9, t8Var3), new s8("MESSAGE", 10, t8Var3), new s8("BYTES", 11, t8.BYTE_STRING), new s8("UINT32", 12, t8Var2), new s8("ENUM", 13, t8.ENUM), new s8("SFIXED32", 14, t8Var2), new s8("SFIXED64", 15, t8Var), new s8("SINT32", 16, t8Var2), new s8("SINT64", 17, t8Var)};
    }

    public s8(String str, int i10, t8 t8Var) {
        super(str, i10);
        this.f11176a = t8Var;
    }

    public static s8[] values() {
        return (s8[]) f11175b.clone();
    }
}
