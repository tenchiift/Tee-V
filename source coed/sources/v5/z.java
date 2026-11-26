package v5;

import com.google.android.exoplayer2.Format;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<Format> f35344a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l5.w[] f35345b;

    public z(List<Format> list) {
        this.f35344a = list;
        this.f35345b = new l5.w[list.size()];
    }

    public final void a(l5.j jVar, d0.c cVar) {
        int i10 = 0;
        while (true) {
            l5.w[] wVarArr = this.f35345b;
            if (i10 >= wVarArr.length) {
                return;
            }
            cVar.a();
            cVar.b();
            l5.w wVarB = jVar.b(cVar.f35086d, 3);
            Format format = this.f35344a.get(i10);
            String str = format.f9425l;
            d7.a.a("Invalid closed caption mime type provided: " + str, "application/cea-608".equals(str) || "application/cea-708".equals(str));
            String str2 = format.f9415a;
            if (str2 == null) {
                cVar.b();
                str2 = cVar.f35087e;
            }
            Format.b bVar = new Format.b();
            bVar.f9439a = str2;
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
