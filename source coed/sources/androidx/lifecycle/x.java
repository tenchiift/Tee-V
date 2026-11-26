package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public class x extends w {
    @Override // androidx.lifecycle.w
    public void i(T t10) {
        w.a("setValue");
        this.f3009g++;
        this.f3007e = t10;
        c(null);
    }

    public final void j(T t10) {
        boolean z10;
        synchronized (this.f3003a) {
            z10 = this.f3008f == w.f3002k;
            this.f3008f = t10;
        }
        if (z10) {
            o.b.s().t(this.j);
        }
    }
}
