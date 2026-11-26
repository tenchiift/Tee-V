package a0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class l extends h {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public h[] f126r0 = new h[4];

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f127s0 = 0;

    public final void R(int i10, b0.o oVar, ArrayList arrayList) {
        for (int i11 = 0; i11 < this.f127s0; i11++) {
            h hVar = this.f126r0[i11];
            ArrayList<h> arrayList2 = oVar.f4385a;
            if (!arrayList2.contains(hVar)) {
                arrayList2.add(hVar);
            }
        }
        for (int i12 = 0; i12 < this.f127s0; i12++) {
            b0.i.a(this.f126r0[i12], i10, arrayList, oVar);
        }
    }

    public void S() {
    }
}
