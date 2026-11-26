package f4;

import android.content.Context;
import android.util.Log;
import b5.r;
import com.google.android.exoplayer.MediaFormat;
import e4.o;
import e4.u;
import g4.f;
import g4.h;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f22696a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f22697b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f22698c;

    public d(Context context, boolean z10, int i10) {
        this.f22696a = i10;
        this.f22697b = context;
        this.f22698c = z10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r3v2 */
    public final void a(g4.d dVar, b bVar) throws IOException {
        f fVar;
        int[] iArrA;
        ?? r10 = 0;
        f fVarB = dVar.b(0);
        int i10 = 0;
        while (i10 < fVarB.f23130b.size()) {
            g4.a aVar = fVarB.f23130b.get(i10);
            int i11 = aVar.f23111a;
            List<h> list = aVar.f23112b;
            int i12 = this.f22696a;
            if (i11 != i12) {
                fVar = fVarB;
            } else if (i12 == 0) {
                if (this.f22698c) {
                    iArrA = u.a(this.f22697b, list, r10);
                } else {
                    int size = list.size();
                    int i13 = r.f4539a;
                    int[] iArr = new int[size];
                    for (int i14 = 0; i14 < size; i14++) {
                        iArr[i14] = i14;
                    }
                    iArrA = iArr;
                }
                if (iArrA.length <= 1) {
                    fVar = fVarB;
                } else if (bVar.f22655d == null) {
                    Log.w("DashChunkSource", "Skipping adaptive track (missing format evaluator)");
                    fVar = fVarB;
                } else {
                    g4.a aVar2 = dVar.b(r10).f23130b.get(i10);
                    int length = iArrA.length;
                    o[] oVarArr = new o[length];
                    o oVar = null;
                    int i15 = 0;
                    int iMax = 0;
                    int iMax2 = 0;
                    while (i15 < length) {
                        o oVar2 = aVar2.f23112b.get(iArrA[i15]).f23135a;
                        int i16 = oVar2.f22106e;
                        if (oVar == null || i16 > iMax) {
                            oVar = oVar2;
                        }
                        f fVar2 = fVarB;
                        iMax2 = Math.max(iMax2, oVar2.f22105d);
                        iMax = Math.max(iMax, i16);
                        oVarArr[i15] = oVar2;
                        i15++;
                        fVarB = fVar2;
                    }
                    fVar = fVarB;
                    Arrays.sort(oVarArr, new o.a());
                    long j = bVar.f22664n ? -1L : dVar.f23120b * 1000;
                    String strH = b.h(oVar);
                    if (strH == null) {
                        Log.w("DashChunkSource", "Skipped adaptive track (unknown media mime type)");
                    } else {
                        MediaFormat mediaFormatI = b.i(aVar2.f23111a, oVar, strH, j);
                        if (mediaFormatI == null) {
                            Log.w("DashChunkSource", "Skipped adaptive track (unknown media format)");
                        } else {
                            bVar.f22659h.add(new b.C0225b(mediaFormatI.a(), i10, oVarArr, iMax2, iMax));
                        }
                    }
                }
                for (int i17 : iArrA) {
                    bVar.g(dVar, i10, i17);
                }
            } else {
                fVar = fVarB;
                for (int i18 = 0; i18 < list.size(); i18++) {
                    bVar.g(dVar, i10, i18);
                }
            }
            i10++;
            fVarB = fVar;
            r10 = 0;
        }
    }
}
