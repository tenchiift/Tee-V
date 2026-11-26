package th;

import ag.g0;
import ag.h0;
import cc.r;
import dc.s;
import java.util.ArrayList;
import java.util.List;
import pc.q;

/* JADX INFO: loaded from: classes4.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f34497a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ArrayList f34498b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f34499c;

    public g(c cVar, ArrayList arrayList, Object obj) {
        this.f34497a = cVar;
        this.f34498b = arrayList;
        this.f34499c = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        c cVar = this.f34497a;
        try {
            q<? super String, ? super List<? extends T>, ? super T, r> qVar = cVar.f34530b;
            String strE = h0.E(s.h0(cVar.f34474g, "/", null, null, f.f34496a, 30));
            if (strE == null) {
                strE = cVar.i();
            }
            ArrayList arrayList = this.f34498b;
            Object objC0 = this.f34499c;
            if (objC0 == null) {
                objC0 = s.c0(arrayList);
            }
            qVar.invoke(strE, arrayList, objC0);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
