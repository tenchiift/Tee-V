package w4;

import a1.h;
import b5.r;
import java.util.Collections;
import java.util.List;
import s3.c;
import u4.e;
import x3.j;

/* JADX INFO: loaded from: classes.dex */
public final class b implements e, z3.b.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f36100a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f36101b;

    public /* synthetic */ b(Object obj, Object obj2) {
        this.f36100a = obj;
        this.f36101b = obj2;
    }

    @Override // u4.e
    public int a(long j) {
        long[] jArr = (long[]) this.f36101b;
        int iB = r.b(jArr, j, false, false);
        if (iB < jArr.length) {
            return iB;
        }
        return -1;
    }

    @Override // u4.e
    public List b(long j) {
        u4.b bVar;
        int iC = r.c((long[]) this.f36101b, j, false);
        return (iC == -1 || (bVar = ((u4.b[]) this.f36100a)[iC]) == null) ? Collections.EMPTY_LIST : Collections.singletonList(bVar);
    }

    @Override // u4.e
    public long d(int i10) {
        long[] jArr = (long[]) this.f36101b;
        h.d(i10 >= 0);
        h.d(i10 < jArr.length);
        return jArr[i10];
    }

    @Override // u4.e
    public int e() {
        return ((long[]) this.f36101b).length;
    }

    @Override // z3.b.a
    public Object execute() {
        j jVar = (j) this.f36100a;
        return jVar.f36651c.J((c) this.f36101b);
    }
}
