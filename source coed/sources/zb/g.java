package zb;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final g f37450a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final g f37451b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final g f37452c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final g f37453d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final g f37454e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ g[] f37455f;

    static {
        g gVar = new g("POSITION_PROBE", 0);
        f37450a = gVar;
        g gVar2 = new g("POSITION_ADJUST", 1);
        f37451b = gVar2;
        g gVar3 = new g("TIMING_PATTERN", 2);
        f37452c = gVar3;
        g gVar4 = new g("DEFAULT", 3);
        f37453d = gVar4;
        g gVar5 = new g("MARGIN", 4);
        f37454e = gVar5;
        f37455f = new g[]{gVar, gVar2, gVar3, gVar4, gVar5};
    }

    public g() {
        throw null;
    }

    public static g valueOf(String str) {
        return (g) Enum.valueOf(g.class, str);
    }

    public static g[] values() {
        return (g[]) f37455f.clone();
    }
}
