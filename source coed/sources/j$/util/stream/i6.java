package j$.util.stream;

import j$.util.Collection;
import j$.util.Objects;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class i6 extends a6 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ArrayList f25142d;

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) {
        this.f25142d.add(obj);
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void c(long j) {
        if (j >= 2147483639) {
            throw new IllegalArgumentException("Stream size exceeds max array size");
        }
        this.f25142d = j >= 0 ? new ArrayList((int) j) : new ArrayList();
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void end() {
        j$.util.e.r(this.f25142d, this.f25034b);
        long size = this.f25142d.size();
        m5 m5Var = this.f25141a;
        m5Var.c(size);
        if (this.f25035c) {
            ArrayList arrayList = this.f25142d;
            int size2 = arrayList.size();
            int i10 = 0;
            while (i10 < size2) {
                Object obj = arrayList.get(i10);
                i10++;
                if (m5Var.e()) {
                    break;
                } else {
                    m5Var.n(obj);
                }
            }
        } else {
            ArrayList arrayList2 = this.f25142d;
            Objects.requireNonNull(m5Var);
            Collection.EL.a(arrayList2, new j$.util.q(8, m5Var));
        }
        m5Var.end();
        this.f25142d = null;
    }
}
