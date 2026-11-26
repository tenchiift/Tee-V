package com.google.android.gms.internal.cast;

import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public final class b extends androidx.mediarouter.media.w.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final o7.b f10905b = new o7.b("MediaRouterCallback");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v8 f10906a;

    public b(v8 v8Var) {
        t7.g.f(v8Var);
        this.f10906a = v8Var;
    }

    @Override // androidx.mediarouter.media.w.a
    public final void d(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
        try {
            this.f10906a.K0(gVar.f3626r, gVar.f3612c);
        } catch (RemoteException unused) {
            f10905b.b("Unable to call %s on %s.", "onRouteAdded", v8.class.getSimpleName());
        }
    }

    @Override // androidx.mediarouter.media.w.a
    public final void e(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
        try {
            this.f10906a.T0(gVar.f3626r, gVar.f3612c);
        } catch (RemoteException unused) {
            f10905b.b("Unable to call %s on %s.", "onRouteChanged", v8.class.getSimpleName());
        }
    }

    @Override // androidx.mediarouter.media.w.a
    public final void f(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
        try {
            this.f10906a.Y0(gVar.f3626r, gVar.f3612c);
        } catch (RemoteException unused) {
            f10905b.b("Unable to call %s on %s.", "onRouteRemoved", v8.class.getSimpleName());
        }
    }

    @Override // androidx.mediarouter.media.w.a
    public final void h(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
        if (gVar.f3619k != 1) {
            return;
        }
        try {
            this.f10906a.h1(gVar.f3626r, gVar.f3612c);
        } catch (RemoteException unused) {
            f10905b.b("Unable to call %s on %s.", "onRouteSelected", v8.class.getSimpleName());
        }
    }

    @Override // androidx.mediarouter.media.w.a
    public final void j(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar, int i10) {
        if (gVar.f3619k != 1) {
            return;
        }
        try {
            this.f10906a.i0(gVar.f3612c, i10, gVar.f3626r);
        } catch (RemoteException unused) {
            f10905b.b("Unable to call %s on %s.", "onRouteUnselected", v8.class.getSimpleName());
        }
    }
}
