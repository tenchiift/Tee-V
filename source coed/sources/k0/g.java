package k0;

import d7.j0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g implements r6.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f26116a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f26117b;

    public g(int i10, int i11) {
        this.f26116a = new int[]{i10, i11};
        this.f26117b = new float[]{0.0f, 1.0f};
    }

    public g(int i10, int i11, int i12) {
        this.f26116a = new int[]{i10, i11, i12};
        this.f26117b = new float[]{0.0f, 0.5f, 1.0f};
    }

    public g(ArrayList arrayList, ArrayList arrayList2) {
        int size = arrayList.size();
        this.f26116a = new int[size];
        this.f26117b = new float[size];
        for (int i10 = 0; i10 < size; i10++) {
            ((int[]) this.f26116a)[i10] = ((Integer) arrayList.get(i10)).intValue();
            ((float[]) this.f26117b)[i10] = ((Float) arrayList2.get(i10)).floatValue();
        }
    }

    public g(r6.a[] aVarArr, long[] jArr) {
        this.f26116a = aVarArr;
        this.f26117b = jArr;
    }

    @Override // r6.d
    public int a(long j) {
        long[] jArr = (long[]) this.f26117b;
        int iB = j0.b(jArr, j, false);
        if (iB < jArr.length) {
            return iB;
        }
        return -1;
    }

    @Override // r6.d
    public List b(long j) {
        r6.a aVar;
        int iF = j0.f((long[]) this.f26117b, j, false);
        return (iF == -1 || (aVar = ((r6.a[]) this.f26116a)[iF]) == r6.a.f32046r) ? Collections.EMPTY_LIST : Collections.singletonList(aVar);
    }

    @Override // r6.d
    public long d(int i10) {
        long[] jArr = (long[]) this.f26117b;
        d7.a.b(i10 >= 0);
        d7.a.b(i10 < jArr.length);
        return jArr[i10];
    }

    @Override // r6.d
    public int e() {
        return ((long[]) this.f26117b).length;
    }
}
