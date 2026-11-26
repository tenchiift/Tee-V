package hh;

import ah.p1;
import android.app.Activity;
import sh.a3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24085a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24086b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24087c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f24088d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f24089e;

    public /* synthetic */ k(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f24085a = i10;
        this.f24086b = obj;
        this.f24087c = obj2;
        this.f24088d = obj3;
        this.f24089e = obj4;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f24085a;
        Object obj = this.f24089e;
        Object obj2 = this.f24088d;
        Object obj3 = this.f24087c;
        Object obj4 = this.f24086b;
        switch (i10) {
            case 0:
                return new g0((o) obj4, (o.a) obj3, (n) obj2, (z) obj, null, null);
            case 1:
                oh.u.d((ng.c) obj4, (Activity) obj3, (pc.a) obj2, (pc.l) obj);
                return cc.r.f5602a;
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.channel_move_new_cat);
                ah.a.f(125597728636928L, xa.k.f36809a);
                new a3(string, false, null, 14).q((Activity) obj4, new p1((k) obj3, 7), new p(5, (ng.c) obj2, (pc.a) obj));
                return cc.r.f5602a;
            default:
                ag.g0.d(new nh.x((pc.a) obj4, (pc.a) obj3, (vh.h0.a) obj2, (Activity) obj, 3));
                return cc.r.f5602a;
        }
    }
}
