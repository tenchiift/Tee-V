package ah;

import android.app.Activity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class c3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dg.a f723a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f724b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f725c;

    public c3(Activity activity, dg.a aVar, pc.a aVar2) {
        this.f723a = aVar;
        this.f724b = activity;
        this.f725c = aVar2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String strE = ag.h0.E((String) obj);
        dg.a aVar = this.f723a;
        if (strE != null && !strE.equals(aVar.f21824b)) {
            aVar.f21824b = strE;
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            b3.e(aVar);
        }
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList2 = b3.f659a;
        b3.f(this.f724b, aVar, this.f725c);
        return cc.r.f5602a;
    }
}
