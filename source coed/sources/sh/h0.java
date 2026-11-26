package sh;

import android.app.Dialog;
import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h0 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32866a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f32867b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f32868c;

    public /* synthetic */ h0(int i10, Object obj, Object obj2) {
        this.f32866a = i10;
        this.f32867b = obj;
        this.f32868c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f32866a) {
            case 0:
                Dialog dialog = (Dialog) this.f32867b;
                i0 i0Var = (i0) this.f32868c;
                dialog.dismiss();
                nh.l lVar = i0Var.f32898a.f29189a.H;
                if (lVar == null) {
                    lVar = null;
                }
                lVar.e(kg.e3.I, null);
                break;
            case 1:
                ((th.c) this.f32867b).h((ng.i) this.f32868c);
                break;
            default:
                ((uh.b) this.f32867b).f34797g.invoke((ng.h) this.f32868c);
                break;
        }
    }
}
