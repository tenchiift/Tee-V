package i6;

import android.util.SparseArray;
import com.google.android.exoplayer2.Format;
import d7.j0;
import d7.x;
import l5.t;
import l5.u;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class d implements l5.j, f {
    public static final t j = new t();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l5.h f24349a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24350b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Format f24351c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<a> f24352d = new SparseArray<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f24353e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public f.a f24354f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f24355g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public u f24356h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Format[] f24357i;

    public static final class a implements w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f24358a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Format f24359b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final l5.g f24360c = new l5.g();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Format f24361d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public w f24362e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f24363f;

        public a(int i10, int i11, Format format) {
            this.f24358a = i11;
            this.f24359b = format;
        }

        @Override // l5.w
        public final /* synthetic */ void a(int i10, x xVar) {
            androidx.mediarouter.media.x.a(this, xVar, i10);
        }

        @Override // l5.w
        public final void b(Format format) {
            Format format2 = this.f24359b;
            if (format2 != null) {
                format = format.e(format2);
            }
            this.f24361d = format;
            w wVar = this.f24362e;
            int i10 = j0.f21513a;
            wVar.b(format);
        }

        @Override // l5.w
        public final void c(int i10, x xVar) {
            w wVar = this.f24362e;
            int i11 = j0.f21513a;
            wVar.a(i10, xVar);
        }

        @Override // l5.w
        public final void d(long j, int i10, int i11, int i12, w.a aVar) {
            long j10 = this.f24363f;
            if (j10 != -9223372036854775807L && j >= j10) {
                this.f24362e = this.f24360c;
            }
            w wVar = this.f24362e;
            int i13 = j0.f21513a;
            wVar.d(j, i10, i11, i12, aVar);
        }

        @Override // l5.w
        public final int e(c7.g gVar, int i10, boolean z10) {
            w wVar = this.f24362e;
            int i11 = j0.f21513a;
            return wVar.e(gVar, i10, z10);
        }
    }

    public d(l5.h hVar, int i10, Format format) {
        this.f24349a = hVar;
        this.f24350b = i10;
        this.f24351c = format;
    }

    @Override // l5.j
    public final void a(u uVar) {
        this.f24356h = uVar;
    }

    @Override // l5.j
    public final w b(int i10, int i11) {
        SparseArray<a> sparseArray = this.f24352d;
        a aVar = sparseArray.get(i10);
        if (aVar == null) {
            d7.a.d(this.f24357i == null);
            aVar = new a(i10, i11, i11 == this.f24350b ? this.f24351c : null);
            f.a aVar2 = this.f24354f;
            long j10 = this.f24355g;
            if (aVar2 == null) {
                aVar.f24362e = aVar.f24360c;
            } else {
                aVar.f24363f = j10;
                w wVarA = ((c) aVar2).a(i11);
                aVar.f24362e = wVarA;
                Format format = aVar.f24361d;
                if (format != null) {
                    wVarA.b(format);
                }
            }
            sparseArray.put(i10, aVar);
        }
        return aVar;
    }

    public final void c(f.a aVar, long j10, long j11) {
        this.f24354f = aVar;
        this.f24355g = j11;
        boolean z10 = this.f24353e;
        l5.h hVar = this.f24349a;
        if (!z10) {
            hVar.e(this);
            if (j10 != -9223372036854775807L) {
                hVar.b(0L, j10);
            }
            this.f24353e = true;
            return;
        }
        if (j10 == -9223372036854775807L) {
            j10 = 0;
        }
        hVar.b(0L, j10);
        int i10 = 0;
        while (true) {
            SparseArray<a> sparseArray = this.f24352d;
            if (i10 >= sparseArray.size()) {
                return;
            }
            a aVarValueAt = sparseArray.valueAt(i10);
            if (aVar == null) {
                aVarValueAt.f24362e = aVarValueAt.f24360c;
            } else {
                aVarValueAt.f24363f = j11;
                w wVarA = ((c) aVar).a(aVarValueAt.f24358a);
                aVarValueAt.f24362e = wVarA;
                Format format = aVarValueAt.f24361d;
                if (format != null) {
                    wVarA.b(format);
                }
            }
            i10++;
        }
    }

    @Override // l5.j
    public final void e() {
        SparseArray<a> sparseArray = this.f24352d;
        Format[] formatArr = new Format[sparseArray.size()];
        for (int i10 = 0; i10 < sparseArray.size(); i10++) {
            Format format = sparseArray.valueAt(i10).f24361d;
            d7.a.e(format);
            formatArr[i10] = format;
        }
        this.f24357i = formatArr;
    }
}
