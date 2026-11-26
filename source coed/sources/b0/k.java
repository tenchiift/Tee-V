package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class k extends p {
    @Override // b0.p, b0.d
    public final void a(d dVar) {
        a0.b bVar = (a0.b) this.f4391b;
        int i10 = bVar.f7t0;
        f fVar = this.f4397h;
        ArrayList arrayList = fVar.f4367l;
        int size = arrayList.size();
        int i11 = 0;
        int i12 = 0;
        int i13 = -1;
        while (i12 < size) {
            Object obj = arrayList.get(i12);
            i12++;
            int i14 = ((f) obj).f4363g;
            if (i13 == -1 || i14 < i13) {
                i13 = i14;
            }
            if (i11 < i14) {
                i11 = i14;
            }
        }
        if (i10 == 0 || i10 == 2) {
            fVar.d(i13 + bVar.f9v0);
        } else {
            fVar.d(i11 + bVar.f9v0);
        }
    }

    @Override // b0.p
    public final void d() {
        a0.h hVar = this.f4391b;
        if (hVar instanceof a0.b) {
            f fVar = this.f4397h;
            fVar.f4358b = true;
            ArrayList arrayList = fVar.f4367l;
            a0.b bVar = (a0.b) hVar;
            int i10 = bVar.f7t0;
            boolean z10 = bVar.f8u0;
            int i11 = 0;
            if (i10 == 0) {
                fVar.f4361e = f.a.f4371d;
                while (i11 < bVar.f127s0) {
                    a0.h hVar2 = bVar.f126r0[i11];
                    if (z10 || hVar2.f64i0 != 8) {
                        f fVar2 = hVar2.f53d.f4397h;
                        fVar2.f4366k.add(fVar);
                        arrayList.add(fVar2);
                    }
                    i11++;
                }
                m(this.f4391b.f53d.f4397h);
                m(this.f4391b.f53d.f4398i);
                return;
            }
            if (i10 == 1) {
                fVar.f4361e = f.a.f4372e;
                while (i11 < bVar.f127s0) {
                    a0.h hVar3 = bVar.f126r0[i11];
                    if (z10 || hVar3.f64i0 != 8) {
                        f fVar3 = hVar3.f53d.f4398i;
                        fVar3.f4366k.add(fVar);
                        arrayList.add(fVar3);
                    }
                    i11++;
                }
                m(this.f4391b.f53d.f4397h);
                m(this.f4391b.f53d.f4398i);
                return;
            }
            if (i10 == 2) {
                fVar.f4361e = f.a.f4373f;
                while (i11 < bVar.f127s0) {
                    a0.h hVar4 = bVar.f126r0[i11];
                    if (z10 || hVar4.f64i0 != 8) {
                        f fVar4 = hVar4.f55e.f4397h;
                        fVar4.f4366k.add(fVar);
                        arrayList.add(fVar4);
                    }
                    i11++;
                }
                m(this.f4391b.f55e.f4397h);
                m(this.f4391b.f55e.f4398i);
                return;
            }
            if (i10 != 3) {
                return;
            }
            fVar.f4361e = f.a.f4374g;
            while (i11 < bVar.f127s0) {
                a0.h hVar5 = bVar.f126r0[i11];
                if (z10 || hVar5.f64i0 != 8) {
                    f fVar5 = hVar5.f55e.f4398i;
                    fVar5.f4366k.add(fVar);
                    arrayList.add(fVar5);
                }
                i11++;
            }
            m(this.f4391b.f55e.f4397h);
            m(this.f4391b.f55e.f4398i);
        }
    }

    @Override // b0.p
    public final void e() {
        a0.h hVar = this.f4391b;
        if (hVar instanceof a0.b) {
            int i10 = ((a0.b) hVar).f7t0;
            f fVar = this.f4397h;
            if (i10 == 0 || i10 == 1) {
                hVar.f48a0 = fVar.f4363g;
            } else {
                hVar.f50b0 = fVar.f4363g;
            }
        }
    }

    @Override // b0.p
    public final void f() {
        this.f4392c = null;
        this.f4397h.c();
    }

    @Override // b0.p
    public final boolean k() {
        return false;
    }

    public final void m(f fVar) {
        f fVar2 = this.f4397h;
        fVar2.f4366k.add(fVar);
        fVar.f4367l.add(fVar2);
    }
}
