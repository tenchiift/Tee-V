package j$.time.zone;

import j$.time.x;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements Comparable, Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ int f24812e = 0;
    private static final long serialVersionUID = -6946044323557704546L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f24813a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j$.time.h f24814b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f24815c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final x f24816d;

    public b(long j, x xVar, x xVar2) {
        this.f24813a = j;
        this.f24814b = j$.time.h.G(j, 0, xVar);
        this.f24815c = xVar;
        this.f24816d = xVar2;
    }

    public b(j$.time.h hVar, x xVar, x xVar2) {
        hVar.getClass();
        this.f24813a = j$.com.android.tools.r8.a.s(hVar, xVar);
        this.f24814b = hVar;
        this.f24815c = xVar;
        this.f24816d = xVar2;
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new a((byte) 2, this);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return Long.compare(this.f24813a, ((b) obj).f24813a);
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof b) {
            b bVar = (b) obj;
            if (this.f24813a == bVar.f24813a && this.f24815c.equals(bVar.f24815c) && this.f24816d.equals(bVar.f24816d)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return (this.f24814b.hashCode() ^ this.f24815c.f24804b) ^ Integer.rotateLeft(this.f24816d.f24804b, 16);
    }

    public final boolean i() {
        return this.f24816d.f24804b > this.f24815c.f24804b;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Transition[");
        sb2.append(i() ? "Gap" : "Overlap");
        sb2.append(" at ");
        sb2.append(this.f24814b);
        sb2.append(this.f24815c);
        sb2.append(" to ");
        sb2.append(this.f24816d);
        sb2.append(']');
        return sb2.toString();
    }
}
