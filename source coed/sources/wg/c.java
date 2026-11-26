package wg;

import ag.k;
import android.util.JsonReader;
import cc.n;
import cc.r;
import hh.p;
import java.util.ArrayList;
import ng.e;
import pc.l;
import zf.h;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f36422a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f36423b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f36424c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f36425d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f36426e;

    public /* synthetic */ c(Object obj, Object obj2, Object obj3, Object obj4, int i10) {
        this.f36422a = i10;
        this.f36423b = obj;
        this.f36424c = obj2;
        this.f36425d = obj3;
        this.f36426e = obj4;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f36422a;
        Object obj = this.f36426e;
        Object obj2 = this.f36425d;
        Object obj3 = this.f36424c;
        Object obj4 = this.f36423b;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj4;
                ArrayList arrayList = (ArrayList) obj;
                fg.c cVar = new fg.c();
                cVar.f22876i = ((e) obj3).f29043a;
                n nVar = k.f605a;
                k.d(jsonReader, new p(cVar, jsonReader, (String) obj2));
                long j = cVar.f22874g;
                if (j <= 0 || cVar.f22875h <= j || xc.n.J(cVar.f22868a)) {
                    cVar = null;
                }
                if (cVar != null) {
                    arrayList.add(cVar);
                }
                break;
            default:
                ((h.a) obj4).d((zf.a) obj3, (pc.p) obj2, (l) obj);
                break;
        }
        return r.f5602a;
    }
}
