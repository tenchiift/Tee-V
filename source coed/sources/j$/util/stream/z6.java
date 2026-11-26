package j$.util.stream;

import j$.util.Spliterator;
import java.util.EnumMap;
import java.util.Map;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'DISTINCT' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes2.dex */
public final class z6 {
    public static final z6 DISTINCT;
    public static final z6 ORDERED;
    public static final z6 SHORT_CIRCUIT;
    public static final z6 SIZED;
    public static final z6 SORTED;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f25394f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f25395g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f25396h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final int f25397i;
    public static final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final int f25398k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final int f25399l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final int f25400m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int f25401n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int f25402o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final int f25403p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final int f25404q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final int f25405r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final int f25406s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final int f25407t;
    public static final int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final /* synthetic */ z6[] f25408v;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map f25409a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25410b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f25411c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f25412d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f25413e;

    static {
        y6 y6Var = y6.SPLITERATOR;
        j$.time.format.s sVarO = o(y6Var);
        y6 y6Var2 = y6.STREAM;
        sVarO.b(y6Var2);
        y6 y6Var3 = y6.OP;
        ((EnumMap) sVarO.f24719a).put(y6Var3, 3);
        z6 z6Var = new z6("DISTINCT", 0, 0, sVarO);
        DISTINCT = z6Var;
        j$.time.format.s sVarO2 = o(y6Var);
        sVarO2.b(y6Var2);
        ((EnumMap) sVarO2.f24719a).put(y6Var3, 3);
        z6 z6Var2 = new z6("SORTED", 1, 1, sVarO2);
        SORTED = z6Var2;
        j$.time.format.s sVarO3 = o(y6Var);
        sVarO3.b(y6Var2);
        ((EnumMap) sVarO3.f24719a).put(y6Var3, 3);
        y6 y6Var4 = y6.TERMINAL_OP;
        ((EnumMap) sVarO3.f24719a).put(y6Var4, 2);
        y6 y6Var5 = y6.UPSTREAM_TERMINAL_OP;
        ((EnumMap) sVarO3.f24719a).put(y6Var5, 2);
        z6 z6Var3 = new z6("ORDERED", 2, 2, sVarO3);
        ORDERED = z6Var3;
        j$.time.format.s sVarO4 = o(y6Var);
        sVarO4.b(y6Var2);
        ((EnumMap) sVarO4.f24719a).put(y6Var3, 2);
        z6 z6Var4 = new z6("SIZED", 3, 3, sVarO4);
        SIZED = z6Var4;
        j$.time.format.s sVarO5 = o(y6Var3);
        sVarO5.b(y6Var4);
        int i10 = 0;
        z6 z6Var5 = new z6("SHORT_CIRCUIT", 4, 12, sVarO5);
        SHORT_CIRCUIT = z6Var5;
        f25408v = new z6[]{z6Var, z6Var2, z6Var3, z6Var4, z6Var5};
        f25394f = j(y6Var);
        f25395g = j(y6Var2);
        f25396h = j(y6Var3);
        j(y6Var4);
        j(y6Var5);
        for (z6 z6Var6 : values()) {
            i10 |= z6Var6.f25413e;
        }
        f25397i = i10;
        int i11 = f25395g;
        j = i11;
        int i12 = i11 << 1;
        f25398k = i12;
        f25399l = i11 | i12;
        z6 z6Var7 = DISTINCT;
        f25400m = z6Var7.f25411c;
        f25401n = z6Var7.f25412d;
        z6 z6Var8 = SORTED;
        f25402o = z6Var8.f25411c;
        f25403p = z6Var8.f25412d;
        z6 z6Var9 = ORDERED;
        f25404q = z6Var9.f25411c;
        f25405r = z6Var9.f25412d;
        z6 z6Var10 = SIZED;
        f25406s = z6Var10.f25411c;
        f25407t = z6Var10.f25412d;
        u = SHORT_CIRCUIT.f25411c;
    }

    public z6(String str, int i10, int i11, j$.time.format.s sVar) {
        super(str, i10);
        for (y6 y6Var : y6.values()) {
            j$.util.Map.EL.putIfAbsent(sVar.f24719a, y6Var, 0);
        }
        this.f25409a = sVar.f24719a;
        int i12 = i11 * 2;
        this.f25410b = i12;
        this.f25411c = 1 << i12;
        this.f25412d = 2 << i12;
        this.f25413e = 3 << i12;
    }

    public static int i(int i10, int i11) {
        return i10 | (i11 & (i10 == 0 ? f25397i : ~(((j & i10) << 1) | i10 | ((f25398k & i10) >> 1))));
    }

    public static int j(y6 y6Var) {
        int iIntValue = 0;
        for (z6 z6Var : values()) {
            iIntValue |= ((Integer) z6Var.f25409a.get(y6Var)).intValue() << z6Var.f25410b;
        }
        return iIntValue;
    }

    public static int k(Spliterator spliterator) {
        int iCharacteristics = spliterator.characteristics();
        int i10 = iCharacteristics & 4;
        int i11 = f25394f;
        return (i10 == 0 || spliterator.getComparator() == null) ? iCharacteristics & i11 : iCharacteristics & i11 & (-5);
    }

    public static j$.time.format.s o(y6 y6Var) {
        j$.time.format.s sVar = new j$.time.format.s(1, new EnumMap(y6.class));
        sVar.b(y6Var);
        return sVar;
    }

    public static z6 valueOf(String str) {
        return (z6) Enum.valueOf(z6.class, str);
    }

    public static z6[] values() {
        return (z6[]) f25408v.clone();
    }

    public final boolean l(int i10) {
        return (i10 & this.f25413e) == this.f25411c;
    }
}
