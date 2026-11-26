package a3;

import dc.i;
import dc.p;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.b0;
import vd.g0;
import vd.i0;
import vd.j;
import vd.k;
import vd.l;
import vd.z;

/* JADX INFO: loaded from: classes.dex */
public final class e extends l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f320b;

    public e(l lVar) {
        this.f320b = lVar;
    }

    @Override // vd.l
    public final g0 a(z zVar) throws IOException {
        return this.f320b.a(zVar);
    }

    @Override // vd.l
    public final void b(z zVar, z zVar2) throws IOException {
        this.f320b.b(zVar, zVar2);
    }

    @Override // vd.l
    public final void c(z zVar) throws IOException {
        this.f320b.c(zVar);
    }

    @Override // vd.l
    public final void d(z zVar) throws IOException {
        this.f320b.d(zVar);
    }

    @Override // vd.l
    public final List f(z zVar) throws IOException {
        List<z> listF = this.f320b.f(zVar);
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = listF.iterator();
        while (it.hasNext()) {
            arrayList.add((z) it.next());
        }
        p.R(arrayList);
        return arrayList;
    }

    @Override // vd.l
    public final k h(z zVar) throws IOException {
        k kVarH = this.f320b.h(zVar);
        if (kVarH == null) {
            return null;
        }
        z zVar2 = kVarH.f35430c;
        return zVar2 == null ? kVarH : new k(kVarH.f35428a, kVarH.f35429b, zVar2, kVarH.f35431d, kVarH.f35432e, kVarH.f35433f, kVarH.f35434g, kVarH.f35435h);
    }

    @Override // vd.l
    public final j i(z zVar) throws IOException {
        return this.f320b.i(zVar);
    }

    @Override // vd.l
    public final g0 j(z zVar) throws IOException {
        z zVarB = zVar.b();
        if (zVarB != null) {
            i iVar = new i();
            while (zVarB != null && !e(zVarB)) {
                iVar.addFirst(zVarB);
                zVarB = zVarB.b();
            }
            Iterator<E> it = iVar.iterator();
            while (it.hasNext()) {
                c((z) it.next());
            }
        }
        return this.f320b.j(zVar);
    }

    @Override // vd.l
    public final i0 k(z zVar) throws IOException {
        return this.f320b.k(zVar);
    }

    public final String toString() {
        return b0.a(getClass()).c() + '(' + this.f320b + ')';
    }
}
