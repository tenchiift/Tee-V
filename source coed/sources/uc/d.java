package uc;

import ah.s0;
import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public class d implements Iterable, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f34756a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f34757b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f34758c;

    public d(int i10, int i11, int i12) {
        if (i12 == 0) {
            throw new IllegalArgumentException("Step must be non-zero.");
        }
        if (i12 == Integer.MIN_VALUE) {
            throw new IllegalArgumentException("Step must be greater than Int.MIN_VALUE to avoid overflow on negation.");
        }
        this.f34756a = i10;
        this.f34757b = s0.a(i10, i11, i12);
        this.f34758c = i12;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof d)) {
            return false;
        }
        if (isEmpty() && ((d) obj).isEmpty()) {
            return true;
        }
        d dVar = (d) obj;
        return this.f34756a == dVar.f34756a && this.f34757b == dVar.f34757b && this.f34758c == dVar.f34758c;
    }

    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (((this.f34756a * 31) + this.f34757b) * 31) + this.f34758c;
    }

    public boolean isEmpty() {
        int i10 = this.f34758c;
        int i11 = this.f34757b;
        int i12 = this.f34756a;
        if (i10 > 0) {
            return i12 > i11;
        }
        return i12 < i11;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new e(this.f34756a, this.f34757b, this.f34758c);
    }

    public String toString() {
        StringBuilder sb2;
        int i10 = this.f34757b;
        int i11 = this.f34756a;
        int i12 = this.f34758c;
        if (i12 > 0) {
            sb2 = new StringBuilder();
            sb2.append(i11);
            sb2.append("..");
            sb2.append(i10);
            sb2.append(" step ");
            sb2.append(i12);
        } else {
            sb2 = new StringBuilder();
            sb2.append(i11);
            sb2.append(" downTo ");
            sb2.append(i10);
            sb2.append(" step ");
            sb2.append(-i12);
        }
        return sb2.toString();
    }
}
