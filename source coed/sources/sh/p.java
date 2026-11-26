package sh;

import android.app.Activity;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class p implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ArrayList f33073a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f33074b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f33075c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ fg.c f33076d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ pc.p f33077e;

    public p(ArrayList arrayList, Activity activity, pc.a aVar, fg.c cVar, pc.p pVar) {
        this.f33073a = arrayList;
        this.f33074b = activity;
        this.f33075c = aVar;
        this.f33076d = cVar;
        this.f33077e = pVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            if (this.f33073a.isEmpty()) {
                boolean z10 = vh.m1.f35931a;
                Activity activity = this.f33074b;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.future_show_sheet_search_none), null);
                this.f33075c.invoke();
                return;
            }
            h hVar = new h(this.f33076d.e(), (pc.a) null, 6);
            ArrayList arrayList = this.f33073a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                i10++;
                ng.h hVar2 = (ng.h) arrayList.get(i10);
                ah.e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(ah.e2.f765e, hVar2.f29064a);
                if (eVarH != null) {
                    ArrayList arrayList2 = arrayList;
                    h.d(hVar, hVar2.r(), eVarH.displayName() + "\n" + vh.j1.c(hVar2.u()) + "\n" + vh.j1.f(hVar2.u(), vh.j1.f35898a) + aw.ky + vh.j1.f(hVar2.v(), vh.j1.f35898a) + "  " + vh.j1.d(hVar2.u(), this.f33074b.getResources()), null, false, false, null, null, null, null, null, null, false, null, null, false, new q(this.f33077e, hVar2, eVarH), 65532);
                    arrayList = arrayList2;
                    size = size;
                }
            }
            hVar.g(this.f33074b);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
