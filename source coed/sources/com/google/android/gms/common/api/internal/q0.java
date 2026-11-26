package com.google.android.gms.common.api.internal;

import android.content.Context;
import android.os.Handler;
import com.google.android.gms.common.ConnectionResult;
import com.google.android.gms.common.api.Scope;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends m8.c implements r7.d.a, r7.d.b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final l8.b f10777h = l8.e.f27524a;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10778a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f10779b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l8.b f10780c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Set<Scope> f10781d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final t7.b f10782e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public l8.f f10783f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public d0 f10784g;

    public q0(Context context, f8.f fVar, t7.b bVar) {
        attachInterface(this, "com.google.android.gms.signin.internal.ISignInCallbacks");
        this.f10778a = context;
        this.f10779b = fVar;
        this.f10782e = bVar;
        this.f10781d = bVar.f34318b;
        this.f10780c = f10777h;
    }

    @Override // com.google.android.gms.common.api.internal.d
    public final void U0(int i10) {
        this.f10783f.l();
    }

    @Override // com.google.android.gms.common.api.internal.i
    public final void e1(ConnectionResult connectionResult) {
        this.f10784g.b(connectionResult);
    }

    @Override // com.google.android.gms.common.api.internal.d
    public final void onConnected() {
        this.f10783f.h(this);
    }
}
