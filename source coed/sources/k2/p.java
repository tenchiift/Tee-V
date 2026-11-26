package k2;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final p f26188a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final p f26189b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final p f26190c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final p f26191d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final p f26192e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final p f26193f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ p[] f26194g;

    static {
        p pVar = new p("ENQUEUED", 0);
        f26188a = pVar;
        p pVar2 = new p("RUNNING", 1);
        f26189b = pVar2;
        p pVar3 = new p("SUCCEEDED", 2);
        f26190c = pVar3;
        p pVar4 = new p("FAILED", 3);
        f26191d = pVar4;
        p pVar5 = new p("BLOCKED", 4);
        f26192e = pVar5;
        p pVar6 = new p("CANCELLED", 5);
        f26193f = pVar6;
        f26194g = new p[]{pVar, pVar2, pVar3, pVar4, pVar5, pVar6};
    }

    public p() {
        throw null;
    }

    public static p valueOf(String str) {
        return (p) Enum.valueOf(p.class, str);
    }

    public static p[] values() {
        return (p[]) f26194g.clone();
    }

    public final boolean k() {
        return this == f26190c || this == f26191d || this == f26193f;
    }
}
