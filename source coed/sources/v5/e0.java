package v5;

import com.google.android.exoplayer2.Format;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<Format> f35099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l5.w[] f35100b;

    public e0(List<Format> list) {
        this.f35099a = list;
        this.f35100b = new l5.w[list.size()];
    }

    public final void a(long j, d7.x xVar) {
        if (xVar.a() < 9) {
            return;
        }
        int iD = xVar.d();
        int iD2 = xVar.d();
        int iQ = xVar.q();
        if (iD == 434 && iD2 == 1195456820 && iQ == 3) {
            l5.b.b(j, xVar, this.f35100b);
        }
    }

    public final void b(l5.j jVar, d0.c cVar) {
        int i10 = 0;
        while (true) {
            l5.w[] wVarArr = this.f35100b;
            if (i10 >= wVarArr.length) {
                return;
            }
            cVar.a();
            cVar.b();
            l5.w wVarB = jVar.b(cVar.f35086d, 3);
            Format format = this.f35099a.get(i10);
            String str = format.f9425l;
            d7.a.a("Invalid closed caption mime type provided: " + str, "application/cea-608".equals(str) || "application/cea-708".equals(str));
            Format.b bVar = new Format.b();
            cVar.b();
            bVar.f9439a = cVar.f35087e;
            bVar.f9448k = str;
            bVar.f9442d = format.f9418d;
            bVar.f9441c = format.f9417c;
            bVar.C = format.D;
            bVar.f9450m = format.f9427n;
            wVarB.b(new Format(bVar));
            wVarArr[i10] = wVarB;
            i10++;
        }
    }
}
