package a0;

import androidx.constraintlayout.widget.ConstraintLayout;

/* JADX INFO: loaded from: classes.dex */
public class o extends l {

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f129t0 = 0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f130u0 = 0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f131v0 = 0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public int f132w0 = 0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public int f133x0 = 0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f134y0 = 0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public boolean f135z0 = false;
    public int A0 = 0;
    public int B0 = 0;
    public final b0.b.a C0 = new b0.b.a();
    public b0.b.InterfaceC0047b D0 = null;

    @Override // a0.l
    public final void S() {
        for (int i10 = 0; i10 < this.f127s0; i10++) {
            h hVar = this.f126r0[i10];
            if (hVar != null) {
                hVar.G = true;
            }
        }
    }

    public void T(int i10, int i11, int i12, int i13) {
    }

    public final void U(h hVar, h.a aVar, int i10, h.a aVar2, int i11) {
        b0.b.InterfaceC0047b interfaceC0047b;
        h hVar2;
        while (true) {
            interfaceC0047b = this.D0;
            if (interfaceC0047b != null || (hVar2 = this.V) == null) {
                break;
            } else {
                this.D0 = ((i) hVar2).f95v0;
            }
        }
        b0.b.a aVar3 = this.C0;
        aVar3.f4338a = aVar;
        aVar3.f4339b = aVar2;
        aVar3.f4340c = i10;
        aVar3.f4341d = i11;
        ((ConstraintLayout.b) interfaceC0047b).b(hVar, aVar3);
        hVar.O(aVar3.f4342e);
        hVar.L(aVar3.f4343f);
        hVar.E = aVar3.f4345h;
        hVar.I(aVar3.f4344g);
    }
}
