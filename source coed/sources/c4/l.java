package c4;

import android.annotation.SuppressLint;
import android.util.Log;
import android.util.Pair;
import com.google.android.exoplayer.MediaFormat;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f4810a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f4811b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CopyOnWriteArraySet<j> f4812c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final MediaFormat[][] f4813d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int[] f4814e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f4815f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f4816g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4817h;

    @SuppressLint({"HandlerLeak"})
    public l(int i10, int i11) {
        Log.i("ExoPlayerImpl", "Init ExoPlayerLib/1.5.16");
        this.f4815f = false;
        this.f4816g = 1;
        this.f4812c = new CopyOnWriteArraySet<>();
        this.f4813d = new MediaFormat[4][];
        int[] iArr = new int[4];
        this.f4814e = iArr;
        k kVar = new k(this);
        this.f4810a = kVar;
        this.f4811b = new m(kVar, this.f4815f, iArr, i10, i11);
    }

    public final void a(i iVar, Object obj) {
        m mVar = this.f4811b;
        mVar.f4834r++;
        mVar.f4818a.obtainMessage(9, 1, 0, Pair.create(iVar, obj)).sendToTarget();
    }
}
