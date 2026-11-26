package g6;

import android.net.Uri;
import d7.j0;
import java.io.EOFException;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l5.l f23174a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public l5.h f23175b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public l5.e f23176c;

    public c(l5.l lVar) {
        this.f23174a = lVar;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0043  */
    public final void a(c7.i iVar, Uri uri, Map map, long j, long j10, w wVar) throws IOException {
        l5.e eVar = new l5.e(iVar, j, j10);
        this.f23176c = eVar;
        if (this.f23175b != null) {
            return;
        }
        l5.h[] hVarArrB = this.f23174a.b(uri, map);
        boolean z10 = true;
        if (hVarArrB.length == 1) {
            this.f23175b = hVarArrB[0];
        } else {
            for (l5.h hVar : hVarArrB) {
                try {
                    if (hVar.f(eVar)) {
                        this.f23175b = hVar;
                        eVar.f27332f = 0;
                        break;
                    } else {
                        boolean z11 = this.f23175b != null || eVar.f27330d == j;
                        d7.a.d(z11);
                        eVar.f27332f = 0;
                    }
                } catch (EOFException unused) {
                    if (this.f23175b != null || eVar.f27330d == j) {
                    }
                } catch (Throwable th2) {
                    if (this.f23175b == null && eVar.f27330d != j) {
                        z10 = false;
                    }
                    d7.a.d(z10);
                    eVar.f27332f = 0;
                    throw th2;
                }
                d7.a.d(z11);
                eVar.f27332f = 0;
            }
            if (this.f23175b == null) {
                List list = (List) map.get("Content-Type");
                StringBuilder sb2 = new StringBuilder("None of the available extractors (");
                int i10 = j0.f21513a;
                StringBuilder sb3 = new StringBuilder();
                for (int i11 = 0; i11 < hVarArrB.length; i11++) {
                    sb3.append(hVarArrB[i11].getClass().getSimpleName());
                    if (i11 < hVarArrB.length - 1) {
                        sb3.append(", ");
                    }
                }
                sb2.append(sb3.toString());
                sb2.append(") could read the stream [");
                sb2.append(list);
                sb2.append("].");
                String string = sb2.toString();
                uri.getClass();
                throw new f0(string, null, false, 1);
            }
        }
        this.f23175b.e(wVar);
    }
}
