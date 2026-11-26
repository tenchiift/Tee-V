package s8;

import android.view.View;
import java.util.List;
import t0.t0;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public final class d extends t0.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final View f32630b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f32631c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f32632d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int[] f32633e = new int[2];

    public d(View view) {
        this.f32630b = view;
    }

    @Override // t0.t0.b
    public final void a(t0 t0Var) {
        this.f32630b.setTranslationY(0.0f);
    }

    @Override // t0.t0.b
    public final void b(t0 t0Var) {
        View view = this.f32630b;
        int[] iArr = this.f32633e;
        view.getLocationOnScreen(iArr);
        this.f32631c = iArr[1];
    }

    @Override // t0.t0.b
    public final x0 c(x0 x0Var, List<t0> list) {
        for (t0 t0Var : list) {
            if ((t0Var.f33951a.d() & 8) != 0) {
                this.f32630b.setTranslationY(o8.a.c(this.f32632d, t0Var.f33951a.c(), 0));
                break;
            }
        }
        return x0Var;
    }

    @Override // t0.t0.b
    public final t0.a d(t0 t0Var, t0.a aVar) {
        View view = this.f32630b;
        int[] iArr = this.f32633e;
        view.getLocationOnScreen(iArr);
        int i10 = this.f32631c - iArr[1];
        this.f32632d = i10;
        view.setTranslationY(i10);
        return aVar;
    }
}
