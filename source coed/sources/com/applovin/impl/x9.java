package com.applovin.impl;

import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x9 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8888a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f8889b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f8890c;

    public /* synthetic */ x9(int i10, Object obj, Object obj2) {
        this.f8888a = i10;
        this.f8889b = obj;
        this.f8890c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f8888a;
        Object obj = this.f8890c;
        Object obj2 = this.f8889b;
        switch (i10) {
            case 0:
                ((i8) obj2).a((WeakReference) obj);
                break;
            case 1:
                ((MaxFullscreenAdImpl) obj2).b((String) obj);
                break;
            default:
                e5.l lVar = ((e5.l.a) obj2).f22215b;
                int i11 = d7.j0.f21513a;
                lVar.U((Exception) obj);
                break;
        }
    }
}
