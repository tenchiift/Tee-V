package com.google.android.exoplayer2.drm;

import android.media.ResourceBusyException;
import android.media.UnsupportedSchemeException;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import c7.s;
import com.applovin.impl.ia;
import com.applovin.impl.sdk.b0;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.p;
import h5.n;
import h5.o;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Set;
import java.util.SortedSet;
import java.util.UUID;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import q9.l0;
import q9.r;
import q9.v;
import q9.v0;

/* JADX INFO: loaded from: classes.dex */
public final class b implements com.google.android.exoplayer2.drm.e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final UUID f9499b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a0.a f9500c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final l f9501d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap<String, String> f9502e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f9503f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f9504g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f9505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f9506i;
    public final s j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f f9507k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f9508l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f9509m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Set<d> f9510n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Set<com.google.android.exoplayer2.drm.a> f9511o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f9512p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public h f9513q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public com.google.android.exoplayer2.drm.a f9514r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public com.google.android.exoplayer2.drm.a f9515s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Looper f9516t;
    public Handler u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public volatile HandlerC0083b f9517v;

    public class a {
        public a() {
        }
    }

    /* JADX INFO: renamed from: com.google.android.exoplayer2.drm.b$b, reason: collision with other inner class name */
    public class HandlerC0083b extends Handler {
        public HandlerC0083b(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            byte[] bArr = (byte[]) message.obj;
            if (bArr == null) {
                return;
            }
            ArrayList arrayList = b.this.f9509m;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                com.google.android.exoplayer2.drm.a aVar = (com.google.android.exoplayer2.drm.a) obj;
                if (Arrays.equals(aVar.f9489s, bArr)) {
                    if (message.what == 2 && aVar.f9483m == 4) {
                        int i11 = j0.f21513a;
                        aVar.f(false);
                        return;
                    }
                    return;
                }
            }
        }
    }

    public static final class c extends Exception {
    }

    public class d implements com.google.android.exoplayer2.drm.e.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final com.google.android.exoplayer2.drm.d.a f9520a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public com.google.android.exoplayer2.drm.c f9521b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f9522c;

        public d(com.google.android.exoplayer2.drm.d.a aVar) {
            this.f9520a = aVar;
        }

        @Override // com.google.android.exoplayer2.drm.e.b
        public final void release() {
            Handler handler = b.this.u;
            handler.getClass();
            j0.I(handler, new ia(this, 5));
        }
    }

    public class e implements com.google.android.exoplayer2.drm.a.InterfaceC0082a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final HashSet f9524a = new HashSet();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public com.google.android.exoplayer2.drm.a f9525b;

        public final void a(Exception exc, boolean z10) {
            this.f9525b = null;
            HashSet hashSet = this.f9524a;
            r rVarH = r.H(hashSet);
            hashSet.clear();
            r.b bVarListIterator = rVarH.listIterator(0);
            while (bVarListIterator.hasNext()) {
                com.google.android.exoplayer2.drm.a aVar = (com.google.android.exoplayer2.drm.a) bVarListIterator.next();
                aVar.getClass();
                aVar.h(exc, z10 ? 1 : 3);
            }
        }
    }

    public class f implements com.google.android.exoplayer2.drm.a.b {
        public f() {
        }
    }

    public b(UUID uuid, l lVar, HashMap map, boolean z10, int[] iArr, boolean z11, s sVar) {
        uuid.getClass();
        d7.a.a("Use C.CLEARKEY_UUID instead", !c5.f.f4986b.equals(uuid));
        this.f9499b = uuid;
        this.f9500c = i.f9539d;
        this.f9501d = lVar;
        this.f9502e = map;
        this.f9503f = z10;
        this.f9504g = iArr;
        this.f9505h = z11;
        this.j = sVar;
        this.f9506i = new e();
        this.f9507k = new f();
        this.f9509m = new ArrayList();
        this.f9510n = Collections.newSetFromMap(new IdentityHashMap());
        this.f9511o = Collections.newSetFromMap(new IdentityHashMap());
        this.f9508l = 300000L;
    }

    public static boolean e(com.google.android.exoplayer2.drm.a aVar) {
        if (aVar.f9483m != 1) {
            return false;
        }
        if (j0.f21513a >= 19) {
            com.google.android.exoplayer2.drm.c.a error = aVar.getError();
            error.getClass();
            if (!(error.getCause() instanceof ResourceBusyException)) {
                return false;
            }
        }
        return true;
    }

    public static ArrayList h(DrmInitData drmInitData, UUID uuid, boolean z10) {
        ArrayList arrayList = new ArrayList(drmInitData.f9466d);
        for (int i10 = 0; i10 < drmInitData.f9466d; i10++) {
            DrmInitData.SchemeData schemeData = drmInitData.f9463a[i10];
            if ((schemeData.a(uuid) || (c5.f.f4987c.equals(uuid) && schemeData.a(c5.f.f4986b))) && (schemeData.f9471e != null || z10)) {
                arrayList.add(schemeData);
            }
        }
        return arrayList;
    }

    @Override // com.google.android.exoplayer2.drm.e
    public final com.google.android.exoplayer2.drm.c a(Looper looper, com.google.android.exoplayer2.drm.d.a aVar, Format format) {
        d7.a.d(this.f9512p > 0);
        i(looper);
        return d(looper, aVar, format, true);
    }

    @Override // com.google.android.exoplayer2.drm.e
    public final com.google.android.exoplayer2.drm.e.b b(Looper looper, com.google.android.exoplayer2.drm.d.a aVar, Format format) {
        d7.a.d(this.f9512p > 0);
        i(looper);
        d dVar = new d(aVar);
        Handler handler = this.u;
        handler.getClass();
        handler.post(new b0(2, dVar, format));
        return dVar;
    }

    @Override // com.google.android.exoplayer2.drm.e
    public final Class<? extends h5.i> c(Format format) {
        h hVar = this.f9513q;
        hVar.getClass();
        Class<? extends h5.i> clsA = hVar.a();
        DrmInitData drmInitData = format.f9428o;
        int i10 = 0;
        if (drmInitData == null) {
            int iH = d7.s.h(format.f9425l);
            int i11 = j0.f21513a;
            while (true) {
                int[] iArr = this.f9504g;
                if (i10 >= iArr.length) {
                    i10 = -1;
                    break;
                }
                if (iArr[i10] == iH) {
                    break;
                }
                i10++;
            }
            if (i10 == -1) {
                return null;
            }
        } else {
            UUID uuid = this.f9499b;
            if (h(drmInitData, uuid, true).isEmpty()) {
                if (drmInitData.f9466d != 1 || !drmInitData.f9463a[0].a(c5.f.f4986b)) {
                    return o.class;
                }
                p.f("DefaultDrmSessionMgr", "DrmInitData only contains common PSSH SchemeData. Assuming support for: " + uuid);
            }
            String str = drmInitData.f9465c;
            if (str != null && !"cenc".equals(str)) {
                if ("cbcs".equals(str)) {
                    if (j0.f21513a < 25) {
                        return o.class;
                    }
                } else if ("cbc1".equals(str) || "cens".equals(str)) {
                    return o.class;
                }
            }
        }
        return clsA;
    }

    public final com.google.android.exoplayer2.drm.c d(Looper looper, com.google.android.exoplayer2.drm.d.a aVar, Format format, boolean z10) {
        if (this.f9517v == null) {
            this.f9517v = new HandlerC0083b(looper);
        }
        DrmInitData drmInitData = format.f9428o;
        int i10 = 0;
        com.google.android.exoplayer2.drm.a aVar2 = null;
        if (drmInitData == null) {
            int iH = d7.s.h(format.f9425l);
            h hVar = this.f9513q;
            hVar.getClass();
            if (!h5.j.class.equals(hVar.a()) || !h5.j.f23838d) {
                int[] iArr = this.f9504g;
                int i11 = j0.f21513a;
                while (true) {
                    if (i10 >= iArr.length) {
                        i10 = -1;
                        break;
                    }
                    if (iArr[i10] == iH) {
                        break;
                    }
                    i10++;
                }
                if (i10 != -1 && !o.class.equals(hVar.a())) {
                    com.google.android.exoplayer2.drm.a aVar3 = this.f9514r;
                    if (aVar3 == null) {
                        r.b bVar = r.f31581b;
                        com.google.android.exoplayer2.drm.a aVarG = g(l0.f31543e, true, null, z10);
                        this.f9509m.add(aVarG);
                        this.f9514r = aVarG;
                    } else {
                        aVar3.a(null);
                    }
                    return this.f9514r;
                }
            }
            return null;
        }
        ArrayList arrayListH = h(drmInitData, this.f9499b, false);
        if (arrayListH.isEmpty()) {
            c cVar = new c("Media does not support uuid: " + this.f9499b);
            p.c("DefaultDrmSessionMgr", "DRM error", cVar);
            if (aVar != null) {
                aVar.d(cVar);
            }
            return new g(new com.google.android.exoplayer2.drm.c.a(cVar, 6003));
        }
        if (this.f9503f) {
            ArrayList arrayList = this.f9509m;
            int size = arrayList.size();
            int i12 = 0;
            while (i12 < size) {
                Object obj = arrayList.get(i12);
                i12++;
                com.google.android.exoplayer2.drm.a aVar4 = (com.google.android.exoplayer2.drm.a) obj;
                if (j0.a(aVar4.f9472a, arrayListH)) {
                    aVar2 = aVar4;
                    break;
                }
            }
        } else {
            aVar2 = this.f9515s;
        }
        if (aVar2 != null) {
            aVar2.a(aVar);
            return aVar2;
        }
        com.google.android.exoplayer2.drm.a aVarG2 = g(arrayListH, false, aVar, z10);
        if (!this.f9503f) {
            this.f9515s = aVarG2;
        }
        this.f9509m.add(aVarG2);
        return aVarG2;
    }

    public final com.google.android.exoplayer2.drm.a f(List<DrmInitData.SchemeData> list, boolean z10, com.google.android.exoplayer2.drm.d.a aVar) {
        this.f9513q.getClass();
        boolean z11 = this.f9505h | z10;
        h hVar = this.f9513q;
        Looper looper = this.f9516t;
        looper.getClass();
        com.google.android.exoplayer2.drm.a aVar2 = new com.google.android.exoplayer2.drm.a(this.f9499b, hVar, this.f9506i, this.f9507k, list, z11, z10, null, this.f9502e, this.f9501d, looper, this.j);
        aVar2.a(aVar);
        if (this.f9508l != -9223372036854775807L) {
            aVar2.a(null);
        }
        return aVar2;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002e  */
    /* JADX WARN: Code duplicated, block: B:34:0x007d  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b4  */
    public final com.google.android.exoplayer2.drm.a g(List<DrmInitData.SchemeData> list, boolean z10, com.google.android.exoplayer2.drm.d.a aVar, boolean z11) {
        v vVarH;
        v vVarH2;
        v vVarH3;
        com.google.android.exoplayer2.drm.a aVarF = f(list, z10, aVar);
        boolean zE = e(aVarF);
        long j = this.f9508l;
        Set<com.google.android.exoplayer2.drm.a> set = this.f9511o;
        if (zE && !set.isEmpty()) {
            int i10 = v.f31598c;
            if (!(set instanceof v) || (set instanceof SortedSet)) {
                Object[] array = set.toArray();
                vVarH3 = v.H(array.length, array);
            } else {
                vVarH3 = (v) set;
                if (vVarH3.E()) {
                    Object[] array2 = set.toArray();
                    vVarH3 = v.H(array2.length, array2);
                }
            }
            v0 v0VarF = vVarH3.iterator();
            while (v0VarF.hasNext()) {
                ((com.google.android.exoplayer2.drm.c) v0VarF.next()).b(null);
            }
            aVarF.b(aVar);
            if (j != -9223372036854775807L) {
                aVarF.b(null);
            }
            aVarF = f(list, z10, aVar);
        }
        if (e(aVarF) && z11) {
            Set<d> set2 = this.f9510n;
            if (!set2.isEmpty()) {
                int i11 = v.f31598c;
                if (!(set2 instanceof v) || (set2 instanceof SortedSet)) {
                    Object[] array3 = set2.toArray();
                    vVarH = v.H(array3.length, array3);
                } else {
                    vVarH = (v) set2;
                    if (vVarH.E()) {
                        Object[] array4 = set2.toArray();
                        vVarH = v.H(array4.length, array4);
                    }
                }
                v0 v0VarF2 = vVarH.iterator();
                while (v0VarF2.hasNext()) {
                    ((d) v0VarF2.next()).release();
                }
                if (!set.isEmpty()) {
                    int i12 = v.f31598c;
                    if (!(set instanceof v) || (set instanceof SortedSet)) {
                        Object[] array5 = set.toArray();
                        vVarH2 = v.H(array5.length, array5);
                    } else {
                        vVarH2 = (v) set;
                        if (vVarH2.E()) {
                            Object[] array6 = set.toArray();
                            vVarH2 = v.H(array6.length, array6);
                        }
                    }
                    v0 v0VarF3 = vVarH2.iterator();
                    while (v0VarF3.hasNext()) {
                        ((com.google.android.exoplayer2.drm.c) v0VarF3.next()).b(null);
                    }
                }
                aVarF.b(aVar);
                if (j != -9223372036854775807L) {
                    aVarF.b(null);
                }
                return f(list, z10, aVar);
            }
        }
        return aVarF;
    }

    @EnsuresNonNull({"this.playbackLooper", "this.playbackHandler"})
    public final synchronized void i(Looper looper) {
        try {
            Looper looper2 = this.f9516t;
            if (looper2 == null) {
                this.f9516t = looper;
                this.u = new Handler(looper);
            } else {
                d7.a.d(looper2 == looper);
                this.u.getClass();
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    @Override // com.google.android.exoplayer2.drm.e
    public final void j() {
        h fVar;
        int i10 = this.f9512p;
        this.f9512p = i10 + 1;
        if (i10 != 0) {
            return;
        }
        if (this.f9513q == null) {
            UUID uuid = this.f9499b;
            this.f9500c.getClass();
            try {
                try {
                    fVar = new i(uuid);
                } catch (n unused) {
                    p.b("FrameworkMediaDrm", "Failed to instantiate a FrameworkMediaDrm for uuid: " + uuid + ".");
                    fVar = new com.google.android.exoplayer2.drm.f();
                }
                this.f9513q = fVar;
                fVar.h(new a());
                return;
            } catch (UnsupportedSchemeException e10) {
                throw new n(e10);
            } catch (Exception e11) {
                throw new n(e11);
            }
        }
        if (this.f9508l == -9223372036854775807L) {
            return;
        }
        int i11 = 0;
        while (true) {
            ArrayList arrayList = this.f9509m;
            if (i11 >= arrayList.size()) {
                return;
            }
            ((com.google.android.exoplayer2.drm.a) arrayList.get(i11)).a(null);
            i11++;
        }
    }

    public final void k() {
        if (this.f9513q != null && this.f9512p == 0 && this.f9509m.isEmpty() && this.f9510n.isEmpty()) {
            h hVar = this.f9513q;
            hVar.getClass();
            hVar.release();
            this.f9513q = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0045  */
    @Override // com.google.android.exoplayer2.drm.e
    public final void release() {
        v vVarH;
        int i10 = this.f9512p - 1;
        this.f9512p = i10;
        if (i10 != 0) {
            return;
        }
        if (this.f9508l != -9223372036854775807L) {
            ArrayList arrayList = new ArrayList(this.f9509m);
            for (int i11 = 0; i11 < arrayList.size(); i11++) {
                ((com.google.android.exoplayer2.drm.a) arrayList.get(i11)).b(null);
            }
        }
        int i12 = v.f31598c;
        Set<d> set = this.f9510n;
        if (!(set instanceof v) || (set instanceof SortedSet)) {
            Object[] array = set.toArray();
            vVarH = v.H(array.length, array);
        } else {
            vVarH = (v) set;
            if (vVarH.E()) {
                Object[] array2 = set.toArray();
                vVarH = v.H(array2.length, array2);
            }
        }
        v0 v0VarF = vVarH.iterator();
        while (v0VarF.hasNext()) {
            ((d) v0VarF.next()).release();
        }
        k();
    }
}
