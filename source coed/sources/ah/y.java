package ah;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1111a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f1112b;

    public /* synthetic */ y(int i10, ArrayList arrayList) {
        this.f1111a = i10;
        this.f1112b = arrayList;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f1111a) {
            case 0:
                return Boolean.valueOf(!this.f1112b.contains((ng.e) obj));
            default:
                ng.e eVar = (ng.e) obj;
                e2.f761a.getClass();
                e2.f769i.getClass();
                if (v1.h(eVar)) {
                    this.f1112b.add(eVar);
                }
                return cc.r.f5602a;
        }
    }
}
