package com.google.android.exoplayer2.source.dash;

import android.os.Handler;
import android.os.Message;
import c5.c1;
import c5.p0;
import c7.g;
import c7.m;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.emsg.EventMessage;
import d7.j0;
import d7.x;
import g6.y;
import g6.z;
import java.util.TreeMap;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Handler.Callback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f9787a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f9788b;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public k6.c f9792f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f9793g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f9794h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f9795i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TreeMap<Long, Long> f9791e = new TreeMap<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Handler f9790d = j0.n(this);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a6.a f9789c = new a6.a();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f9796a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f9797b;

        public a(long j, long j10) {
            this.f9796a = j;
            this.f9797b = j10;
        }
    }

    public interface b {
    }

    public final class c implements w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final z f9798a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final p0 f9799b = new p0();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final y5.b f9800c = new y5.b();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f9801d = -9223372036854775807L;

        public c(m mVar) {
            this.f9798a = new z(mVar, null, null, null);
        }

        @Override // l5.w
        public final /* synthetic */ void a(int i10, x xVar) {
            androidx.mediarouter.media.x.a(this, xVar, i10);
        }

        @Override // l5.w
        public final void b(Format format) {
            this.f9798a.b(format);
        }

        @Override // l5.w
        public final void c(int i10, x xVar) {
            z zVar = this.f9798a;
            zVar.getClass();
            zVar.c(i10, xVar);
        }

        @Override // l5.w
        public final void d(long j, int i10, int i11, int i12, w.a aVar) {
            long jG;
            long jH;
            this.f9798a.d(j, i10, i11, i12, aVar);
            while (this.f9798a.u(false)) {
                y5.b bVar = this.f9800c;
                bVar.f();
                if (this.f9798a.z(this.f9799b, bVar, 0, false) == -4) {
                    bVar.j();
                } else {
                    bVar = null;
                }
                if (bVar != null) {
                    long j10 = bVar.f22715e;
                    Metadata metadataH = d.this.f9789c.h(bVar);
                    if (metadataH != null) {
                        EventMessage eventMessage = (EventMessage) metadataH.f9548a[0];
                        String str = eventMessage.f9562a;
                        String str2 = eventMessage.f9563b;
                        if ("urn:mpeg:dash:event:2012".equals(str) && ("1".equals(str2) || "2".equals(str2) || "3".equals(str2))) {
                            try {
                                jH = j0.H(j0.o(eventMessage.f9566e));
                            } catch (c1 unused) {
                                jH = -9223372036854775807L;
                            }
                            if (jH != -9223372036854775807L) {
                                a aVar2 = new a(j10, jH);
                                Handler handler = d.this.f9790d;
                                handler.sendMessage(handler.obtainMessage(1, aVar2));
                            }
                        }
                    }
                }
            }
            z zVar = this.f9798a;
            y yVar = zVar.f23346a;
            synchronized (zVar) {
                int i13 = zVar.f23364t;
                jG = i13 == 0 ? -1L : zVar.g(i13);
            }
            yVar.b(jG);
        }

        @Override // l5.w
        public final int e(g gVar, int i10, boolean z10) {
            z zVar = this.f9798a;
            zVar.getClass();
            return zVar.D(gVar, i10, z10);
        }
    }

    public d(k6.c cVar, b bVar, m mVar) {
        this.f9792f = cVar;
        this.f9788b = bVar;
        this.f9787a = mVar;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (!this.f9795i) {
            if (message.what != 1) {
                return false;
            }
            a aVar = (a) message.obj;
            long j = aVar.f9796a;
            long j10 = aVar.f9797b;
            Long lValueOf = Long.valueOf(j10);
            TreeMap<Long, Long> treeMap = this.f9791e;
            Long l10 = treeMap.get(lValueOf);
            if (l10 == null) {
                treeMap.put(Long.valueOf(j10), Long.valueOf(j));
                return true;
            }
            if (l10.longValue() > j) {
                treeMap.put(Long.valueOf(j10), Long.valueOf(j));
            }
        }
        return true;
    }
}
