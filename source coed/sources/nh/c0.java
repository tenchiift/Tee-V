package nh;

import ag.g0;
import studio.scillarium.ottnavigator.ui.Bread;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d0 f29101a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ng.e f29102b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.h f29103c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Bread f29104d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ long f29105e;

    public c0(d0 d0Var, ng.e eVar, ng.h hVar, Bread bread, long j) {
        this.f29101a = d0Var;
        this.f29102b = eVar;
        this.f29103c = hVar;
        this.f29104d = bread;
        this.f29105e = j;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            this.f29101a.f29107a.f29189a.C(this.f29102b, this.f29103c, this.f29104d, this.f29105e, true);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
