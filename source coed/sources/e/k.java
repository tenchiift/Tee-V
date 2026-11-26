package e;

import ah.a5;
import android.app.Dialog;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.window.OnBackInvokedDispatcher;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class k extends Dialog implements androidx.lifecycle.r, x, y1.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public androidx.lifecycle.t f21877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final y1.d f21878b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u f21879c;

    public k(Context context, int i10) {
        super(context, i10);
        this.f21878b = new y1.d(this);
        this.f21879c = new u(new a5(this, 7));
    }

    public static void a(k kVar) {
        super.onBackPressed();
    }

    @Override // android.app.Dialog
    public void addContentView(View view, ViewGroup.LayoutParams layoutParams) {
        b();
        super.addContentView(view, layoutParams);
    }

    public final void b() {
        getWindow().getDecorView().setTag(R.id.view_tree_lifecycle_owner, this);
        getWindow().getDecorView().setTag(R.id.view_tree_on_back_pressed_dispatcher_owner, this);
        getWindow().getDecorView().setTag(R.id.view_tree_saved_state_registry_owner, this);
    }

    @Override // androidx.lifecycle.r
    public final androidx.lifecycle.k getLifecycle() {
        androidx.lifecycle.t tVar = this.f21877a;
        if (tVar != null) {
            return tVar;
        }
        androidx.lifecycle.t tVar2 = new androidx.lifecycle.t(this);
        this.f21877a = tVar2;
        return tVar2;
    }

    @Override // e.x
    public final u getOnBackPressedDispatcher() {
        return this.f21879c;
    }

    @Override // y1.e
    public final y1.c getSavedStateRegistry() {
        return this.f21878b.f36991b;
    }

    @Override // android.app.Dialog
    public final void onBackPressed() {
        this.f21879c.c();
    }

    @Override // android.app.Dialog
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (Build.VERSION.SDK_INT >= 33) {
            OnBackInvokedDispatcher onBackInvokedDispatcher = getOnBackInvokedDispatcher();
            u uVar = this.f21879c;
            uVar.f21907e = onBackInvokedDispatcher;
            uVar.d(uVar.f21909g);
        }
        this.f21878b.b(bundle);
        androidx.lifecycle.t tVar = this.f21877a;
        if (tVar == null) {
            tVar = new androidx.lifecycle.t(this);
            this.f21877a = tVar;
        }
        tVar.f(androidx.lifecycle.k.a.ON_CREATE);
    }

    @Override // android.app.Dialog
    public final Bundle onSaveInstanceState() {
        Bundle bundleOnSaveInstanceState = super.onSaveInstanceState();
        this.f21878b.c(bundleOnSaveInstanceState);
        return bundleOnSaveInstanceState;
    }

    @Override // android.app.Dialog
    public final void onStart() {
        super.onStart();
        androidx.lifecycle.t tVar = this.f21877a;
        if (tVar == null) {
            tVar = new androidx.lifecycle.t(this);
            this.f21877a = tVar;
        }
        tVar.f(androidx.lifecycle.k.a.ON_RESUME);
    }

    @Override // android.app.Dialog
    public void onStop() {
        androidx.lifecycle.t tVar = this.f21877a;
        if (tVar == null) {
            tVar = new androidx.lifecycle.t(this);
            this.f21877a = tVar;
        }
        tVar.f(androidx.lifecycle.k.a.ON_DESTROY);
        this.f21877a = null;
        super.onStop();
    }

    @Override // android.app.Dialog
    public void setContentView(int i10) {
        b();
        super.setContentView(i10);
    }

    @Override // android.app.Dialog
    public void setContentView(View view) {
        b();
        super.setContentView(view);
    }

    @Override // android.app.Dialog
    public void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        b();
        super.setContentView(view, layoutParams);
    }
}
