package androidx.appcompat.app;

import android.content.Context;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class w extends e.k implements j {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public AppCompatDelegateImpl f1450d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final v f1451e;

    /* JADX WARN: Type inference failed for: r2v2, types: [androidx.appcompat.app.v] */
    public w(Context context, int i10) {
        int i11;
        if (i10 == 0) {
            TypedValue typedValue = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.dialogTheme, typedValue, true);
            i11 = typedValue.resourceId;
        } else {
            i11 = i10;
        }
        super(context, i11);
        this.f1451e = new t0.h.a() { // from class: androidx.appcompat.app.v
            @Override // t0.h.a
            public final boolean superDispatchKeyEvent(KeyEvent keyEvent) {
                return this.f1449a.d(keyEvent);
            }
        };
        k kVarC = c();
        if (i10 == 0) {
            TypedValue typedValue2 = new TypedValue();
            context.getTheme().resolveAttribute(R.attr.dialogTheme, typedValue2, true);
            i10 = typedValue2.resourceId;
        }
        ((AppCompatDelegateImpl) kVarC).U = i10;
        kVarC.i();
    }

    @Override // e.k, android.app.Dialog
    public final void addContentView(View view, ViewGroup.LayoutParams layoutParams) {
        b();
        c().c(view, layoutParams);
    }

    public final k c() {
        if (this.f1450d == null) {
            k.c cVar = k.f1423a;
            this.f1450d = new AppCompatDelegateImpl(getContext(), getWindow(), this, this);
        }
        return this.f1450d;
    }

    public final boolean d(KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public final void dismiss() {
        super.dismiss();
        c().j();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return t0.h.b(this.f1451e, getWindow().getDecorView(), this, keyEvent);
    }

    @Override // android.app.Dialog
    public final <T extends View> T findViewById(int i10) {
        return (T) c().d(i10);
    }

    @Override // android.app.Dialog
    public final void invalidateOptionsMenu() {
        c().g();
    }

    @Override // e.k, android.app.Dialog
    public void onCreate(Bundle bundle) {
        c().f();
        super.onCreate(bundle);
        c().i();
    }

    @Override // e.k, android.app.Dialog
    public final void onStop() {
        super.onStop();
        c().k();
    }

    @Override // e.k, android.app.Dialog
    public final void setContentView(int i10) {
        b();
        c().n(i10);
    }

    @Override // e.k, android.app.Dialog
    public final void setContentView(View view) {
        b();
        c().o(view);
    }

    @Override // e.k, android.app.Dialog
    public final void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        b();
        c().p(view, layoutParams);
    }

    @Override // android.app.Dialog
    public void setTitle(int i10) {
        super.setTitle(i10);
        c().q(getContext().getString(i10));
    }

    @Override // android.app.Dialog
    public void setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        c().q(charSequence);
    }
}
