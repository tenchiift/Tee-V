package com.google.android.material.datepicker;

import android.view.View;
import t0.x0;

/* JADX INFO: loaded from: classes.dex */
public final class r implements t0.t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11718a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View f11719b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f11720c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f11721d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f11722e;

    public r(View view, int i10, int i11, int i12, int i13) {
        this.f11718a = i10;
        this.f11719b = view;
        this.f11720c = i11;
        this.f11721d = i12;
        this.f11722e = i13;
    }

    @Override // t0.t
    public final x0 a(View view, x0 x0Var) {
        l0.b bVarF = x0Var.f33986a.f(519);
        View view2 = this.f11719b;
        int i10 = this.f11718a;
        if (i10 >= 0) {
            view2.getLayoutParams().height = i10 + bVarF.f27037b;
            view2.setLayoutParams(view2.getLayoutParams());
        }
        view2.setPadding(this.f11720c + bVarF.f27036a, this.f11721d + bVarF.f27037b, this.f11722e + bVarF.f27038c, view2.getPaddingBottom());
        return x0Var;
    }
}
