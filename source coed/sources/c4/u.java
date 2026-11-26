package c4;

import android.media.MediaCodec;

/* JADX INFO: loaded from: classes.dex */
public final class u implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ MediaCodec.CryptoException f4854a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ w f4855b;

    public u(w wVar, MediaCodec.CryptoException cryptoException) {
        this.f4855b = wVar;
        this.f4854a = cryptoException;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f4855b.f4865n.s(this.f4854a);
    }
}
