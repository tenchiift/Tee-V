package androidx.recyclerview.widget;

import android.graphics.Rect;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final RecyclerView.o f4062a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f4063b = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f4064c = new Rect();

    public t(RecyclerView.o oVar) {
        this.f4062a = oVar;
    }

    public static t a(RecyclerView.o oVar, int i10) {
        if (i10 == 0) {
            return new r(oVar);
        }
        if (i10 == 1) {
            return new s(oVar);
        }
        throw new IllegalArgumentException("invalid orientation");
    }

    public abstract int b(View view);

    public abstract int c(View view);

    public abstract int d(View view);

    public abstract int e(View view);

    public abstract int f();

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public abstract int k();

    public abstract int l();

    public abstract int m(View view);

    public abstract int n(View view);

    public abstract void o(int i10);
}
