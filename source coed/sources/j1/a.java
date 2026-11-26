package j1;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentManager.m;
import androidx.lifecycle.y;
import androidx.mediarouter.media.x;
import j$.util.Objects;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class a extends androidx.fragment.app.c implements DialogInterface.OnCancelListener, DialogInterface.OnDismissListener {
    public Handler V;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f25441e0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public Dialog f25443g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f25444h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f25445i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public boolean f25446j0;
    public final RunnableC0253a W = new RunnableC0253a();
    public final b X = new b();
    public final c Y = new c();
    public int Z = 0;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f25437a0 = 0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f25438b0 = true;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public boolean f25439c0 = true;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f25440d0 = -1;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public final d f25442f0 = new d();

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public boolean f25447k0 = false;

    /* JADX INFO: renamed from: j1.a$a, reason: collision with other inner class name */
    public class RunnableC0253a implements Runnable {
        public RunnableC0253a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            a aVar = a.this;
            aVar.Y.onDismiss(aVar.f25443g0);
        }
    }

    public class b implements DialogInterface.OnCancelListener {
        public b() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public final void onCancel(DialogInterface dialogInterface) {
            a aVar = a.this;
            Dialog dialog = aVar.f25443g0;
            if (dialog != null) {
                aVar.onCancel(dialog);
            }
        }
    }

    public class c implements DialogInterface.OnDismissListener {
        public c() {
        }

        @Override // android.content.DialogInterface.OnDismissListener
        public final void onDismiss(DialogInterface dialogInterface) {
            a aVar = a.this;
            Dialog dialog = aVar.f25443g0;
            if (dialog != null) {
                aVar.onDismiss(dialog);
            }
        }
    }

    public class d implements y<androidx.lifecycle.r> {
        public d() {
        }

        @Override // androidx.lifecycle.y
        public final void a(Object obj) {
            if (((androidx.lifecycle.r) obj) != null) {
                a aVar = a.this;
                if (aVar.f25439c0) {
                    View viewM = aVar.M();
                    if (viewM.getParent() != null) {
                        throw new IllegalStateException("DialogFragment can not be attached to a container view");
                    }
                    if (aVar.f25443g0 != null) {
                        if (FragmentManager.L(3)) {
                            Objects.toString(aVar.f25443g0);
                        }
                        aVar.f25443g0.setContentView(viewM);
                    }
                }
            }
        }
    }

    public class e extends k7.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ androidx.fragment.app.c.C0024c f25452a;

        public e(androidx.fragment.app.c.C0024c c0024c) {
            this.f25452a = c0024c;
        }

        @Override // k7.c
        public final View n(int i10) {
            androidx.fragment.app.c.C0024c c0024c = this.f25452a;
            if (c0024c.q()) {
                return c0024c.n(i10);
            }
            Dialog dialog = a.this.f25443g0;
            if (dialog != null) {
                return dialog.findViewById(i10);
            }
            return null;
        }

        @Override // k7.c
        public final boolean q() {
            return this.f25452a.q() || a.this.f25447k0;
        }
    }

    @Override // androidx.fragment.app.c
    public final void A() {
        this.E = true;
        if (!this.f25446j0 && !this.f25445i0) {
            this.f25445i0 = true;
        }
        this.Q.h(this.f25442f0);
    }

    @Override // androidx.fragment.app.c
    public final LayoutInflater B(Bundle bundle) {
        LayoutInflater layoutInflaterB = super.B(bundle);
        boolean z10 = this.f25439c0;
        if (z10 && !this.f25441e0) {
            if (z10 && !this.f25447k0) {
                try {
                    this.f25441e0 = true;
                    Dialog dialogQ = Q();
                    this.f25443g0 = dialogQ;
                    if (this.f25439c0) {
                        int i10 = this.Z;
                        if (i10 == 1 || i10 == 2) {
                            dialogQ.requestWindowFeature(1);
                        } else if (i10 == 3) {
                            Window window = dialogQ.getWindow();
                            if (window != null) {
                                window.addFlags(24);
                            }
                            dialogQ.requestWindowFeature(1);
                        }
                        Context contextJ = j();
                        if (x.e(contextJ)) {
                            this.f25443g0.setOwnerActivity((Activity) contextJ);
                        }
                        this.f25443g0.setCancelable(this.f25438b0);
                        this.f25443g0.setOnCancelListener(this.X);
                        this.f25443g0.setOnDismissListener(this.Y);
                        this.f25447k0 = true;
                    } else {
                        this.f25443g0 = null;
                    }
                    this.f25441e0 = false;
                } catch (Throwable th2) {
                    this.f25441e0 = false;
                    throw th2;
                }
            }
            if (FragmentManager.L(2)) {
                toString();
            }
            Dialog dialog = this.f25443g0;
            if (dialog != null) {
                return layoutInflaterB.cloneInContext(dialog.getContext());
            }
        } else if (FragmentManager.L(2)) {
            toString();
        }
        return layoutInflaterB;
    }

    @Override // androidx.fragment.app.c
    public void E(Bundle bundle) {
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            Bundle bundleOnSaveInstanceState = dialog.onSaveInstanceState();
            bundleOnSaveInstanceState.putBoolean("android:dialogShowing", false);
            bundle.putBundle("android:savedDialogState", bundleOnSaveInstanceState);
        }
        int i10 = this.Z;
        if (i10 != 0) {
            bundle.putInt("android:style", i10);
        }
        int i11 = this.f25437a0;
        if (i11 != 0) {
            bundle.putInt("android:theme", i11);
        }
        boolean z10 = this.f25438b0;
        if (!z10) {
            bundle.putBoolean("android:cancelable", z10);
        }
        boolean z11 = this.f25439c0;
        if (!z11) {
            bundle.putBoolean("android:showsDialog", z11);
        }
        int i12 = this.f25440d0;
        if (i12 != -1) {
            bundle.putInt("android:backStackId", i12);
        }
    }

    @Override // androidx.fragment.app.c
    public void F() {
        this.E = true;
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            this.f25444h0 = false;
            dialog.show();
            View decorView = this.f25443g0.getWindow().getDecorView();
            decorView.setTag(R.id.view_tree_lifecycle_owner, this);
            decorView.setTag(R.id.view_tree_view_model_store_owner, this);
            decorView.setTag(R.id.view_tree_saved_state_registry_owner, this);
        }
    }

    @Override // androidx.fragment.app.c
    public void G() {
        this.E = true;
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            dialog.hide();
        }
    }

    @Override // androidx.fragment.app.c
    public final void I(Bundle bundle) {
        Bundle bundle2;
        this.E = true;
        if (this.f25443g0 == null || bundle == null || (bundle2 = bundle.getBundle("android:savedDialogState")) == null) {
            return;
        }
        this.f25443g0.onRestoreInstanceState(bundle2);
    }

    @Override // androidx.fragment.app.c
    public final void J(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        Bundle bundle2;
        super.J(layoutInflater, viewGroup, bundle);
        if (this.G != null || this.f25443g0 == null || bundle == null || (bundle2 = bundle.getBundle("android:savedDialogState")) == null) {
            return;
        }
        this.f25443g0.onRestoreInstanceState(bundle2);
    }

    public final void P(boolean z10, boolean z11) {
        if (this.f25445i0) {
            return;
        }
        this.f25445i0 = true;
        this.f25446j0 = false;
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            dialog.setOnDismissListener(null);
            this.f25443g0.dismiss();
            if (!z11) {
                if (Looper.myLooper() == this.V.getLooper()) {
                    onDismiss(this.f25443g0);
                } else {
                    this.V.post(this.W);
                }
            }
        }
        this.f25444h0 = true;
        if (this.f25440d0 >= 0) {
            FragmentManager fragmentManagerL = l();
            int i10 = this.f25440d0;
            if (i10 < 0) {
                throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Bad id: "));
            }
            fragmentManagerL.y(fragmentManagerL.new m(i10), z10);
            this.f25440d0 = -1;
            return;
        }
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(l());
        aVar.f2868o = true;
        aVar.h(this);
        if (z10) {
            aVar.f(true);
        } else {
            aVar.f(false);
        }
    }

    public Dialog Q() {
        if (FragmentManager.L(3)) {
            toString();
        }
        return new e.k(L(), this.f25437a0);
    }

    @Override // androidx.fragment.app.c
    public final k7.c e() {
        return new e(new androidx.fragment.app.c.C0024c());
    }

    public void onCancel(DialogInterface dialogInterface) {
    }

    public void onDismiss(DialogInterface dialogInterface) {
        if (this.f25444h0) {
            return;
        }
        if (FragmentManager.L(3)) {
            toString();
        }
        P(true, true);
    }

    @Override // androidx.fragment.app.c
    @Deprecated
    public final void t() {
        this.E = true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    @Override // androidx.fragment.app.c
    public final void v(Context context) {
        Object obj;
        super.v(context);
        androidx.lifecycle.x<androidx.lifecycle.r> xVar = this.Q;
        xVar.getClass();
        androidx.lifecycle.w.a("observeForever");
        d dVar = this.f25442f0;
        androidx.lifecycle.w.b bVar = new androidx.lifecycle.w.b(dVar);
        p.b<y<? super T>, androidx.lifecycle.w<T>.d> bVar2 = xVar.f3004b;
        p.b.c cVarA = bVar2.a(dVar);
        if (cVarA != null) {
            obj = cVarA.f30748b;
        } else {
            p.b.c<K, V> cVar = new p.b.c<>(dVar, bVar);
            bVar2.f30746d++;
            p.b.c<K, V> cVar2 = bVar2.f30744b;
            if (cVar2 == 0) {
                bVar2.f30743a = cVar;
                bVar2.f30744b = cVar;
            } else {
                cVar2.f30749c = cVar;
                cVar.f30750d = cVar2;
                bVar2.f30744b = cVar;
            }
            obj = null;
        }
        androidx.lifecycle.w.d dVar2 = (androidx.lifecycle.w.d) obj;
        if (dVar2 instanceof androidx.lifecycle.w.c) {
            throw new IllegalArgumentException("Cannot add the same observer with different lifecycles");
        }
        if (dVar2 == null) {
            bVar.d(true);
        }
        if (this.f25446j0) {
            return;
        }
        this.f25445i0 = false;
    }

    @Override // androidx.fragment.app.c
    public void w(Bundle bundle) {
        super.w(bundle);
        this.V = new Handler();
        this.f25439c0 = this.f2826y == 0;
        if (bundle != null) {
            this.Z = bundle.getInt("android:style", 0);
            this.f25437a0 = bundle.getInt("android:theme", 0);
            this.f25438b0 = bundle.getBoolean("android:cancelable", true);
            this.f25439c0 = bundle.getBoolean("android:showsDialog", this.f25439c0);
            this.f25440d0 = bundle.getInt("android:backStackId", -1);
        }
    }

    @Override // androidx.fragment.app.c
    public void z() {
        this.E = true;
        Dialog dialog = this.f25443g0;
        if (dialog != null) {
            this.f25444h0 = true;
            dialog.setOnDismissListener(null);
            this.f25443g0.dismiss();
            if (!this.f25445i0) {
                onDismiss(this.f25443g0);
            }
            this.f25443g0 = null;
            this.f25447k0 = false;
        }
    }
}
