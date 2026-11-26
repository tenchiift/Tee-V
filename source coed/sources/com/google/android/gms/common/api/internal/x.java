package com.google.android.gms.common.api.internal;

/* JADX INFO: loaded from: classes.dex */
public final class x implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f10796a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f10797b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f10798c;

    public /* synthetic */ x(int i10, int i11, Object obj) {
        this.f10796a = i11;
        this.f10798c = obj;
        this.f10797b = i10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f10796a) {
            case 0:
                ((a0) this.f10798c).g(this.f10797b);
                break;
            default:
                k0.h.d dVar = ((l0.f.a) this.f10798c).f27046a;
                if (dVar != null) {
                    dVar.b(this.f10797b);
                }
                break;
        }
    }
}
