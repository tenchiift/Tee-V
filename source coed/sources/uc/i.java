package uc;

/* JADX INFO: loaded from: classes3.dex */
public final class i extends g {
    static {
        new i(1L, 0L);
    }

    public i(long j, long j10) {
        super(j, j10, 1L);
    }

    @Override // uc.g
    public final boolean equals(Object obj) {
        if (!(obj instanceof i)) {
            return false;
        }
        if (isEmpty() && ((i) obj).isEmpty()) {
            return true;
        }
        i iVar = (i) obj;
        return this.f34764a == iVar.f34764a && this.f34765b == iVar.f34765b;
    }

    @Override // uc.g
    public final int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        long j = this.f34764a;
        long j10 = ((long) 31) * (j ^ (j >>> 32));
        long j11 = this.f34765b;
        return (int) (j10 + (j11 ^ (j11 >>> 32)));
    }

    @Override // uc.g
    public final boolean isEmpty() {
        return this.f34764a > this.f34765b;
    }

    @Override // uc.g
    public final String toString() {
        return this.f34764a + ".." + this.f34765b;
    }
}
