package nh;

import ag.g0;
import java.util.LinkedList;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PlayerActivity f29145a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedList<a> f29146b = new LinkedList<>();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f29147a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.a<cc.r> f29148b;

        public a(long j, pc.a aVar) {
            this.f29147a = j;
            this.f29148b = aVar;
        }
    }

    public m(PlayerActivity playerActivity) {
        this.f29145a = playerActivity;
    }

    public static void a(m mVar, pc.a aVar) {
        mVar.getClass();
        cc.n nVar = g0.f588c;
        if (mVar.f29145a.isFinishing()) {
            return;
        }
        mVar.b(new com.applovin.impl.mediation.ads.h(8, mVar, aVar), null);
    }

    public final void b(Runnable runnable, Long l10) {
        PlayerActivity playerActivity = this.f29145a;
        cc.n nVar = playerActivity.f33403q;
        if (playerActivity.isFinishing()) {
            return;
        }
        if (l10 != null) {
            cc.n nVar2 = g0.f588c;
            if (System.currentTimeMillis() + g0.f586a >= l10.longValue()) {
                ((lh.e) nVar.getValue()).postDelayed(runnable, (System.currentTimeMillis() + g0.f586a) - l10.longValue());
                return;
            }
        }
        ((lh.e) nVar.getValue()).post(runnable);
    }

    @Override // java.lang.Runnable
    public final void run() {
        LinkedList<a> linkedList = this.f29146b;
        a aVarPeek = linkedList.peek();
        if (aVarPeek == null) {
            return;
        }
        long j = aVarPeek.f29147a;
        cc.n nVar = g0.f588c;
        if (j > System.currentTimeMillis() + g0.f586a) {
            b(this, Long.valueOf(System.currentTimeMillis() + g0.f586a + ((long) 20)));
        } else {
            linkedList.remove();
            aVarPeek.f29148b.invoke();
        }
    }
}
