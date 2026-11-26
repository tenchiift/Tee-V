package b0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class g extends f {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f4377m;

    public g(p pVar) {
        super(pVar);
        if (pVar instanceof l) {
            this.f4361e = f.a.f4369b;
        } else {
            this.f4361e = f.a.f4370c;
        }
    }

    @Override // b0.f
    public final void d(int i10) {
        if (this.j) {
            return;
        }
        this.j = true;
        this.f4363g = i10;
        ArrayList arrayList = this.f4366k;
        int size = arrayList.size();
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            d dVar = (d) obj;
            dVar.a(dVar);
        }
    }
}
