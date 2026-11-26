package com.google.android.material.datepicker;

import i7.w0;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11683a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f11684b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f11685c;

    public /* synthetic */ f(int i10, int i11, Object obj) {
        this.f11683a = i11;
        this.f11685c = obj;
        this.f11684b = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f11683a) {
            case 0:
                ((g) this.f11685c).f11692e0.p0(this.f11684b);
                return;
            default:
                i7.b0 b0Var = (i7.b0) this.f11685c;
                int i10 = this.f11684b;
                i7.c0 c0Var = b0Var.f24427a;
                c0Var.E = 3;
                synchronized (c0Var.D) {
                    try {
                        Iterator<w0> it = b0Var.f24427a.D.iterator();
                        while (it.hasNext()) {
                            it.next().c(i10);
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                    break;
                }
                return;
        }
    }
}
