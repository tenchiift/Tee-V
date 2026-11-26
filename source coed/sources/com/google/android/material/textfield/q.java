package com.google.android.material.textfield;

import android.content.Context;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import com.google.android.material.internal.CheckableImageButton;

/* JADX INFO: loaded from: classes.dex */
public abstract class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextInputLayout f12232a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final EndCompoundLayout f12233b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f12234c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CheckableImageButton f12235d;

    public q(EndCompoundLayout endCompoundLayout) {
        this.f12232a = endCompoundLayout.f12091a;
        this.f12233b = endCompoundLayout;
        this.f12234c = endCompoundLayout.getContext();
        this.f12235d = endCompoundLayout.f12097g;
    }

    public void a() {
    }

    public void b() {
    }

    public int c() {
        return 0;
    }

    public int d() {
        return 0;
    }

    public View.OnFocusChangeListener e() {
        return null;
    }

    public View.OnClickListener f() {
        return null;
    }

    public View.OnFocusChangeListener g() {
        return null;
    }

    public AccessibilityManager.TouchExplorationStateChangeListener h() {
        return null;
    }

    public boolean i(int i10) {
        return true;
    }

    public boolean j() {
        return this instanceof p;
    }

    public boolean k() {
        return false;
    }

    public void l(EditText editText) {
    }

    public void m(u0.b bVar) {
    }

    public void n(AccessibilityEvent accessibilityEvent) {
    }

    public void o(boolean z10) {
    }

    public final void p() {
        this.f12233b.f(false);
    }

    public void q() {
    }

    public void r() {
    }
}
