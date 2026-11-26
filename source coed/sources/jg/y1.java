package jg;

import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.VodPlayActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class y1 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ sh.x f25818a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f25819b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ studio.scillarium.ottnavigator.i f25820c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ jh.j f25821d;

    public y1(sh.x xVar, ArrayList arrayList, studio.scillarium.ottnavigator.i iVar, jh.j jVar) {
        this.f25818a = xVar;
        this.f25819b = arrayList;
        this.f25820c = iVar;
        this.f25821d = jVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ArrayList arrayList = this.f25819b;
        studio.scillarium.ottnavigator.i iVar = this.f25820c;
        VodPlayActivity vodPlayActivity = iVar.f33615a;
        try {
            this.f25818a.b();
            if (arrayList.size() <= 1) {
                boolean z10 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                vh.m1.B(vodPlayActivity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
                return;
            }
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.switch_to_another_series_episode), (pc.a) null, 6);
            for (jh.j jVar : dc.s.r0(arrayList, new z1())) {
                if (kotlin.jvm.internal.l.a(jVar, this.f25821d)) {
                    sh.h.d(hVar, jVar.f25967c.d(), null, null, false, false, null, null, null, null, null, null, true, null, null, false, w1.f25801a, 63486);
                } else {
                    sh.h.d(hVar, jVar.f25967c.d(), null, null, false, false, null, null, null, null, null, null, false, null, null, false, new x1(iVar, jVar, 0), 65534);
                }
            }
            hVar.g(vodPlayActivity);
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
