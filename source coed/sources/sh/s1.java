package sh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33275a;

    public /* synthetic */ s1(int i10) {
        this.f33275a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10 = false;
        switch (this.f33275a) {
            case 0:
                if (kg.v0.a.f26953q) {
                    og.a0 a0Var = og.a0.f29882a;
                    if (og.a0.f()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 1:
                return new p3.k((View) obj);
            case 2:
                return ((ng.h) obj).k();
            case 3:
                return new th.h.a((View) obj);
            case 4:
                return Boolean.valueOf(obj == null);
            default:
                ((ah.d1.a) obj).p();
                return cc.r.f5602a;
        }
    }
}
