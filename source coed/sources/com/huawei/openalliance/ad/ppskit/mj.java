package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import java.util.Iterator;
import java.util.Queue;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes3.dex */
public class mj implements mg {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16925a = "mj";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static mj f16926b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f16927c = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private mh f16929e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Context f16931g;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final byte[] f16928d = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Queue<a> f16930f = new ConcurrentLinkedQueue();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private nk f16932h = new nk() { // from class: com.huawei.openalliance.ad.ppskit.mj.1
        private void a() {
            synchronized (mj.this.f16928d) {
                try {
                    if (lw.a()) {
                        lw.a(mj.f16925a, "checkAndPlayNext current player: %s", mj.this.f16929e);
                    }
                    if (mj.this.f16929e == null) {
                        mj.this.b();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void a(int i10, int i11) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void a(mh mhVar, int i10) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void b(mh mhVar, int i10) {
            if (lw.a()) {
                lw.a(mj.f16925a, "onMediaPause: %s", mhVar);
            }
            a();
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void c(mh mhVar, int i10) {
            if (lw.a()) {
                lw.a(mj.f16925a, "onMediaStop: %s", mhVar);
            }
            a();
        }

        @Override // com.huawei.openalliance.ad.ppskit.nk
        public void d(mh mhVar, int i10) {
            if (lw.a()) {
                lw.a(mj.f16925a, "onMediaCompletion: %s", mhVar);
            }
            mj.this.b();
        }
    };

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ni f16933i = new ni() { // from class: com.huawei.openalliance.ad.ppskit.mj.2
        @Override // com.huawei.openalliance.ad.ppskit.ni
        public void a(mh mhVar, int i10, int i11, int i12) {
            if (lw.a()) {
                lw.a(mj.f16925a, "onError: %s", mhVar);
            }
            synchronized (mj.this.f16928d) {
                mhVar.b(this);
            }
            mj.this.b();
        }
    };

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final String f16936a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final mh f16937b;

        public a(String str, mh mhVar) {
            this.f16936a = str;
            this.f16937b = mhVar;
        }

        public boolean equals(Object obj) {
            if (obj != null && (obj instanceof a)) {
                if (this == obj) {
                    return true;
                }
                a aVar = (a) obj;
                if (TextUtils.equals(this.f16936a, aVar.f16936a) && this.f16937b == aVar.f16937b) {
                    return true;
                }
            }
            return false;
        }

        public int hashCode() {
            String str = this.f16936a;
            int iHashCode = str != null ? str.hashCode() : -1;
            mh mhVar = this.f16937b;
            return iHashCode & super.hashCode() & (mhVar != null ? mhVar.hashCode() : -1);
        }

        public String toString() {
            return "Task [" + com.huawei.openalliance.ad.ppskit.utils.dp.a(this.f16936a) + "]";
        }
    }

    private mj(Context context) {
        this.f16931g = context.getApplicationContext();
    }

    public static mj a(Context context) {
        mj mjVar;
        synchronized (f16927c) {
            try {
                if (f16926b == null) {
                    f16926b = new mj(context);
                }
                mjVar = f16926b;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return mjVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        if (com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f16931g)) {
            synchronized (this.f16928d) {
                try {
                    a aVarPoll = this.f16930f.poll();
                    if (lw.a()) {
                        lw.a(f16925a, "playNextTask - task: %s currentPlayer: %s", aVarPoll, this.f16929e);
                    }
                    if (aVarPoll != null) {
                        if (lw.a()) {
                            lw.a(f16925a, "playNextTask - play: %s", aVarPoll.f16937b);
                        }
                        aVarPoll.f16937b.a(this.f16932h);
                        aVarPoll.f16937b.a(this.f16933i);
                        aVarPoll.f16937b.a(aVarPoll.f16936a);
                        this.f16929e = aVarPoll.f16937b;
                    } else {
                        this.f16929e = null;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mg
    public void a(mh mhVar) {
        if (mhVar == null) {
            return;
        }
        synchronized (this.f16928d) {
            try {
                mh mhVar2 = this.f16929e;
                if (mhVar == mhVar2) {
                    b(mhVar2);
                    this.f16929e = null;
                }
                Iterator<a> it = this.f16930f.iterator();
                while (it.hasNext()) {
                    mh mhVar3 = it.next().f16937b;
                    if (mhVar3 == mhVar) {
                        b(mhVar3);
                        it.remove();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mg
    public void a(String str, mh mhVar) {
        String str2;
        String str3;
        if (TextUtils.isEmpty(str) || mhVar == null) {
            return;
        }
        synchronized (this.f16928d) {
            try {
                if (lw.a()) {
                    lw.a(f16925a, "autoPlay - url: %s player: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str), mhVar);
                }
                mh mhVar2 = this.f16929e;
                if (mhVar == mhVar2 || mhVar2 == null) {
                    mhVar.a(this.f16932h);
                    mhVar.a(this.f16933i);
                    mhVar.a(str);
                    this.f16929e = mhVar;
                    str2 = f16925a;
                    str3 = "autoPlay - play directly";
                } else {
                    a aVar = new a(str, mhVar);
                    this.f16930f.remove(aVar);
                    this.f16930f.add(aVar);
                    str2 = f16925a;
                    str3 = "autoPlay - add to queue";
                }
                lw.b(str2, str3);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mg
    public void b(mh mhVar) {
        synchronized (this.f16928d) {
            if (mhVar != null) {
                try {
                    mhVar.b(this.f16932h);
                    mhVar.b(this.f16933i);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mg
    public void b(String str, mh mhVar) {
        if (TextUtils.isEmpty(str) || mhVar == null) {
            return;
        }
        synchronized (this.f16928d) {
            try {
                if (lw.a()) {
                    lw.a(f16925a, "manualPlay - url: %s player: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str), mhVar);
                }
                mh mhVar2 = this.f16929e;
                if (mhVar2 != null && mhVar != mhVar2) {
                    mhVar2.c();
                    lw.b(f16925a, "manualPlay - stop other");
                }
                lw.b(f16925a, "manualPlay - play new");
                mhVar.a(this.f16932h);
                mhVar.a(this.f16933i);
                mhVar.a(str);
                this.f16929e = mhVar;
                this.f16930f.remove(new a(str, mhVar));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mg
    public void c(String str, mh mhVar) {
        if (TextUtils.isEmpty(str) || mhVar == null) {
            return;
        }
        synchronized (this.f16928d) {
            try {
                if (lw.a()) {
                    lw.a(f16925a, "stop - url: %s player: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str), mhVar);
                }
                if (mhVar == this.f16929e) {
                    lw.b(f16925a, "stop current");
                    this.f16929e = null;
                    mhVar.b(str);
                } else {
                    lw.b(f16925a, "stop - remove from queue");
                    this.f16930f.remove(new a(str, mhVar));
                    b(mhVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.mg
    public void d(String str, mh mhVar) {
        if (TextUtils.isEmpty(str) || mhVar == null) {
            return;
        }
        synchronized (this.f16928d) {
            try {
                if (lw.a()) {
                    lw.a(f16925a, "pause - url: %s player: %s", com.huawei.openalliance.ad.ppskit.utils.dp.a(str), mhVar);
                }
                if (mhVar == this.f16929e) {
                    lw.b(f16925a, "pause current");
                    mhVar.c(str);
                } else {
                    lw.b(f16925a, "pause - remove from queue");
                    this.f16930f.remove(new a(str, mhVar));
                    b(mhVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
