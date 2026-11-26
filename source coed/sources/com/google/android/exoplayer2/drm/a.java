package com.google.android.exoplayer2.drm;

import android.media.NotProvisionedException;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.util.Pair;
import c5.c1;
import c7.s;
import c7.u;
import c7.w;
import c7.x;
import com.applovin.impl.a9;
import com.unity3d.services.core.device.reader.JsonStorageKeyNames;
import d7.j0;
import d7.p;
import h5.m;
import h5.n;
import j$.util.DesugarCollections;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class a implements com.google.android.exoplayer2.drm.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<DrmInitData.SchemeData> f9472a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f9473b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final InterfaceC0082a f9474c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f9475d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f9476e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f9477f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap<String, String> f9478g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d7.f<com.google.android.exoplayer2.drm.d.a> f9479h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w f9480i;
    public final l j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final UUID f9481k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e f9482l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f9483m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f9484n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public HandlerThread f9485o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public c f9486p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public h5.i f9487q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public com.google.android.exoplayer2.drm.c.a f9488r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public byte[] f9489s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public byte[] f9490t;
    public h.a u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public h.b f9491v;

    /* JADX INFO: renamed from: com.google.android.exoplayer2.drm.a$a, reason: collision with other inner class name */
    public interface InterfaceC0082a {
    }

    public interface b {
    }

    public class c extends Handler {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f9492a;

        public c(Looper looper) {
            super(looper);
        }

        public final boolean a(Message message, m mVar) {
            d dVar = (d) message.obj;
            if (dVar.f9495b) {
                int i10 = dVar.f9497d + 1;
                dVar.f9497d = i10;
                ((s) a.this.f9480i).getClass();
                if (i10 <= 3) {
                    SystemClock.elapsedRealtime();
                    SystemClock.elapsedRealtime();
                    IOException fVar = mVar.getCause() instanceof IOException ? (IOException) mVar.getCause() : new f(mVar.getCause());
                    w wVar = a.this.f9480i;
                    int i11 = dVar.f9497d;
                    ((s) wVar).getClass();
                    long jMin = ((fVar instanceof c1) || (fVar instanceof FileNotFoundException) || (fVar instanceof u.a) || (fVar instanceof x.g)) ? -9223372036854775807L : Math.min((i11 - 1) * 1000, 5000);
                    if (jMin != -9223372036854775807L) {
                        synchronized (this) {
                            try {
                                if (this.f9492a) {
                                    return false;
                                }
                                sendMessageDelayed(Message.obtain(message), jMin);
                                return true;
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                }
            }
            return false;
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Object objA;
            d dVar = (d) message.obj;
            try {
                int i10 = message.what;
                if (i10 == 0) {
                    a aVar = a.this;
                    objA = aVar.j.a(aVar.f9481k, (h.b) dVar.f9496c);
                } else {
                    if (i10 != 1) {
                        throw new RuntimeException();
                    }
                    a aVar2 = a.this;
                    objA = aVar2.j.b(aVar2.f9481k, (h.a) dVar.f9496c);
                }
            } catch (m e10) {
                boolean zA = a(message, e10);
                objA = e10;
                if (zA) {
                    return;
                }
            } catch (Exception e11) {
                p.e(e11, "DefaultDrmSession", "Key/provisioning request produced an unexpected exception. Not retrying.");
                objA = e11;
            }
            w wVar = a.this.f9480i;
            long j = dVar.f9494a;
            wVar.getClass();
            synchronized (this) {
                try {
                    if (!this.f9492a) {
                        a.this.f9482l.obtainMessage(message.what, Pair.create(dVar.f9496c, objA)).sendToTarget();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f9494a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f9495b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object f9496c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f9497d;

        public d(long j, long j10, Object obj, boolean z10) {
            this.f9494a = j;
            this.f9495b = z10;
            this.f9496c = obj;
        }
    }

    public class e extends Handler {
        public e(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            Set<E> set;
            Pair pair = (Pair) message.obj;
            Object obj = pair.first;
            Object obj2 = pair.second;
            int i10 = message.what;
            if (i10 == 0) {
                a aVar = a.this;
                InterfaceC0082a interfaceC0082a = aVar.f9474c;
                if (obj == aVar.f9491v) {
                    if (aVar.f9483m == 2 || aVar.g()) {
                        aVar.f9491v = null;
                        if (obj2 instanceof Exception) {
                            ((com.google.android.exoplayer2.drm.b.e) interfaceC0082a).a((Exception) obj2, false);
                            return;
                        }
                        try {
                            aVar.f9473b.g((byte[]) obj2);
                            com.google.android.exoplayer2.drm.b.e eVar = (com.google.android.exoplayer2.drm.b.e) interfaceC0082a;
                            eVar.f9525b = null;
                            HashSet hashSet = eVar.f9524a;
                            r rVarH = r.H(hashSet);
                            hashSet.clear();
                            r.b bVarListIterator = rVarH.listIterator(0);
                            while (bVarListIterator.hasNext()) {
                                a aVar2 = (a) bVarListIterator.next();
                                if (aVar2.j()) {
                                    aVar2.f(true);
                                }
                            }
                            return;
                        } catch (Exception e10) {
                            ((com.google.android.exoplayer2.drm.b.e) interfaceC0082a).a(e10, true);
                            return;
                        }
                    }
                    return;
                }
                return;
            }
            if (i10 != 1) {
                return;
            }
            a aVar3 = a.this;
            if (obj == aVar3.u && aVar3.g()) {
                aVar3.u = null;
                if (obj2 instanceof Exception) {
                    aVar3.i((Exception) obj2, false);
                    return;
                }
                try {
                    byte[] bArrJ = aVar3.f9473b.j(aVar3.f9489s, (byte[]) obj2);
                    if (aVar3.f9490t != null && bArrJ != null && bArrJ.length != 0) {
                        aVar3.f9490t = bArrJ;
                    }
                    aVar3.f9483m = 4;
                    new a0.a(6);
                    d7.f<com.google.android.exoplayer2.drm.d.a> fVar = aVar3.f9479h;
                    synchronized (fVar.f21486a) {
                        set = fVar.f21488c;
                    }
                    Iterator it = set.iterator();
                    while (it.hasNext()) {
                        ((com.google.android.exoplayer2.drm.d.a) it.next()).a();
                    }
                } catch (Exception e11) {
                    aVar3.i(e11, true);
                }
            }
        }
    }

    public static final class f extends IOException {
    }

    public a(UUID uuid, h hVar, InterfaceC0082a interfaceC0082a, b bVar, List list, boolean z10, boolean z11, byte[] bArr, HashMap map, l lVar, Looper looper, s sVar) {
        this.f9481k = uuid;
        this.f9474c = interfaceC0082a;
        this.f9475d = bVar;
        this.f9473b = hVar;
        this.f9476e = z10;
        this.f9477f = z11;
        if (bArr != null) {
            this.f9490t = bArr;
            this.f9472a = null;
        } else {
            list.getClass();
            this.f9472a = DesugarCollections.unmodifiableList(list);
        }
        this.f9478g = map;
        this.j = lVar;
        this.f9479h = new d7.f();
        this.f9480i = sVar;
        this.f9483m = 2;
        this.f9482l = new e(looper);
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final void a(com.google.android.exoplayer2.drm.d.a aVar) {
        if (this.f9484n < 0) {
            p.b("DefaultDrmSession", "Session refcount<0: " + this.f9484n);
            this.f9484n = 0;
        }
        if (aVar != null) {
            d7.f<com.google.android.exoplayer2.drm.d.a> fVar = this.f9479h;
            synchronized (fVar.f21486a) {
                try {
                    ArrayList arrayList = new ArrayList(fVar.f21489d);
                    arrayList.add(aVar);
                    fVar.f21489d = DesugarCollections.unmodifiableList(arrayList);
                    Integer num = (Integer) fVar.f21487b.get(aVar);
                    if (num == null) {
                        HashSet hashSet = new HashSet(fVar.f21488c);
                        hashSet.add(aVar);
                        fVar.f21488c = DesugarCollections.unmodifiableSet(hashSet);
                    }
                    fVar.f21487b.put(aVar, Integer.valueOf(num != null ? num.intValue() + 1 : 1));
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        int i10 = this.f9484n + 1;
        this.f9484n = i10;
        if (i10 == 1) {
            d7.a.d(this.f9483m == 2);
            HandlerThread handlerThread = new HandlerThread("ExoPlayer:DrmRequestHandler");
            this.f9485o = handlerThread;
            handlerThread.start();
            this.f9486p = new c(this.f9485o.getLooper());
            if (j()) {
                f(true);
            }
        } else if (aVar != null && g() && this.f9479h.a(aVar) == 1) {
            aVar.c(this.f9483m);
        }
        com.google.android.exoplayer2.drm.b bVar = com.google.android.exoplayer2.drm.b.this;
        if (bVar.f9508l != -9223372036854775807L) {
            bVar.f9511o.remove(this);
            Handler handler = bVar.u;
            handler.getClass();
            handler.removeCallbacksAndMessages(this);
        }
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final void b(com.google.android.exoplayer2.drm.d.a aVar) {
        int i10 = this.f9484n;
        if (i10 <= 0) {
            p.b("DefaultDrmSession", "release called on fully released session");
            return;
        }
        int i11 = i10 - 1;
        this.f9484n = i11;
        if (i11 == 0) {
            this.f9483m = 0;
            e eVar = this.f9482l;
            int i12 = j0.f21513a;
            eVar.removeCallbacksAndMessages(null);
            c cVar = this.f9486p;
            synchronized (cVar) {
                cVar.removeCallbacksAndMessages(null);
                cVar.f9492a = true;
            }
            this.f9486p = null;
            this.f9485o.quit();
            this.f9485o = null;
            this.f9487q = null;
            this.f9488r = null;
            this.u = null;
            this.f9491v = null;
            byte[] bArr = this.f9489s;
            if (bArr != null) {
                this.f9473b.i(bArr);
                this.f9489s = null;
            }
        }
        if (aVar != null) {
            this.f9479h.b(aVar);
            if (this.f9479h.a(aVar) == 0) {
                aVar.e();
            }
        }
        b bVar = this.f9475d;
        int i13 = this.f9484n;
        com.google.android.exoplayer2.drm.b bVar2 = com.google.android.exoplayer2.drm.b.this;
        if (i13 == 1 && bVar2.f9512p > 0 && bVar2.f9508l != -9223372036854775807L) {
            bVar2.f9511o.add(this);
            Handler handler = bVar2.u;
            handler.getClass();
            handler.postAtTime(new a9(this, 4), this, SystemClock.uptimeMillis() + bVar2.f9508l);
        } else if (i13 == 0) {
            bVar2.f9509m.remove(this);
            if (bVar2.f9514r == this) {
                bVar2.f9514r = null;
            }
            if (bVar2.f9515s == this) {
                bVar2.f9515s = null;
            }
            com.google.android.exoplayer2.drm.b.e eVar2 = bVar2.f9506i;
            HashSet hashSet = eVar2.f9524a;
            hashSet.remove(this);
            if (eVar2.f9525b == this) {
                eVar2.f9525b = null;
                if (!hashSet.isEmpty()) {
                    a aVar2 = (a) hashSet.iterator().next();
                    eVar2.f9525b = aVar2;
                    h.b bVarD = aVar2.f9473b.d();
                    aVar2.f9491v = bVarD;
                    c cVar2 = aVar2.f9486p;
                    int i14 = j0.f21513a;
                    bVarD.getClass();
                    cVar2.getClass();
                    cVar2.obtainMessage(0, new d(g6.k.f23225a.getAndIncrement(), SystemClock.elapsedRealtime(), bVarD, true)).sendToTarget();
                }
            }
            if (bVar2.f9508l != -9223372036854775807L) {
                Handler handler2 = bVar2.u;
                handler2.getClass();
                handler2.removeCallbacksAndMessages(this);
                bVar2.f9511o.remove(this);
            }
        }
        bVar2.k();
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final UUID c() {
        return this.f9481k;
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final boolean d() {
        return this.f9476e;
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final h5.i e() {
        return this.f9487q;
    }

    @RequiresNonNull({JsonStorageKeyNames.SESSION_ID_KEY})
    public final void f(boolean z10) {
        long jMin;
        long j;
        Set<E> set;
        if (this.f9477f) {
            return;
        }
        byte[] bArr = this.f9489s;
        int i10 = j0.f21513a;
        byte[] bArr2 = this.f9490t;
        if (bArr2 == null) {
            k(1, z10, bArr);
            return;
        }
        if (this.f9483m != 4) {
            try {
                this.f9473b.f(bArr, bArr2);
            } catch (Exception e10) {
                h(e10, 1);
                return;
            }
        }
        if (c5.f.f4988d.equals(this.f9481k)) {
            byte[] bArr3 = this.f9489s;
            Pair pair = null;
            Map<String, String> mapB = bArr3 == null ? null : this.f9473b.b(bArr3);
            if (mapB != null) {
                long j10 = -9223372036854775807L;
                try {
                    String str = mapB.get("LicenseDurationRemaining");
                    j = str != null ? Long.parseLong(str) : -9223372036854775807L;
                } catch (NumberFormatException unused) {
                }
                Long lValueOf = Long.valueOf(j);
                try {
                    String str2 = mapB.get("PlaybackDurationRemaining");
                    if (str2 != null) {
                        j10 = Long.parseLong(str2);
                    }
                } catch (NumberFormatException unused2) {
                }
                pair = new Pair(lValueOf, Long.valueOf(j10));
            }
            pair.getClass();
            jMin = Math.min(((Long) pair.first).longValue(), ((Long) pair.second).longValue());
        } else {
            jMin = Long.MAX_VALUE;
        }
        if (jMin <= 60) {
            k(2, z10, bArr);
            return;
        }
        if (jMin <= 0) {
            h(new h5.l(), 2);
            return;
        }
        this.f9483m = 4;
        d7.f<com.google.android.exoplayer2.drm.d.a> fVar = this.f9479h;
        synchronized (fVar.f21486a) {
            set = fVar.f21488c;
        }
        Iterator it = set.iterator();
        while (it.hasNext()) {
            ((com.google.android.exoplayer2.drm.d.a) it.next()).b();
        }
    }

    @EnsuresNonNullIf(expression = {JsonStorageKeyNames.SESSION_ID_KEY}, result = true)
    public final boolean g() {
        int i10 = this.f9483m;
        return i10 == 3 || i10 == 4;
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final com.google.android.exoplayer2.drm.c.a getError() {
        if (this.f9483m == 1) {
            return this.f9488r;
        }
        return null;
    }

    @Override // com.google.android.exoplayer2.drm.c
    public final int getState() {
        return this.f9483m;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0020  */
    public final void h(Exception exc, int i10) {
        int iB;
        Set<E> set;
        int i11 = j0.f21513a;
        if (i11 >= 21 && h5.g.a(exc)) {
            iB = h5.g.b(exc);
        } else if (i11 >= 23 && h5.h.a(exc)) {
            iB = 6006;
        } else if (i11 >= 18 && h5.f.b(exc)) {
            iB = 6002;
        } else if (i11 >= 18 && h5.f.a(exc)) {
            iB = 6007;
        } else if (exc instanceof n) {
            iB = 6001;
        } else if (exc instanceof com.google.android.exoplayer2.drm.b.c) {
            iB = 6003;
        } else if (exc instanceof h5.l) {
            iB = 6008;
        } else if (i10 == 1) {
            iB = 6006;
        } else if (i10 == 2) {
            iB = 6004;
        } else {
            if (i10 != 3) {
                throw new IllegalArgumentException();
            }
            iB = 6002;
        }
        this.f9488r = new com.google.android.exoplayer2.drm.c.a(exc, iB);
        p.c("DefaultDrmSession", "DRM session error", exc);
        d7.f<com.google.android.exoplayer2.drm.d.a> fVar = this.f9479h;
        synchronized (fVar.f21486a) {
            set = fVar.f21488c;
        }
        Iterator it = set.iterator();
        while (it.hasNext()) {
            ((com.google.android.exoplayer2.drm.d.a) it.next()).d(exc);
        }
        if (this.f9483m != 4) {
            this.f9483m = 1;
        }
    }

    public final void i(Exception exc, boolean z10) {
        if (!(exc instanceof NotProvisionedException)) {
            h(exc, z10 ? 1 : 2);
            return;
        }
        com.google.android.exoplayer2.drm.b.e eVar = (com.google.android.exoplayer2.drm.b.e) this.f9474c;
        eVar.f9524a.add(this);
        if (eVar.f9525b != null) {
            return;
        }
        eVar.f9525b = this;
        h.b bVarD = this.f9473b.d();
        this.f9491v = bVarD;
        c cVar = this.f9486p;
        int i10 = j0.f21513a;
        bVarD.getClass();
        cVar.getClass();
        cVar.obtainMessage(0, new d(g6.k.f23225a.getAndIncrement(), SystemClock.elapsedRealtime(), bVarD, true)).sendToTarget();
    }

    @EnsuresNonNullIf(expression = {JsonStorageKeyNames.SESSION_ID_KEY}, result = true)
    public final boolean j() {
        Set<E> set;
        if (g()) {
            return true;
        }
        try {
            byte[] bArrE = this.f9473b.e();
            this.f9489s = bArrE;
            this.f9487q = this.f9473b.c(bArrE);
            this.f9483m = 3;
            d7.f<com.google.android.exoplayer2.drm.d.a> fVar = this.f9479h;
            synchronized (fVar.f21486a) {
                set = fVar.f21488c;
            }
            Iterator it = set.iterator();
            while (it.hasNext()) {
                ((com.google.android.exoplayer2.drm.d.a) it.next()).c(3);
            }
            this.f9489s.getClass();
            return true;
        } catch (NotProvisionedException unused) {
            com.google.android.exoplayer2.drm.b.e eVar = (com.google.android.exoplayer2.drm.b.e) this.f9474c;
            eVar.f9524a.add(this);
            if (eVar.f9525b == null) {
                eVar.f9525b = this;
                h.b bVarD = this.f9473b.d();
                this.f9491v = bVarD;
                c cVar = this.f9486p;
                int i10 = j0.f21513a;
                bVarD.getClass();
                cVar.getClass();
                cVar.obtainMessage(0, new d(g6.k.f23225a.getAndIncrement(), SystemClock.elapsedRealtime(), bVarD, true)).sendToTarget();
            }
            return false;
        } catch (Exception e10) {
            h(e10, 1);
            return false;
        }
    }

    public final void k(int i10, boolean z10, byte[] bArr) {
        try {
            h.a aVarK = this.f9473b.k(bArr, this.f9472a, i10, this.f9478g);
            this.u = aVarK;
            c cVar = this.f9486p;
            int i11 = j0.f21513a;
            aVarK.getClass();
            cVar.getClass();
            cVar.obtainMessage(1, new d(g6.k.f23225a.getAndIncrement(), SystemClock.elapsedRealtime(), aVarK, z10)).sendToTarget();
        } catch (Exception e10) {
            i(e10, true);
        }
    }
}
