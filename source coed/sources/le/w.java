package le;

import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class w extends t implements Comparable {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f27883d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f27884e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f27885f;

    public w(int i10, int i11, int i12, de.a aVar) {
        super(aVar);
        this.f27883d = i10;
        this.f27884e = i11;
        this.f27885f = i12;
    }

    @Override // le.t, le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeShort(this.f27883d);
        dataOutputStream.writeShort(this.f27884e);
        dataOutputStream.writeShort(this.f27885f);
        super.a(dataOutputStream);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        w wVar = (w) obj;
        int i10 = wVar.f27883d - this.f27883d;
        return i10 == 0 ? this.f27884e - wVar.f27884e : i10;
    }

    @Override // le.t
    public final String toString() {
        String strValueOf = String.valueOf(this.f27845c);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f27883d);
        sb2.append(" ");
        sb2.append(this.f27884e);
        sb2.append(" ");
        sb2.append(this.f27885f);
        return androidx.appcompat.app.q.c(sb2, " ", strValueOf, ".");
    }
}
