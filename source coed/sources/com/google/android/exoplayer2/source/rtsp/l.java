package com.google.android.exoplayer2.source.rtsp;

import d7.j0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class l implements a.InterfaceC0087a {
    @Override // com.google.android.exoplayer2.source.rtsp.a.InterfaceC0087a
    public final a a(int i10) throws IOException {
        k kVar = new k();
        k kVar2 = new k();
        try {
            kVar.f9940a.m(a4.c.j(0));
            int localPort = kVar.getLocalPort();
            boolean z10 = localPort % 2 == 0;
            kVar2.f9940a.m(a4.c.j(z10 ? localPort + 1 : localPort - 1));
            if (z10) {
                kVar.f9941b = kVar2;
                return kVar;
            }
            kVar2.f9941b = kVar;
            return kVar2;
        } catch (IOException e10) {
            j0.h(kVar);
            j0.h(kVar2);
            throw e10;
        }
    }

    @Override // com.google.android.exoplayer2.source.rtsp.a.InterfaceC0087a
    public final a.InterfaceC0087a b() {
        return new j();
    }
}
