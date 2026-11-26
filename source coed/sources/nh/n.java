package nh;

import oh.p3;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29149a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f29150b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f29151c;

    public /* synthetic */ n(int i10, int i11, Object obj) {
        this.f29149a = i11;
        this.f29151c = obj;
        this.f29150b = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f29149a;
        int i11 = this.f29150b;
        Object obj = this.f29151c;
        switch (i10) {
            case 0:
                PlayerActivity playerActivity = ((o) obj).f29152a;
                u uVar = playerActivity.f33401o;
                if (uVar == null) {
                    uVar = null;
                }
                String str = uVar.g() ? "live" : "archive";
                String[] strArr = xa.k.f36809a;
                og.b0.a(ah.a.f(207696028499968L, strArr), ah.a.f(207794812747776L, strArr), str, ah.a.f(207816287584256L, strArr), Integer.valueOf(i11));
                playerActivity.finish();
                break;
            default:
                ((p3) obj).a(i11, false);
                break;
        }
        return cc.r.f5602a;
    }
}
