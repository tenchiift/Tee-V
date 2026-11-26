package com.google.android.gms.common.api.internal;

/* JADX INFO: loaded from: classes.dex */
public final class y implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ z f10800a;

    public y(z zVar) {
        this.f10800a = zVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        r7.a.e eVar = ((a0) this.f10800a.f10801a).f10681b;
        eVar.a(eVar.getClass().getName().concat(" disconnecting because it was signed out."));
    }
}
