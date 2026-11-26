package sh;

import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f33336a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ nh.u f33337b;

    public /* synthetic */ w1(int i10, nh.u uVar) {
        this.f33336a = i10;
        this.f33337b = uVar;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f33336a) {
            case 0:
                vh.h0.b(this.f33337b, true, 60000L);
                break;
            default:
                nh.u uVar = this.f33337b;
                View view = uVar.f29189a.f33408w;
                if (view != null) {
                    view.setVisibility(8);
                }
                og.i0 i0Var = uVar.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                i0Var.z(false);
                break;
        }
        return cc.r.f5602a;
    }
}
