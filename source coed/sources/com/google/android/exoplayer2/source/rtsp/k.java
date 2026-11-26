package com.google.android.exoplayer2.source.rtsp;

import android.net.Uri;
import androidx.appcompat.widget.p;
import c7.c0;
import c7.d0;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import d7.j0;
import java.io.IOException;
import java.net.DatagramSocket;
import java.util.Collections;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class k implements a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d0 f9940a = new d0(2000, s9.a.a(8000));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public k f9941b;

    @Override // com.google.android.exoplayer2.source.rtsp.a
    public final String a() {
        int localPort = getLocalPort();
        d7.a.d(localPort != -1);
        int i10 = j0.f21513a;
        Locale locale = Locale.US;
        return p.a(localPort, "RTP/AVP;unicast;client_port=", localPort + 1, aw.ky);
    }

    @Override // c7.i
    public final Map c() {
        return Collections.EMPTY_MAP;
    }

    @Override // c7.i
    public final void close() {
        this.f9940a.close();
        k kVar = this.f9941b;
        if (kVar != null) {
            kVar.close();
        }
    }

    @Override // com.google.android.exoplayer2.source.rtsp.a
    public final int getLocalPort() {
        DatagramSocket datagramSocket = this.f9940a.f5390i;
        int localPort = datagramSocket == null ? -1 : datagramSocket.getLocalPort();
        if (localPort == -1) {
            return -1;
        }
        return localPort;
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f9940a.f5389h;
    }

    @Override // c7.i
    public final void h(c0 c0Var) {
        this.f9940a.h(c0Var);
    }

    @Override // com.google.android.exoplayer2.source.rtsp.a
    public final g.a j() {
        return null;
    }

    @Override // c7.i
    public final long m(c7.l lVar) throws IOException {
        this.f9940a.m(lVar);
        return -1L;
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        try {
            return this.f9940a.read(bArr, i10, i11);
        } catch (d0.a e10) {
            if (e10.f5408a == 2002) {
                return -1;
            }
            throw e10;
        }
    }
}
