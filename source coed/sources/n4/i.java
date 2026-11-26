package n4;

import android.util.Log;
import com.google.android.exoplayer.MediaFormat;

/* JADX INFO: loaded from: classes.dex */
public final class i extends e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b5.m f28724b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f28725c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f28726d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28727e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f28728f;

    public i(i4.m mVar) {
        super(mVar);
        mVar.h(new MediaFormat(null, "application/id3", -1, -1, -1L, -1, -1, -1, -1.0f, -1, -1, null, Long.MAX_VALUE, null, false, -1, -1, -1, -1, -1, null, -1, null));
        this.f28724b = new b5.m(10);
    }

    @Override // n4.e
    public final void a(b5.m mVar) {
        if (this.f28725c) {
            int iA = mVar.a();
            int i10 = this.f28728f;
            if (i10 < 10) {
                int iMin = Math.min(iA, 10 - i10);
                byte[] bArr = mVar.f4523a;
                int i11 = mVar.f4524b;
                b5.m mVar2 = this.f28724b;
                System.arraycopy(bArr, i11, mVar2.f4523a, this.f28728f, iMin);
                if (this.f28728f + iMin == 10) {
                    mVar2.w(0);
                    if (73 != mVar2.n() || 68 != mVar2.n() || 51 != mVar2.n()) {
                        Log.w("Id3Reader", "Discarding invalid ID3 tag");
                        this.f28725c = false;
                        return;
                    } else {
                        mVar2.x(3);
                        this.f28727e = mVar2.m() + 10;
                    }
                }
            }
            int iMin2 = Math.min(iA, this.f28727e - this.f28728f);
            this.f28644a.i(iMin2, mVar);
            this.f28728f += iMin2;
        }
    }

    @Override // n4.e
    public final void b() {
        int i10;
        if (this.f28725c && (i10 = this.f28727e) != 0 && this.f28728f == i10) {
            this.f28644a.g(this.f28726d, 1, i10, 0, null);
            this.f28725c = false;
        }
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        if (z10) {
            this.f28725c = true;
            this.f28726d = j;
            this.f28727e = 0;
            this.f28728f = 0;
        }
    }

    @Override // n4.e
    public final void d() {
        this.f28725c = false;
    }
}
