package p8;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

/* JADX INFO: loaded from: classes.dex */
public class e extends CoordinatorLayout.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public f f30896a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f30897b;

    public e() {
        this.f30897b = 0;
    }

    public e(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f30897b = 0;
    }

    /* JADX WARN: Incorrect types in method signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TV;I)Z */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean h(CoordinatorLayout coordinatorLayout, View view, int i10) {
        u(coordinatorLayout, view, i10);
        if (this.f30896a == null) {
            this.f30896a = new f(view);
        }
        f fVar = this.f30896a;
        View view2 = fVar.f30898a;
        fVar.f30899b = view2.getTop();
        fVar.f30900c = view2.getLeft();
        this.f30896a.a();
        int i11 = this.f30897b;
        if (i11 == 0) {
            return true;
        }
        this.f30896a.b(i11);
        this.f30897b = 0;
        return true;
    }

    public final int s() {
        f fVar = this.f30896a;
        if (fVar != null) {
            return fVar.f30901d;
        }
        return 0;
    }

    public int t() {
        return s();
    }

    /* JADX WARN: Incorrect types in method signature: (Landroidx/coordinatorlayout/widget/CoordinatorLayout;TV;I)V */
    public void u(CoordinatorLayout coordinatorLayout, View view, int i10) {
        coordinatorLayout.q(i10, view);
    }
}
