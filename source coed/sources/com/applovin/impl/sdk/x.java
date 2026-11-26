package com.applovin.impl.sdk;

import android.view.View;
import com.google.android.material.sidesheet.SideSheetBehavior;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8580a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f8581b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8582c;

    public /* synthetic */ x(int i10, int i11, Object obj) {
        this.f8580a = i11;
        this.f8582c = obj;
        this.f8581b = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f8580a) {
            case 0:
                ((j.a) this.f8582c).a(this.f8581b);
                break;
            default:
                SideSheetBehavior sideSheetBehavior = (SideSheetBehavior) this.f8582c;
                View view = (View) sideSheetBehavior.f11949p.get();
                if (view != null) {
                    sideSheetBehavior.u(view, this.f8581b, false);
                }
                break;
        }
    }
}
