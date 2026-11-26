package androidx.appcompat.app;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r implements androidx.transition.g.InterfaceC0040g, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1445a = 1;

    public /* synthetic */ r() {
    }

    public /* synthetic */ r(d5.b.a aVar) {
    }

    public /* synthetic */ r(d5.b.a aVar, g6.n nVar) {
    }

    public static int a(int i10, int i11, int i12, int i13) {
        return ((i10 * i11) / i12) + i13;
    }

    public static StringBuilder b(String str, String str2, String str3) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(str2);
        sb2.append(str3);
        return sb2;
    }

    @Override // androidx.transition.g.InterfaceC0040g
    public void c(androidx.transition.g.f fVar, androidx.transition.g gVar, boolean z10) {
        fVar.b(gVar);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f1445a) {
            case 4:
                bVar.f();
                break;
            default:
                bVar.u();
                break;
        }
    }
}
