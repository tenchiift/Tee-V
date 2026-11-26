package c7;

import d7.j0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public abstract class e implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f5395a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<c0> f5396b = new ArrayList<>(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f5397c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public l f5398d;

    public e(boolean z10) {
        this.f5395a = z10;
    }

    @Override // c7.i
    public Map c() {
        return Collections.EMPTY_MAP;
    }

    @Override // c7.i
    public final void h(c0 c0Var) {
        c0Var.getClass();
        ArrayList<c0> arrayList = this.f5396b;
        if (arrayList.contains(c0Var)) {
            return;
        }
        arrayList.add(c0Var);
        this.f5397c++;
    }

    public final void q(int i10) {
        l lVar = this.f5398d;
        int i11 = j0.f21513a;
        for (int i12 = 0; i12 < this.f5397c; i12++) {
            this.f5396b.get(i12).e(lVar, this.f5395a, i10);
        }
    }

    public final void r() {
        l lVar = this.f5398d;
        int i10 = j0.f21513a;
        for (int i11 = 0; i11 < this.f5397c; i11++) {
            this.f5396b.get(i11).d(lVar, this.f5395a);
        }
        this.f5398d = null;
    }

    public final void s(l lVar) {
        for (int i10 = 0; i10 < this.f5397c; i10++) {
            this.f5396b.get(i10).getClass();
        }
    }

    public final void t(l lVar) {
        this.f5398d = lVar;
        for (int i10 = 0; i10 < this.f5397c; i10++) {
            this.f5396b.get(i10).b(this, lVar, this.f5395a);
        }
    }
}
