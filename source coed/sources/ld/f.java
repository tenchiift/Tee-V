package ld;

/* JADX INFO: loaded from: classes3.dex */
public final class f implements kd.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f27685a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f27686b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final kd.r f27687c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f27688a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f27689b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f27690c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public kd.r f27691d;
    }

    public f(String str, boolean z10, kd.r rVar) {
        this.f27685a = str;
        this.f27686b = z10;
        this.f27687c = rVar;
    }

    @Override // kd.b
    public final boolean a() {
        return this.f27686b;
    }

    @Override // kd.b
    public final kd.r b() {
        return this.f27687c;
    }

    @Override // kd.b
    public final String getName() {
        return this.f27685a;
    }
}
