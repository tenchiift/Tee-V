package k2;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final o f26185a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final o f26186b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ o[] f26187c;

    static {
        o oVar = new o("RUN_AS_NON_EXPEDITED_WORK_REQUEST", 0);
        f26185a = oVar;
        o oVar2 = new o("DROP_WORK_REQUEST", 1);
        f26186b = oVar2;
        f26187c = new o[]{oVar, oVar2};
    }

    public o() {
        throw null;
    }

    public static o valueOf(String str) {
        return (o) Enum.valueOf(o.class, str);
    }

    public static o[] values() {
        return (o[]) f26187c.clone();
    }
}
