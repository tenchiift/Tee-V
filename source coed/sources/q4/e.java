package q4;

import android.util.SparseArray;
import com.google.android.exoplayer.MediaFormat;
import com.unity3d.services.core.device.MimeTypes;

/* JADX INFO: loaded from: classes.dex */
public final class e implements i4.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e4.o f31192a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f31193b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i4.e f31194c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<i4.c> f31195d = new SparseArray<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f31196e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f31197f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f31198g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public MediaFormat[] f31199h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a5.h f31200i;
    public volatile boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f31201k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f31202l;

    public e(e4.o oVar, long j, i4.e eVar, boolean z10, int i10, int i11) {
        this.f31192a = oVar;
        this.f31193b = j;
        this.f31194c = eVar;
        this.f31196e = z10;
        this.f31197f = i10;
        this.f31198g = i11;
    }

    public final void a() {
        int i10 = 0;
        while (true) {
            SparseArray<i4.c> sparseArray = this.f31195d;
            if (i10 >= sparseArray.size()) {
                return;
            }
            sparseArray.valueAt(i10).b();
            i10++;
        }
    }

    public final long b() {
        long jMax = Long.MIN_VALUE;
        for (int i10 = 0; i10 < this.f31195d.size(); i10++) {
            jMax = Math.max(jMax, this.f31195d.valueAt(i10).f24224f);
        }
        return jMax;
    }

    public final boolean c(int i10) {
        a1.h.f(g());
        return this.f31195d.valueAt(i10).a();
    }

    @Override // i4.f
    public final void d(i4.l lVar) {
    }

    @Override // i4.f
    public final void e() {
        this.j = true;
    }

    @Override // i4.f
    public final void f(h4.a aVar) {
    }

    public final boolean g() {
        int i10;
        if (!this.f31201k && this.j) {
            for (int i11 = 0; i11 < this.f31195d.size(); i11++) {
                if (this.f31195d.valueAt(i11).f24225g == null) {
                    return false;
                }
            }
            this.f31201k = true;
            this.f31199h = new MediaFormat[this.f31195d.size()];
            for (int i12 = 0; i12 < this.f31199h.length; i12++) {
                MediaFormat mediaFormatE = this.f31195d.valueAt(i12).f24225g;
                if (b5.i.d(mediaFormatE.f9386b).equals(MimeTypes.BASE_TYPE_VIDEO) && ((i10 = this.f31197f) != -1 || this.f31198g != -1)) {
                    mediaFormatE = mediaFormatE.e(i10, this.f31198g);
                }
                this.f31199h[i12] = mediaFormatE;
            }
        }
        return this.f31201k;
    }

    @Override // i4.f
    public final i4.m k(int i10) {
        SparseArray<i4.c> sparseArray = this.f31195d;
        i4.c cVar = sparseArray.get(i10);
        if (cVar != null) {
            return cVar;
        }
        i4.c cVar2 = new i4.c(this.f31200i);
        sparseArray.put(i10, cVar2);
        return cVar2;
    }
}
