package sh;

import android.view.View;
import androidx.fragment.app.FragmentActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k4 implements View.OnLongClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f32993a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f32994b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Comparable f32995c;

    public /* synthetic */ k4(Object obj, Comparable comparable, int i10) {
        this.f32993a = i10;
        this.f32994b = obj;
        this.f32995c = comparable;
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        switch (this.f32993a) {
            case 0:
                oh.u3.b((FragmentActivity) this.f32994b, (jh.j) this.f32995c, null, true, null, 20);
                break;
            default:
                ((th.c) this.f32994b).e((ng.h) this.f32995c);
                break;
        }
        return true;
    }
}
