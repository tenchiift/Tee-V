package le;

import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class k extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27811c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final de.a f27812d;

    public k(int i10, de.a aVar) {
        this.f27811c = i10;
        this.f27812d = aVar;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeShort(this.f27811c);
        this.f27812d.z(dataOutputStream);
    }

    public final String toString() {
        return this.f27811c + " " + String.valueOf(this.f27812d) + ".";
    }
}
