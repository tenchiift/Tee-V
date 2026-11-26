package k2;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final l f26175a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final l f26176b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final l f26177c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final l f26178d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final l f26179e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final l f26180f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ l[] f26181g;

    static {
        l lVar = new l("NOT_REQUIRED", 0);
        f26175a = lVar;
        l lVar2 = new l("CONNECTED", 1);
        f26176b = lVar2;
        l lVar3 = new l("UNMETERED", 2);
        f26177c = lVar3;
        l lVar4 = new l("NOT_ROAMING", 3);
        f26178d = lVar4;
        l lVar5 = new l("METERED", 4);
        f26179e = lVar5;
        l lVar6 = new l("TEMPORARILY_UNMETERED", 5);
        f26180f = lVar6;
        f26181g = new l[]{lVar, lVar2, lVar3, lVar4, lVar5, lVar6};
    }

    public l() {
        throw null;
    }

    public static l valueOf(String str) {
        return (l) Enum.valueOf(l.class, str);
    }

    public static l[] values() {
        return (l[]) f26181g.clone();
    }
}
