package com.applovin.shadow.okhttp3;

import java.security.cert.Certificate;
import java.util.List;
import kotlin.jvm.internal.m;
import pc.a;

/* JADX INFO: loaded from: classes.dex */
public final class Handshake$Companion$handshake$1 extends m implements a<List<? extends Certificate>> {
    final /* synthetic */ List<Certificate> $peerCertificatesCopy;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public Handshake$Companion$handshake$1(List<? extends Certificate> list) {
        super(0);
        this.$peerCertificatesCopy = list;
    }

    @Override // pc.a
    public final List<Certificate> invoke() {
        return this.$peerCertificatesCopy;
    }
}
