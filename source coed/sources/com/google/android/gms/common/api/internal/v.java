package com.google.android.gms.common.api.internal;

/* JADX INFO: loaded from: classes.dex */
public final class v implements b.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f10789a;

    public v(e eVar) {
        this.f10789a = eVar;
    }

    @Override // com.google.android.gms.common.api.internal.b.a
    public final void a(boolean z10) {
        f8.f fVar = this.f10789a.f10724m;
        fVar.sendMessage(fVar.obtainMessage(1, Boolean.valueOf(z10)));
    }
}
