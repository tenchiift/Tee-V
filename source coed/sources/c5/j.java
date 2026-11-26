package c5;

import com.ctc.wstx.cfg.InputConfigFlags;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c7.m f5068a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f5069b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f5070c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f5071d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f5072e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f5073f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f5074g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5075h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f5076i;

    public j(c7.m mVar, int i10, int i11, int i12, int i13) {
        a(i12, "bufferForPlaybackMs", 0, "0");
        a(i13, "bufferForPlaybackAfterRebufferMs", 0, "0");
        a(i10, "minBufferMs", i12, "bufferForPlaybackMs");
        a(i10, "minBufferMs", i13, "bufferForPlaybackAfterRebufferMs");
        a(i11, "maxBufferMs", i10, "minBufferMs");
        a(0, "backBufferDurationMs", 0, "0");
        this.f5068a = mVar;
        this.f5069b = f.b(i10);
        this.f5070c = f.b(i11);
        this.f5071d = f.b(i12);
        this.f5072e = f.b(i13);
        this.f5073f = -1;
        this.f5075h = 13107200;
        this.f5074g = f.b(0);
    }

    public static void a(int i10, String str, int i11, String str2) {
        d7.a.a(str + " cannot be less than " + str2, i10 >= i11);
    }

    public final void b(j1[] j1VarArr, com.google.android.exoplayer2.trackselection.b[] bVarArr) {
        int iMax = this.f5073f;
        if (iMax == -1) {
            int i10 = 0;
            int i11 = 0;
            while (true) {
                int i12 = 13107200;
                if (i10 >= j1VarArr.length) {
                    iMax = Math.max(13107200, i11);
                    break;
                }
                if (bVarArr[i10] != null) {
                    int trackType = j1VarArr[i10].getTrackType();
                    if (trackType == 0) {
                        i12 = 144310272;
                    } else if (trackType != 1) {
                        if (trackType == 2) {
                            i12 = 131072000;
                        } else if (trackType == 3 || trackType == 5 || trackType == 6) {
                            i12 = InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID;
                        } else {
                            if (trackType != 7) {
                                throw new IllegalArgumentException();
                            }
                            i12 = 0;
                        }
                    }
                    i11 += i12;
                }
                i10++;
            }
        }
        this.f5075h = iMax;
        this.f5068a.b(iMax);
    }

    public final void c(boolean z10) {
        int i10 = this.f5073f;
        if (i10 == -1) {
            i10 = 13107200;
        }
        this.f5075h = i10;
        this.f5076i = false;
        if (z10) {
            c7.m mVar = this.f5068a;
            synchronized (mVar) {
                if (mVar.f5430a) {
                    mVar.b(0);
                }
            }
        }
    }
}
