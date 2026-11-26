package e5;

import android.content.Context;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Handler;
import c5.f1;
import c5.j1;
import c5.n1;
import c5.p0;
import cd.q0;
import com.applovin.impl.la;
import com.applovin.impl.p9;
import com.applovin.impl.x9;
import com.google.android.exoplayer2.Format;
import com.huawei.hms.ads.br;
import d7.j0;
import j$.util.DesugarCollections;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class w extends x5.f implements d7.r {
    public Format A0;
    public long B0;
    public boolean C0;
    public boolean D0;
    public boolean E0;
    public j1.a F0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final Context f22318v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final l.a f22319w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final t f22320x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f22321y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public boolean f22322z0;

    public final class a implements m.c {
        public a() {
        }

        @Override // e5.m.c
        public final void a(boolean z10) {
            l.a aVar = w.this.f22319w0;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new i(aVar, z10));
            }
        }

        @Override // e5.m.c
        public final void b(long j) {
            j1.a aVar = w.this.F0;
            if (aVar != null) {
                aVar.b(j);
            }
        }

        @Override // e5.m.c
        public final void c(long j) {
            l.a aVar = w.this.f22319w0;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new k(aVar, j));
            }
        }

        @Override // e5.m.c
        public final void d(Exception exc) {
            d7.p.c("MediaCodecAudioRenderer", "Audio sink error", exc);
            l.a aVar = w.this.f22319w0;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new p9(6, aVar, exc));
            }
        }

        @Override // e5.m.c
        public final void e() {
            w.this.D0 = true;
        }

        @Override // e5.m.c
        public final void f(int i10, long j, long j10) {
            l.a aVar = w.this.f22319w0;
            Handler handler = aVar.f22214a;
            if (handler != null) {
                handler.post(new h(aVar, i10, j, j10));
            }
        }

        @Override // e5.m.c
        public final void g() {
            j1.a aVar = w.this.F0;
            if (aVar != null) {
                aVar.a();
            }
        }
    }

    public w(Context context, boolean z10, Handler handler, n1.b bVar, t tVar) {
        super(z10, 1, 44100.0f);
        this.f22318v0 = context.getApplicationContext();
        this.f22320x0 = tVar;
        this.f22319w0 = new l.a(handler, bVar);
        tVar.f22278o = new a();
    }

    @Override // x5.f
    public final void C() throws c5.m {
        try {
            this.f22320x0.k();
        } catch (m.e e10) {
            throw createRendererException(e10, e10.f22220b, e10.f22219a, br.f12688k);
        }
    }

    @Override // x5.f
    public final boolean H(Format format) {
        return this.f22320x0.supportsFormat(format);
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0050  */
    /* JADX WARN: Code duplicated, block: B:42:0x0079 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:43:0x007a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x007c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x007d  */
    /* JADX WARN: Code duplicated, block: B:50:0x0092  */
    /* JADX WARN: Code duplicated, block: B:52:0x0096  */
    /* JADX WARN: Code duplicated, block: B:53:0x0098  */
    @Override // x5.f
    public final int I(a9.b bVar, Format format) throws x5.i.b {
        List<x5.e> listL;
        boolean zC;
        int i10;
        int i11;
        int i12;
        if (!d7.s.j(format.f9425l)) {
            return 0;
        }
        int i13 = j0.f21513a >= 21 ? 32 : 0;
        Class<? extends h5.i> cls = format.E;
        boolean z10 = cls != null;
        boolean z11 = cls == null || h5.j.class.equals(cls);
        t tVar = this.f22320x0;
        if (z11 && tVar.h(format) != 0) {
            if (z10) {
                List<x5.e> listD = x5.i.d("audio/raw", false, false);
                if ((listD.isEmpty() ? null : listD.get(0)) == null) {
                    if (!"audio/raw".equals(format.f9425l)) {
                    }
                    listL = l(bVar, format, false);
                    if (listL.isEmpty()) {
                        return 1;
                    }
                    if (!z11) {
                        return 2;
                    }
                    x5.e eVar = listL.get(0);
                    zC = eVar.c(format);
                    if (zC) {
                        i10 = 8;
                    } else {
                        i10 = 8;
                    }
                    if (zC) {
                        i11 = 4;
                    } else {
                        i11 = 3;
                    }
                    i12 = i10 | i11;
                }
            }
            i12 = 12;
        } else {
            if ((!"audio/raw".equals(format.f9425l) && tVar.h(format) == 0) || tVar.h(j0.w(2, format.f9437y, format.f9438z)) == 0) {
                return 1;
            }
            listL = l(bVar, format, false);
            if (listL.isEmpty()) {
                return 1;
            }
            if (!z11) {
                return 2;
            }
            x5.e eVar2 = listL.get(0);
            zC = eVar2.c(format);
            if (zC || !eVar2.d(format)) {
                i10 = 8;
            } else {
                i10 = 16;
            }
            if (zC) {
                i11 = 4;
            } else {
                i11 = 3;
            }
            i12 = i10 | i11;
        }
        return i12 | i13;
    }

    public final int M(x5.e eVar, Format format) {
        int i10;
        if (!"OMX.google.raw.decoder".equals(eVar.f36719a) || (i10 = j0.f21513a) >= 24 || (i10 == 23 && j0.E(this.f22318v0))) {
            return format.f9426m;
        }
        return -1;
    }

    @Override // x5.f
    public final f5.h b(x5.e eVar, Format format, Format format2) {
        f5.h hVarB = eVar.b(format, format2);
        int i10 = hVarB.f22723e;
        if (M(eVar, format2) > this.f22321y0) {
            i10 |= 64;
        }
        int i11 = i10;
        return new f5.h(eVar.f36719a, format, format2, i11 != 0 ? 0 : hVarB.f22722d, i11);
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public final d7.r getMediaClock() {
        return this;
    }

    @Override // c5.j1, c5.k1
    public final String getName() {
        return "MediaCodecAudioRenderer";
    }

    @Override // d7.r
    public final f1 getPlaybackParameters() {
        return this.f22320x0.getPlaybackParameters();
    }

    @Override // d7.r
    public final long getPositionUs() {
        if (getState() == 2) {
            updateCurrentPosition();
        }
        return this.B0;
    }

    @Override // com.google.android.exoplayer2.a, c5.h1.b
    public final void handleMessage(int i10, Object obj) throws c5.m {
        t tVar = this.f22320x0;
        if (i10 == 2) {
            tVar.n(((Float) obj).floatValue());
            return;
        }
        if (i10 == 3) {
            tVar.i((d) obj);
            return;
        }
        if (i10 == 5) {
            tVar.b((p) obj);
            return;
        }
        switch (i10) {
            case 101:
                tVar.p(((Boolean) obj).booleanValue());
                break;
            case 102:
                tVar.c(((Integer) obj).intValue());
                break;
            case 103:
                this.F0 = (j1.a) obj;
                break;
            default:
                super.handleMessage(i10, obj);
                break;
        }
    }

    @Override // x5.f, com.google.android.exoplayer2.a, c5.j1
    public final boolean isEnded() {
        return this.f36751m0 && this.f22320x0.isEnded();
    }

    @Override // x5.f, c5.j1
    public final boolean isReady() {
        return this.f22320x0.a() || super.isReady();
    }

    @Override // x5.f
    public final float k(float f10, Format[] formatArr) {
        int iMax = -1;
        for (Format format : formatArr) {
            int i10 = format.f9438z;
            if (i10 != -1) {
                iMax = Math.max(iMax, i10);
            }
        }
        if (iMax == -1) {
            return -1.0f;
        }
        return iMax * f10;
    }

    @Override // x5.f
    public final List<x5.e> l(x5.g gVar, Format format, boolean z10) throws x5.i.b {
        String str = format.f9425l;
        if (str == null) {
            return Collections.EMPTY_LIST;
        }
        if (this.f22320x0.h(format) != 0) {
            List<x5.e> listD = x5.i.d("audio/raw", false, false);
            x5.e eVar = listD.isEmpty() ? null : listD.get(0);
            if (eVar != null) {
                return Collections.singletonList(eVar);
            }
        }
        List<x5.e> listA = gVar.a(str, z10, false);
        Pattern pattern = x5.i.f36776a;
        ArrayList arrayList = new ArrayList(listA);
        Collections.sort(arrayList, new x5.h(new com.applovin.impl.sdk.nativeAd.d(format)));
        if ("audio/eac3-joc".equals(str)) {
            ArrayList arrayList2 = new ArrayList(arrayList);
            arrayList2.addAll(gVar.a("audio/eac3", z10, false));
            arrayList = arrayList2;
        }
        return DesugarCollections.unmodifiableList(arrayList);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x005f  */
    /* JADX WARN: Code duplicated, block: B:35:0x00ae  */
    @Override // x5.f
    public final x5.c.a n(x5.e eVar, Format format, MediaCrypto mediaCrypto, float f10) {
        boolean z10;
        Format[] streamFormats = getStreamFormats();
        int iM = M(eVar, format);
        if (streamFormats.length != 1) {
            for (Format format2 : streamFormats) {
                if (eVar.b(format, format2).f22722d != 0) {
                    iM = Math.max(iM, M(eVar, format2));
                }
            }
        }
        this.f22321y0 = iM;
        String str = eVar.f36719a;
        int i10 = j0.f21513a;
        if (i10 < 24 && "OMX.SEC.aac.dec".equals(str) && "samsung".equals(j0.f21515c)) {
            String str2 = j0.f21514b;
            if (str2.startsWith("zeroflte") || str2.startsWith("herolte") || str2.startsWith("heroqlte")) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else {
            z10 = false;
        }
        this.f22322z0 = z10;
        String str3 = eVar.f36721c;
        int i11 = this.f22321y0;
        MediaFormat mediaFormat = new MediaFormat();
        mediaFormat.setString("mime", str3);
        int i12 = format.f9437y;
        String str4 = format.f9425l;
        mediaFormat.setInteger("channel-count", i12);
        int i13 = format.f9438z;
        mediaFormat.setInteger("sample-rate", i13);
        q0.h(mediaFormat, format.f9427n);
        q0.g(mediaFormat, "max-input-size", i11);
        if (i10 >= 23) {
            mediaFormat.setInteger("priority", 0);
            if (f10 != -1.0f) {
                if (i10 == 23) {
                    String str5 = j0.f21516d;
                    if (!"ZTE B2017G".equals(str5) && !"AXON 7 mini".equals(str5)) {
                        mediaFormat.setFloat("operating-rate", f10);
                    }
                } else {
                    mediaFormat.setFloat("operating-rate", f10);
                }
            }
        }
        if (i10 <= 28 && "audio/ac4".equals(str4)) {
            mediaFormat.setInteger("ac4-is-sync", 1);
        }
        if (i10 >= 24) {
            if (this.f22320x0.h(j0.w(4, format.f9437y, i13)) == 2) {
                mediaFormat.setInteger("pcm-encoding", 4);
            }
        }
        if (!"audio/raw".equals(eVar.f36720b) || "audio/raw".equals(str4)) {
            format = null;
        }
        this.A0 = format;
        return new x5.c.a(eVar, mediaFormat, null, mediaCrypto);
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onDisabled() {
        l.a aVar = this.f22319w0;
        this.E0 = true;
        try {
            this.f22320x0.flush();
            try {
                super.onDisabled();
            } finally {
                aVar.a(this.f36758q0);
            }
        } catch (Throwable th2) {
            try {
                super.onDisabled();
                throw th2;
            } finally {
                aVar.a(this.f36758q0);
            }
        }
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onEnabled(boolean z10, boolean z11) throws c5.m {
        super.onEnabled(z10, z11);
        f5.e eVar = this.f36758q0;
        l.a aVar = this.f22319w0;
        Handler handler = aVar.f22214a;
        if (handler != null) {
            handler.post(new androidx.appcompat.app.l(4, aVar, eVar));
        }
        boolean z12 = getConfiguration().f5091a;
        t tVar = this.f22320x0;
        if (z12) {
            tVar.o();
        } else {
            tVar.e();
        }
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onPositionReset(long j, boolean z10) throws c5.m {
        super.onPositionReset(j, z10);
        this.f22320x0.flush();
        this.B0 = j;
        this.C0 = true;
        this.D0 = true;
    }

    @Override // x5.f
    public final void onQueueInputBuffer(f5.g gVar) {
        if (!this.C0 || gVar.g(Integer.MIN_VALUE)) {
            return;
        }
        if (Math.abs(gVar.f22715e - this.B0) > 500000) {
            this.B0 = gVar.f22715e;
        }
        this.C0 = false;
    }

    @Override // x5.f, com.google.android.exoplayer2.a
    public final void onReset() {
        t tVar = this.f22320x0;
        try {
            super.onReset();
        } finally {
            if (this.E0) {
                this.E0 = false;
                tVar.reset();
            }
        }
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStarted() {
        this.f22320x0.play();
    }

    @Override // com.google.android.exoplayer2.a
    public final void onStopped() {
        updateCurrentPosition();
        this.f22320x0.pause();
    }

    @Override // x5.f
    public final void s(Exception exc) {
        d7.p.c("MediaCodecAudioRenderer", "Audio codec error", exc);
        l.a aVar = this.f22319w0;
        Handler handler = aVar.f22214a;
        if (handler != null) {
            handler.post(new x9(2, aVar, exc));
        }
    }

    @Override // d7.r
    public final void setPlaybackParameters(f1 f1Var) {
        this.f22320x0.setPlaybackParameters(f1Var);
    }

    @Override // x5.f
    public final void t(long j, long j10, String str) {
        l.a aVar = this.f22319w0;
        Handler handler = aVar.f22214a;
        if (handler != null) {
            handler.post(new j(aVar, str, j, j10));
        }
    }

    @Override // x5.f
    public final void u(String str) {
        l.a aVar = this.f22319w0;
        Handler handler = aVar.f22214a;
        if (handler != null) {
            handler.post(new cb.e(2, aVar, str));
        }
    }

    public final void updateCurrentPosition() {
        long jL = this.f22320x0.l(isEnded());
        if (jL != Long.MIN_VALUE) {
            if (!this.D0) {
                jL = Math.max(this.B0, jL);
            }
            this.B0 = jL;
            this.D0 = false;
        }
    }

    @Override // x5.f
    public final f5.h v(p0 p0Var) throws c5.m {
        f5.h hVarV = super.v(p0Var);
        Format format = p0Var.f5201b;
        l.a aVar = this.f22319w0;
        Handler handler = aVar.f22214a;
        if (handler != null) {
            handler.post(new la(aVar, format, hVarV, 2));
        }
        return hVarV;
    }

    @Override // x5.f
    public final void w(Format format, MediaFormat mediaFormat) throws c5.m {
        Format format2 = this.A0;
        int[] iArr = null;
        if (format2 != null) {
            format = format2;
        } else if (this.f36769z != null) {
            String str = format.f9425l;
            int i10 = format.f9437y;
            int iV = format.A;
            if (!"audio/raw".equals(str)) {
                if (j0.f21513a >= 24 && mediaFormat.containsKey("pcm-encoding")) {
                    iV = mediaFormat.getInteger("pcm-encoding");
                } else if (mediaFormat.containsKey("v-bits-per-sample")) {
                    iV = j0.v(mediaFormat.getInteger("v-bits-per-sample"));
                } else if (!"audio/raw".equals(format.f9425l)) {
                    iV = 2;
                }
            }
            Format.b bVar = new Format.b();
            bVar.f9448k = "audio/raw";
            bVar.f9462z = iV;
            bVar.A = format.B;
            bVar.B = format.C;
            bVar.f9460x = mediaFormat.getInteger("channel-count");
            bVar.f9461y = mediaFormat.getInteger("sample-rate");
            format = new Format(bVar);
            if (this.f22322z0 && format.f9437y == 6 && i10 < 6) {
                iArr = new int[i10];
                for (int i11 = 0; i11 < i10; i11++) {
                    iArr[i11] = i11;
                }
            }
        }
        try {
            this.f22320x0.d(format, iArr);
        } catch (m.a e10) {
            throw createRendererException(e10, e10.f22216a, br.j);
        }
    }

    @Override // x5.f
    public final void y() {
        this.f22320x0.D = true;
    }

    @Override // x5.f
    public final boolean z(long j, long j10, x5.c cVar, ByteBuffer byteBuffer, int i10, int i11, int i12, long j11, boolean z10, boolean z11, Format format) throws c5.m {
        byteBuffer.getClass();
        if (this.A0 != null && (i11 & 2) != 0) {
            cVar.getClass();
            cVar.l(i10, false);
            return true;
        }
        t tVar = this.f22320x0;
        if (z10) {
            if (cVar != null) {
                cVar.l(i10, false);
            }
            this.f36758q0.getClass();
            tVar.D = true;
            return true;
        }
        try {
            if (!tVar.g(byteBuffer, j11, i12)) {
                return false;
            }
            if (cVar != null) {
                cVar.l(i10, false);
            }
            this.f36758q0.getClass();
            return true;
        } catch (m.b e10) {
            throw createRendererException(e10, e10.f22218b, e10.f22217a, br.j);
        } catch (m.e e11) {
            throw createRendererException(e11, format, e11.f22219a, br.f12688k);
        }
    }
}
