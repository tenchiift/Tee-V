package cb;

import android.view.View;
import c5.n1;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import d7.j0;
import e5.l;
import e7.p;
import java.io.File;
import wb.m;
import wb.s;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class e implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5560a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5561b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5562c;

    public /* synthetic */ e(int i10, Object obj, Object obj2) {
        this.f5560a = i10;
        this.f5561b = obj;
        this.f5562c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f5560a) {
            case 0:
                ((f) this.f5561b).f5567e.d((View) this.f5562c);
                break;
            case 1:
                ((MaxFullscreenAdImpl) this.f5561b).a((String) this.f5562c);
                break;
            case 2:
                l.a aVar = (l.a) this.f5561b;
                String str = (String) this.f5562c;
                l lVar = aVar.f22215b;
                int i10 = j0.f21513a;
                lVar.o(str);
                break;
            case 3:
                p pVar = (p) this.f5561b;
                f5.e eVar = (f5.e) this.f5562c;
                synchronized (eVar) {
                }
                n1.b bVar = pVar.f22431b;
                int i11 = j0.f21513a;
                n1 n1Var = n1.this;
                d5.a aVar2 = n1Var.f5157l;
                d5.b.a aVarC0 = aVar2.c0(aVar2.f21429c.f21439e);
                aVar2.f0(aVarC0, 1025, new a9.b(aVarC0, eVar));
                n1Var.f5164s = null;
                break;
            default:
                m mVar = (m) this.f5561b;
                s.b(new File(mVar.f36198a + mVar.f36199b, (String) this.f5562c));
                break;
        }
    }
}
