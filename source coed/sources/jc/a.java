package jc;

import dc.d;
import dc.k;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public final class a extends d implements Serializable {

    /* JADX INFO: Incorrect field signature: [TT; */
    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Enum[] f25639a;

    /* JADX WARN: Incorrect types in method signature: ([TT;)V */
    public a(Enum[] enumArr) {
        this.f25639a = enumArr;
    }

    @Override // dc.b, java.util.Collection, java.util.List
    public final boolean contains(Object obj) {
        if (!(obj instanceof Enum)) {
            return false;
        }
        Enum r10 = (Enum) obj;
        return ((Enum) k.x(r10.ordinal(), this.f25639a)) == r10;
    }

    @Override // dc.d, java.util.List
    public final Object get(int i10) {
        d.a aVar = d.Companion;
        Enum[] enumArr = this.f25639a;
        int length = enumArr.length;
        aVar.getClass();
        d.a.a(i10, length);
        return enumArr[i10];
    }

    @Override // dc.d, dc.b
    public final int getSize() {
        return this.f25639a.length;
    }

    @Override // dc.d, java.util.List
    public final int indexOf(Object obj) {
        if (!(obj instanceof Enum)) {
            return -1;
        }
        Enum r10 = (Enum) obj;
        int iOrdinal = r10.ordinal();
        if (((Enum) k.x(iOrdinal, this.f25639a)) == r10) {
            return iOrdinal;
        }
        return -1;
    }

    @Override // dc.d, java.util.List
    public final int lastIndexOf(Object obj) {
        if (!(obj instanceof Enum)) {
            return -1;
        }
        Enum r10 = (Enum) obj;
        int iOrdinal = r10.ordinal();
        if (((Enum) k.x(iOrdinal, this.f25639a)) == r10) {
            return iOrdinal;
        }
        return -1;
    }
}
