package com.applovin.impl.mediation.ads;

import android.graphics.Typeface;
import androidx.appcompat.widget.x;
import c5.n1;
import com.applovin.impl.e3;
import d7.j0;
import e7.p;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f7309a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f7310b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f7311c;

    public /* synthetic */ f(int i10, Object obj, Object obj2) {
        this.f7309a = i10;
        this.f7310b = obj;
        this.f7311c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f7309a;
        Object obj = this.f7311c;
        Object obj2 = this.f7310b;
        switch (i10) {
            case 0:
                ((MaxFullscreenAdImpl) obj2).b((e3) obj);
                break;
            case 1:
                n1.b bVar = ((p) obj2).f22431b;
                int i11 = j0.f21513a;
                d5.a aVar = n1.this.f5157l;
                d5.b.a aVarE0 = aVar.e0();
                aVar.f0(aVarE0, 1020, new x(aVarE0, (f5.e) obj));
                break;
            default:
                ((k0.h.d) obj2).c((Typeface) obj);
                break;
        }
    }
}
