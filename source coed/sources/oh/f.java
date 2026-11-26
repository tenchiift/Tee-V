package oh;

import android.app.Activity;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class f implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30285a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30286b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30287c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f30288d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f30289e;

    public /* synthetic */ f(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f30285a = i10;
        this.f30286b = obj;
        this.f30287c = obj2;
        this.f30288d = obj3;
        this.f30289e = obj4;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f30285a;
        Object obj = this.f30289e;
        Object obj2 = this.f30288d;
        Object obj3 = this.f30287c;
        Object obj4 = this.f30286b;
        switch (i10) {
            case 0:
                cc.n nVar = (cc.n) obj2;
                pc.a aVar = (pc.a) obj;
                List list = (List) nVar.getValue();
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_fav_channels);
                ah.a.f(125937031053312L, xa.k.f36809a);
                lh.t tVar = new lh.t((Activity) obj4, list, (lh.f) obj3, new kg.m2(26));
                List list2 = (List) nVar.getValue();
                ArrayList arrayList = new ArrayList();
                for (Object obj5 : list2) {
                    ah.e2.f761a.getClass();
                    ah.e2.f769i.getClass();
                    if (ah.v1.h((ng.e) obj5)) {
                        arrayList.add(obj5);
                    }
                }
                tVar.b(arrayList, new lh.k(aVar, 1));
                break;
            default:
                ((i1) obj4).a((ArrayList) obj3, (hh.v.b) obj2, (String) obj);
                break;
        }
        return cc.r.f5602a;
    }
}
