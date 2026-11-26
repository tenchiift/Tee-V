package gc;

import androidx.appcompat.widget.x;
import fh.h0;
import java.io.Serializable;
import kotlin.jvm.internal.l;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class c implements f, Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f23463a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f.b f23464b;

    public c(f fVar, f.b bVar) {
        this.f23463a = fVar;
        this.f23464b = bVar;
    }

    public final boolean equals(Object obj) {
        boolean zA;
        if (this == obj) {
            return true;
        }
        if (obj instanceof c) {
            c cVar = (c) obj;
            int i10 = 2;
            c cVar2 = cVar;
            int i11 = 2;
            while (true) {
                f fVar = cVar2.f23463a;
                cVar2 = fVar instanceof c ? (c) fVar : null;
                if (cVar2 == null) {
                    break;
                }
                i11++;
            }
            c cVar3 = this;
            while (true) {
                f fVar2 = cVar3.f23463a;
                cVar3 = fVar2 instanceof c ? (c) fVar2 : null;
                if (cVar3 == null) {
                    break;
                }
                i10++;
            }
            if (i11 == i10) {
                c cVar4 = this;
                while (true) {
                    f.b bVar = cVar4.f23464b;
                    if (!l.a(cVar.get(bVar.getKey()), bVar)) {
                        zA = false;
                        break;
                    }
                    f fVar3 = cVar4.f23463a;
                    if (!(fVar3 instanceof c)) {
                        f.b bVar2 = (f.b) fVar3;
                        zA = l.a(cVar.get(bVar2.getKey()), bVar2);
                        break;
                    }
                    cVar4 = (c) fVar3;
                }
                if (zA) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // gc.f
    public final <R> R fold(R r10, p<? super R, ? super f.b, ? extends R> pVar) {
        return (R) pVar.invoke(this.f23463a.fold(r10, pVar), this.f23464b);
    }

    @Override // gc.f
    public final <E extends f.b> E get(f.c<E> cVar) {
        c cVar2 = this;
        while (true) {
            E e10 = (E) cVar2.f23464b.get(cVar);
            if (e10 != null) {
                return e10;
            }
            f fVar = cVar2.f23463a;
            if (!(fVar instanceof c)) {
                return (E) fVar.get(cVar);
            }
            cVar2 = (c) fVar;
        }
    }

    public final int hashCode() {
        return this.f23464b.hashCode() + this.f23463a.hashCode();
    }

    @Override // gc.f
    public final f minusKey(f.c<?> cVar) {
        f.b bVar = this.f23464b;
        f.b bVar2 = bVar.get(cVar);
        f fVar = this.f23463a;
        if (bVar2 != null) {
            return fVar;
        }
        f fVarMinusKey = fVar.minusKey(cVar);
        if (fVarMinusKey == fVar) {
            return this;
        }
        return fVarMinusKey == g.f23466a ? bVar : new c(fVarMinusKey, bVar);
    }

    @Override // gc.f
    public final f plus(f fVar) {
        return f.a.a(this, fVar);
    }

    public final String toString() {
        return x.e(new StringBuilder("["), (String) fold("", new h0(1)), ']');
    }
}
