package oh;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30110a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.c f30111b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f30112c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ pc.a f30113d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.l f30114e;

    public /* synthetic */ a(int i10, Activity activity, ng.c cVar, pc.a aVar, pc.l lVar) {
        this.f30110a = i10;
        this.f30111b = cVar;
        this.f30112c = activity;
        this.f30113d = aVar;
        this.f30114e = lVar;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0034  */
    @Override // pc.a
    public final Object invoke() {
        switch (this.f30110a) {
            case 0:
                ng.c cVar = this.f30111b;
                og.i iVar = cVar.f29017a;
                og.i iVar2 = og.i.Adult;
                Activity activity = this.f30112c;
                pc.a aVar = this.f30113d;
                pc.l lVar = this.f30114e;
                if (iVar == iVar2) {
                    cc.n nVar = ah.x3.f1092a;
                    if (ah.x3.c(1)) {
                        ah.x3.e(1, activity, new jh.h(cVar, activity, aVar, lVar, 1));
                    } else {
                        u.d(cVar, activity, aVar, lVar);
                    }
                } else {
                    u.d(cVar, activity, aVar, lVar);
                }
                break;
            default:
                u.b(this.f30111b, this.f30112c, this.f30113d, this.f30114e);
                break;
        }
        return cc.r.f5602a;
    }
}
