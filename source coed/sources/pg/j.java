package pg;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements c7.i.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c7.i.a f31032a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31033b;

    public j(c7.q qVar, String str) {
        this.f31032a = qVar;
        this.f31033b = str;
    }

    @Override // c7.i.a
    public final c7.i a() {
        return new i(this.f31032a.a(), this.f31033b);
    }
}
