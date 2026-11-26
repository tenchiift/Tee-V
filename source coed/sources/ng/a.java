package ng;

import cc.r;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29010a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ pc.a f29011b;

    public /* synthetic */ a(pc.a aVar, int i10) {
        this.f29010a = i10;
        this.f29011b = aVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f29010a) {
            case 0:
                pc.a aVar = this.f29011b;
                if (aVar != null) {
                    aVar.invoke();
                }
                break;
            case 1:
                this.f29011b.invoke();
                break;
            default:
                pc.a aVar2 = this.f29011b;
                if (aVar2 != null) {
                    aVar2.invoke();
                }
                break;
        }
        return r.f5602a;
    }
}
