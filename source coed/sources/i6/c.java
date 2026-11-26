package i6;

import d7.p;
import g6.z;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class c implements f.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f24347a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final z[] f24348b;

    public c(int[] iArr, z[] zVarArr) {
        this.f24347a = iArr;
        this.f24348b = zVarArr;
    }

    public final w a(int i10) {
        int i11 = 0;
        while (true) {
            int[] iArr = this.f24347a;
            if (i11 >= iArr.length) {
                p.b("BaseMediaChunkOutput", "Unmatched track of type: " + i10);
                return new l5.g();
            }
            if (i10 == iArr[i11]) {
                return this.f24348b[i11];
            }
            i11++;
        }
    }
}
