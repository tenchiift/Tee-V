package studio.scillarium.ottnavigator;

import ag.g0;
import ag.h0;
import ah.m3;
import cc.n;
import fh.o;
import kg.f3;

/* JADX INFO: loaded from: classes4.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f33534a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f33535b;

    public d(c cVar, String str) {
        this.f33534a = cVar;
        this.f33535b = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if ((jg.a.f25653b & 8) != 8) {
            lh.e eVar = this.f33534a.Z;
            if (eVar == null) {
                eVar = null;
            }
            eVar.postDelayed(this, 500L);
            return;
        }
        n nVar = g0.f588c;
        long jCurrentTimeMillis = ((System.currentTimeMillis() + g0.f586a) - (((long) f3.f26604c.d()) * 1000)) / h0.r(1);
        g0.d(new o(1, h0.r(Long.valueOf(jCurrentTimeMillis / ((long) 7))) + h0.r(90), new m3(2, this.f33534a, this.f33535b)));
    }
}
