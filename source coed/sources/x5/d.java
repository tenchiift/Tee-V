package x5;

import android.media.MediaCodec;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public class d extends f5.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f36718a;

    public d(IllegalStateException illegalStateException, e eVar) {
        StringBuilder sb2 = new StringBuilder("Decoder failed: ");
        sb2.append(eVar == null ? null : eVar.f36719a);
        super(sb2.toString(), illegalStateException);
        this.f36718a = eVar;
        if (j0.f21513a < 21 || !(illegalStateException instanceof MediaCodec.CodecException)) {
            return;
        }
        ((MediaCodec.CodecException) illegalStateException).getDiagnosticInfo();
    }
}
