package zc;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class e0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e0 f37486a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final e0 f37487b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e0 f37488c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final e0 f37489d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ e0[] f37490e;

    static {
        e0 e0Var = new e0("DEFAULT", 0);
        f37486a = e0Var;
        e0 e0Var2 = new e0("LAZY", 1);
        f37487b = e0Var2;
        e0 e0Var3 = new e0("ATOMIC", 2);
        f37488c = e0Var3;
        e0 e0Var4 = new e0("UNDISPATCHED", 3);
        f37489d = e0Var4;
        f37490e = new e0[]{e0Var, e0Var2, e0Var3, e0Var4};
    }

    public e0() {
        throw null;
    }

    public static e0 valueOf(String str) {
        return (e0) Enum.valueOf(e0.class, str);
    }

    public static e0[] values() {
        return (e0[]) f37490e.clone();
    }
}
