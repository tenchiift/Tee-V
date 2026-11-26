package o4;

import a1.h;
import android.util.Log;
import androidx.appcompat.widget.p;
import b5.m;
import b5.r;
import c4.b0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f29613a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f29614b;

        public a(int i10, long j) {
            this.f29613a = i10;
            this.f29614b = j;
        }

        public static a a(i4.b bVar, m mVar) throws InterruptedException, IOException {
            bVar.b(mVar.f4523a, 0, 8, false);
            mVar.w(0);
            return new a(mVar.e(), mVar.h());
        }
    }

    public static b a(i4.b bVar) throws InterruptedException, IOException {
        long j;
        m mVar = new m(16);
        if (a.a(bVar, mVar).f29613a != r.g("RIFF")) {
            return null;
        }
        bVar.b(mVar.f4523a, 0, 4, false);
        mVar.w(0);
        int iE = mVar.e();
        if (iE != r.g("WAVE")) {
            Log.e("WavHeaderReader", "Unsupported RIFF format: " + iE);
            return null;
        }
        a aVarA = a.a(bVar, mVar);
        while (true) {
            j = aVarA.f29614b;
            if (aVarA.f29613a == r.g("fmt ")) {
                break;
            }
            bVar.a((int) j, false);
            aVarA = a.a(bVar, mVar);
        }
        h.f(j >= 16);
        bVar.b(mVar.f4523a, 0, 16, false);
        mVar.w(0);
        int i10 = mVar.i();
        int i11 = mVar.i();
        int iG = mVar.g();
        if (iG < 0) {
            throw new IllegalStateException(androidx.appcompat.view.menu.r.f(iG, "Top bit not zero: "));
        }
        int iG2 = mVar.g();
        if (iG2 < 0) {
            throw new IllegalStateException(androidx.appcompat.view.menu.r.f(iG2, "Top bit not zero: "));
        }
        int i12 = mVar.i();
        int i13 = mVar.i();
        int i14 = (i11 * i13) / 8;
        if (i12 != i14) {
            throw new b0(p.a(i14, "Expected block alignment: ", i12, "; got: "));
        }
        int iH = r.h(i13);
        if (iH == 0) {
            Log.e("WavHeaderReader", "Unsupported WAV bit depth: " + i13);
            return null;
        }
        if (i10 == 1 || i10 == 65534) {
            bVar.a(((int) j) - 16, false);
            return new b(i11, iG, iG2, i12, i13, iH);
        }
        Log.e("WavHeaderReader", "Unsupported WAV format type: " + i10);
        return null;
    }
}
