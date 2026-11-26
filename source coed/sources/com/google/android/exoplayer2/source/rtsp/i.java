package com.google.android.exoplayer2.source.rtsp;

import android.net.Uri;
import androidx.appcompat.widget.p;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import java.util.Arrays;
import java.util.Locale;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class i extends c7.e implements a, g.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinkedBlockingQueue<byte[]> f9936e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f9937f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public byte[] f9938g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f9939h;

    public i() {
        super(true);
        this.f9937f = 8000L;
        this.f9936e = new LinkedBlockingQueue<>();
        this.f9938g = new byte[0];
        this.f9939h = -1;
    }

    @Override // com.google.android.exoplayer2.source.rtsp.a
    public final String a() {
        d7.a.d(this.f9939h != -1);
        int i10 = this.f9939h;
        int i11 = this.f9939h + 1;
        int i12 = j0.f21513a;
        Locale locale = Locale.US;
        return p.a(i10, "RTP/AVP/TCP;unicast;interleaved=", i11, aw.ky);
    }

    @Override // c7.i
    public final void close() {
    }

    @Override // com.google.android.exoplayer2.source.rtsp.g.a
    public final void g(byte[] bArr) {
        this.f9936e.add(bArr);
    }

    @Override // com.google.android.exoplayer2.source.rtsp.a
    public final int getLocalPort() {
        return this.f9939h;
    }

    @Override // c7.i
    public final Uri getUri() {
        return null;
    }

    @Override // com.google.android.exoplayer2.source.rtsp.a
    public final g.a j() {
        return this;
    }

    @Override // c7.i
    public final long m(c7.l lVar) {
        this.f9939h = lVar.f5414a.getPort();
        return -1L;
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) {
        if (i11 == 0) {
            return 0;
        }
        int iMin = Math.min(i11, this.f9938g.length);
        System.arraycopy(this.f9938g, 0, bArr, i10, iMin);
        byte[] bArr2 = this.f9938g;
        this.f9938g = Arrays.copyOfRange(bArr2, iMin, bArr2.length);
        if (iMin == i11) {
            return iMin;
        }
        try {
            byte[] bArrPoll = this.f9936e.poll(this.f9937f, TimeUnit.MILLISECONDS);
            if (bArrPoll == null) {
                return -1;
            }
            int iMin2 = Math.min(i11 - iMin, bArrPoll.length);
            System.arraycopy(bArrPoll, 0, bArr, i10 + iMin, iMin2);
            if (iMin2 < bArrPoll.length) {
                this.f9938g = Arrays.copyOfRange(bArrPoll, iMin2, bArrPoll.length);
            }
            return iMin + iMin2;
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
            return -1;
        }
    }
}
