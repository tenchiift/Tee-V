package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ed.z f37515a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ed.z f37516b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final ed.z f37517c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final ed.z f37518d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final ed.z f37519e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final ed.z f37520f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final v0 f37521g = new v0(false);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final v0 f37522h = new v0(true);

    static {
        int i10 = 0;
        f37515a = new ed.z("RESUME_TOKEN", i10);
        f37516b = new ed.z("COMPLETING_ALREADY", i10);
        f37517c = new ed.z("COMPLETING_WAITING_CHILDREN", i10);
        f37518d = new ed.z("COMPLETING_RETRY", i10);
        f37519e = new ed.z("TOO_LATE_TO_CANCEL", i10);
        f37520f = new ed.z("SEALED", i10);
    }

    public static final Object a(Object obj) {
        d1 d1Var;
        e1 e1Var = obj instanceof e1 ? (e1) obj : null;
        return (e1Var == null || (d1Var = e1Var.f37491a) == null) ? obj : d1Var;
    }
}
