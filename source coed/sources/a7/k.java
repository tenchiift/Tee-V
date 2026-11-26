package a7;

import d7.j0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class k implements r6.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<e> f463a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f464b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f465c;

    public k(ArrayList arrayList) {
        this.f463a = DesugarCollections.unmodifiableList(new ArrayList(arrayList));
        this.f464b = new long[arrayList.size() * 2];
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            e eVar = (e) arrayList.get(i10);
            int i11 = i10 * 2;
            long[] jArr = this.f464b;
            jArr[i11] = eVar.f434b;
            jArr[i11 + 1] = eVar.f435c;
        }
        long[] jArr2 = this.f464b;
        long[] jArrCopyOf = Arrays.copyOf(jArr2, jArr2.length);
        this.f465c = jArrCopyOf;
        Arrays.sort(jArrCopyOf);
    }

    @Override // r6.d
    public final int a(long j) {
        long[] jArr = this.f465c;
        int iB = j0.b(jArr, j, false);
        if (iB < jArr.length) {
            return iB;
        }
        return -1;
    }

    @Override // r6.d
    public final List<r6.a> b(long j) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        int i10 = 0;
        while (true) {
            List<e> list = this.f463a;
            if (i10 >= list.size()) {
                break;
            }
            int i11 = i10 * 2;
            long[] jArr = this.f464b;
            if (jArr[i11] <= j && j < jArr[i11 + 1]) {
                e eVar = list.get(i10);
                r6.a aVar = eVar.f433a;
                if (aVar.f32051e == -3.4028235E38f) {
                    arrayList2.add(eVar);
                } else {
                    arrayList.add(aVar);
                }
            }
            i10++;
        }
        Collections.sort(arrayList2, new j(0));
        for (int i12 = 0; i12 < arrayList2.size(); i12++) {
            r6.a.C0327a c0327aA = ((e) arrayList2.get(i12)).f433a.a();
            c0327aA.f32067e = (-1) - i12;
            c0327aA.f32068f = 1;
            arrayList.add(c0327aA.a());
        }
        return arrayList;
    }

    @Override // r6.d
    public final long d(int i10) {
        d7.a.b(i10 >= 0);
        long[] jArr = this.f465c;
        d7.a.b(i10 < jArr.length);
        return jArr[i10];
    }

    @Override // r6.d
    public final int e() {
        return this.f465c.length;
    }
}
