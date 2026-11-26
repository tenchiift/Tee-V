package g6;

import android.content.Context;
import android.util.SparseArray;
import com.google.android.exoplayer2.source.dash.DashMediaSource;
import com.google.android.exoplayer2.source.hls.HlsMediaSource;
import com.google.android.exoplayer2.source.rtsp.RtspMediaSource;
import com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource;

/* JADX INFO: loaded from: classes.dex */
public final class g implements v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseArray<v> f23217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f23218b;

    public g(Context context, l5.f fVar) {
        c7.r.a aVar = new c7.r.a();
        aVar.f5488c = null;
        c7.q qVar = new c7.q(context, aVar);
        SparseArray<v> sparseArray = new SparseArray<>();
        try {
            sparseArray.put(0, (v) DashMediaSource.Factory.class.asSubclass(v.class).getConstructor(c7.i.a.class).newInstance(qVar));
        } catch (Exception unused) {
        }
        try {
            sparseArray.put(1, (v) SsMediaSource.Factory.class.asSubclass(v.class).getConstructor(c7.i.a.class).newInstance(qVar));
        } catch (Exception unused2) {
        }
        try {
            sparseArray.put(2, (v) HlsMediaSource.Factory.class.asSubclass(v.class).getConstructor(c7.i.a.class).newInstance(qVar));
        } catch (Exception unused3) {
        }
        try {
            sparseArray.put(3, (v) RtspMediaSource.Factory.class.asSubclass(v.class).getConstructor(null).newInstance(null));
        } catch (Exception unused4) {
        }
        new c5.b0(fVar);
        x.b bVar = new x.b();
        new h5.c();
        sparseArray.put(4, bVar);
        this.f23217a = sparseArray;
        this.f23218b = new int[sparseArray.size()];
        for (int i10 = 0; i10 < this.f23217a.size(); i10++) {
            this.f23218b[i10] = this.f23217a.keyAt(i10);
        }
    }
}
