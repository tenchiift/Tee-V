package p8;

import android.view.View;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final View f30898a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f30899b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f30900c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f30901d;

    public f(View view) {
        this.f30898a = view;
    }

    public final void a() {
        int i10 = this.f30901d;
        View view = this.f30898a;
        i0.l(i10 - (view.getTop() - this.f30899b), view);
        i0.k(0 - (view.getLeft() - this.f30900c), view);
    }

    public final boolean b(int i10) {
        if (this.f30901d == i10) {
            return false;
        }
        this.f30901d = i10;
        a();
        return true;
    }
}
