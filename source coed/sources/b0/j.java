package b0;

/* JADX INFO: loaded from: classes.dex */
public final class j extends p {
    @Override // b0.p, b0.d
    public final void a(d dVar) {
        f fVar = this.f4397h;
        if (fVar.f4359c && !fVar.j) {
            fVar.d((int) ((((f) fVar.f4367l.get(0)).f4363g * ((a0.k) this.f4391b).f120r0) + 0.5f));
        }
    }

    @Override // b0.p
    public final void d() {
        a0.h hVar = this.f4391b;
        a0.k kVar = (a0.k) hVar;
        int i10 = kVar.f121s0;
        int i11 = kVar.f122t0;
        int i12 = kVar.f124v0;
        f fVar = this.f4397h;
        if (i12 == 1) {
            if (i10 != -1) {
                fVar.f4367l.add(hVar.V.f53d.f4397h);
                this.f4391b.V.f53d.f4397h.f4366k.add(fVar);
                fVar.f4362f = i10;
            } else if (i11 != -1) {
                fVar.f4367l.add(hVar.V.f53d.f4398i);
                this.f4391b.V.f53d.f4398i.f4366k.add(fVar);
                fVar.f4362f = -i11;
            } else {
                fVar.f4358b = true;
                fVar.f4367l.add(hVar.V.f53d.f4398i);
                this.f4391b.V.f53d.f4398i.f4366k.add(fVar);
            }
            m(this.f4391b.f53d.f4397h);
            m(this.f4391b.f53d.f4398i);
            return;
        }
        if (i10 != -1) {
            fVar.f4367l.add(hVar.V.f55e.f4397h);
            this.f4391b.V.f55e.f4397h.f4366k.add(fVar);
            fVar.f4362f = i10;
        } else if (i11 != -1) {
            fVar.f4367l.add(hVar.V.f55e.f4398i);
            this.f4391b.V.f55e.f4398i.f4366k.add(fVar);
            fVar.f4362f = -i11;
        } else {
            fVar.f4358b = true;
            fVar.f4367l.add(hVar.V.f55e.f4398i);
            this.f4391b.V.f55e.f4398i.f4366k.add(fVar);
        }
        m(this.f4391b.f55e.f4397h);
        m(this.f4391b.f55e.f4398i);
    }

    @Override // b0.p
    public final void e() {
        a0.h hVar = this.f4391b;
        int i10 = ((a0.k) hVar).f124v0;
        f fVar = this.f4397h;
        if (i10 == 1) {
            hVar.f48a0 = fVar.f4363g;
        } else {
            hVar.f50b0 = fVar.f4363g;
        }
    }

    @Override // b0.p
    public final void f() {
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
