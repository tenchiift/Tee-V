package c5;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5198a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5199b;

    public /* synthetic */ p(Object obj, int i10) {
        this.f5198a = i10;
        this.f5199b = obj;
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        switch (this.f5198a) {
            case 0:
                ((g1.b) obj).H(((e1) this.f5199b).f4972f);
                break;
            default:
                ((g1.b) obj).R(((i5.h) this.f5199b).c(), 3);
                break;
        }
    }
}
