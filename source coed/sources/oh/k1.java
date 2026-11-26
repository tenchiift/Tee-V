package oh;

import androidx.fragment.app.FragmentActivity;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final class k1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ FragmentActivity f30401a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f30402b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.c f30403c;

    public k1(FragmentActivity fragmentActivity, ng.e eVar, ng.c cVar) {
        this.f30401a = fragmentActivity;
        this.f30402b = eVar;
        this.f30403c = cVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        try {
            FragmentActivity fragmentActivity = this.f30401a;
            ng.e eVar = this.f30402b;
            ng.c cVar = this.f30403c;
            if (cVar != null) {
                str = cVar.f29019c;
            } else {
                ng.c cVar2 = eVar.f29048f;
                str = cVar2 != null ? cVar2.f29019c : null;
            }
            nh.u.a.a(fragmentActivity, 0, eVar, null, new Bread(str, eVar.f29043a), 0L, null, false, false, 0, 1000);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
