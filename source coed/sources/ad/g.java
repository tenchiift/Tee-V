package ad;

import androidx.appcompat.widget.i;
import ed.r;
import zc.f2;
import zc.g0;
import zc.i0;
import zc.l0;
import zc.r0;
import zc.s0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public abstract class g extends y implements l0 {
    public s0 F(long j, f2 f2Var, gc.f fVar) {
        return i0.f37512a.F(j, f2Var, fVar);
    }

    @Override // zc.y
    public y S(int i10) {
        i.f(1);
        return this;
    }

    public abstract g T();

    @Override // zc.y
    public String toString() {
        g gVarT;
        String str;
        gd.c cVar = r0.f37554a;
        g gVar = r.f22573a;
        if (this == gVar) {
            str = "Dispatchers.Main";
        } else {
            try {
                gVarT = gVar.T();
            } catch (UnsupportedOperationException unused) {
                gVarT = null;
            }
            str = this == gVarT ? "Dispatchers.Main.immediate" : null;
        }
        if (str != null) {
            return str;
        }
        return getClass().getSimpleName() + '@' + g0.b(this);
    }
}
