package uc;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public class g implements Iterable, qc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f34764a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f34765b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f34766c;

    public g(long j, long j10, long j11) {
        if (j11 == 0) {
            throw new IllegalArgumentException("Step must be non-zero.");
        }
        if (j11 == Long.MIN_VALUE) {
            throw new IllegalArgumentException("Step must be greater than Long.MIN_VALUE to avoid overflow on negation.");
        }
        this.f34764a = j;
        if (j11 > 0) {
            if (j < j10) {
                long j12 = j10 % j11;
                long j13 = j % j11;
                long j14 = ((j12 < 0 ? j12 + j11 : j12) - (j13 < 0 ? j13 + j11 : j13)) % j11;
                j10 -= j14 < 0 ? j14 + j11 : j14;
            }
        } else {
            if (j11 >= 0) {
                throw new IllegalArgumentException("Step is zero.");
            }
            if (j > j10) {
                long j15 = -j11;
                long j16 = j % j15;
                long j17 = j10 % j15;
                long j18 = ((j16 < 0 ? j16 + j15 : j16) - (j17 < 0 ? j17 + j15 : j17)) % j15;
                j10 += j18 < 0 ? j18 + j15 : j18;
            }
        }
        this.f34765b = j10;
        this.f34766c = j11;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof g)) {
            return false;
        }
        if (isEmpty() && ((g) obj).isEmpty()) {
            return true;
        }
        g gVar = (g) obj;
        return this.f34764a == gVar.f34764a && this.f34765b == gVar.f34765b && this.f34766c == gVar.f34766c;
    }

    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        long j = 31;
        long j10 = this.f34764a;
        long j11 = this.f34765b;
        long j12 = (((j10 ^ (j10 >>> 32)) * j) + (j11 ^ (j11 >>> 32))) * j;
        long j13 = this.f34766c;
        return (int) (j12 + (j13 ^ (j13 >>> 32)));
    }

    public boolean isEmpty() {
        long j = this.f34766c;
        long j10 = this.f34765b;
        long j11 = this.f34764a;
        if (j > 0) {
            return j11 > j10;
        }
        return j11 < j10;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new h(this.f34764a, this.f34765b, this.f34766c);
    }

    public String toString() {
        StringBuilder sb2;
        long j = this.f34765b;
        long j10 = this.f34764a;
        long j11 = this.f34766c;
        if (j11 > 0) {
            sb2 = new StringBuilder();
            sb2.append(j10);
            sb2.append("..");
            sb2.append(j);
            sb2.append(" step ");
            sb2.append(j11);
        } else {
            sb2 = new StringBuilder();
            sb2.append(j10);
            sb2.append(" downTo ");
            sb2.append(j);
            sb2.append(" step ");
            sb2.append(-j11);
        }
        return sb2.toString();
    }
}
