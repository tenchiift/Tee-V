package oh;

import android.app.Activity;
import android.view.View;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30436a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30437b;

    public /* synthetic */ m2(Object obj, int i10) {
        this.f30436a = i10;
        this.f30437b = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.f30436a) {
            case 0:
                ((ag.e) this.f30437b).invoke(view);
                break;
            case 1:
                vh.m1.A((Activity) this.f30437b);
                break;
            default:
                ((sh.h) this.f30437b).c();
                break;
        }
    }
}
