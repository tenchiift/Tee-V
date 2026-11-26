package ah;

import android.app.Activity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class g3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dg.a f804a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f805b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a<cc.r> f806c;

    public g3(Activity activity, dg.a aVar, pc.a aVar2) {
        this.f804a = aVar;
        this.f805b = activity;
        this.f806c = aVar2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String strE = ag.h0.E((String) obj);
        dg.a aVar = this.f804a;
        if (strE != null && strE.length() == 4 && androidx.lifecycle.s.l(strE)) {
            aVar.f21827e = strE;
        } else {
            aVar.f21827e = null;
        }
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        b3.e(aVar);
        b3.f(this.f805b, aVar, this.f806c);
        return cc.r.f5602a;
    }
}
