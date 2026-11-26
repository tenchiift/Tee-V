package le;

import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class t extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final de.a f27845c;

    public t(de.a aVar) {
        this.f27845c = aVar;
    }

    @Override // le.h
    public void a(DataOutputStream dataOutputStream) throws IOException {
        this.f27845c.z(dataOutputStream);
    }

    public String toString() {
        return String.valueOf(this.f27845c).concat(".");
    }
}
