package cd;

import com.google.android.gms.cast.framework.media.widget.CastSeekBar;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class h0 implements r0, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f5648a;

    public /* synthetic */ h0(Object obj) {
        this.f5648a = obj;
    }

    public void a(int i10, boolean z10) {
        m7.b bVar = (m7.b) this.f5648a;
        if (!z10) {
            bVar.getClass();
            return;
        }
        for (com.google.android.gms.internal.cast.w wVar : bVar.f28255d) {
            bVar.f28256e.g();
            wVar.g();
        }
    }

    public void b(CastSeekBar castSeekBar) {
        m7.b bVar = (m7.b) this.f5648a;
        bVar.getClass();
        int progress = castSeekBar.getProgress();
        bg.g gVar = bVar.f28256e;
        Iterator it = bVar.f28255d.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            } else {
                ((com.google.android.gms.internal.cast.w) it.next()).f(true);
            }
        }
        k7.d dVarP = bVar.p();
        if (dVarP == null || !dVarP.j()) {
            return;
        }
        long jG = gVar.g() + ((long) progress);
        dVarP.s(new i7.e(jG, dVarP.l() && gVar.n(jG)));
    }

    @Override // cd.d
    public Object collect(e eVar, gc.d dVar) throws Throwable {
        ((s0) this.f5648a).collect(eVar, dVar);
        return hc.a.f23978a;
    }

    @Override // cd.r0
    public Object getValue() {
        return ((s0) this.f5648a).getValue();
    }
}
