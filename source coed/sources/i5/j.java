package i5;

import android.util.SparseArray;
import com.google.android.gms.cast.MediaInfo;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseArray<i.a> f24338a = new SparseArray<>();

    /* JADX WARN: Code duplicated, block: B:4:0x0011  */
    public final void a(int i10, MediaInfo mediaInfo, long j) {
        long jB;
        boolean z10;
        i.a aVar = i.a.f24334d;
        SparseArray<i.a> sparseArray = this.f24338a;
        i.a aVar2 = sparseArray.get(i10, aVar);
        if (mediaInfo == null) {
            jB = -9223372036854775807L;
        } else {
            long j10 = mediaInfo.f10401e;
            if (j10 == -1 || j10 == -1000) {
                jB = -9223372036854775807L;
            } else {
                jB = c5.f.b(j10);
            }
        }
        if (jB == -9223372036854775807L) {
            jB = aVar2.f24335a;
        }
        long j11 = jB;
        if (mediaInfo == null) {
            z10 = aVar2.f24337c;
        } else {
            z10 = mediaInfo.f10398b == 2;
        }
        long j12 = j == -9223372036854775807L ? aVar2.f24336b : j;
        if (j11 != aVar2.f24335a || j12 != aVar2.f24336b || z10 != aVar2.f24337c) {
            aVar2 = new i.a(j11, j12, z10);
        }
        sparseArray.put(i10, aVar2);
    }
}
