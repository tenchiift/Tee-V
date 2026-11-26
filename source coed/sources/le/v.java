package le;

import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class v extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final de.a f27876c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final de.a f27877d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f27878e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f27879f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f27880g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f27881h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f27882i;

    public v(de.a aVar, de.a aVar2, long j, int i10, int i11, int i12, long j10) {
        this.f27876c = aVar;
        this.f27877d = aVar2;
        this.f27878e = j;
        this.f27879f = i10;
        this.f27880g = i11;
        this.f27881h = i12;
        this.f27882i = j10;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        this.f27876c.z(dataOutputStream);
        this.f27877d.z(dataOutputStream);
        dataOutputStream.writeInt((int) this.f27878e);
        dataOutputStream.writeInt(this.f27879f);
        dataOutputStream.writeInt(this.f27880g);
        dataOutputStream.writeInt(this.f27881h);
        dataOutputStream.writeInt((int) this.f27882i);
    }

    public final String toString() {
        return ((CharSequence) this.f27876c) + ". " + ((CharSequence) this.f27877d) + ". " + this.f27878e + ' ' + this.f27879f + ' ' + this.f27880g + ' ' + this.f27881h + ' ' + this.f27882i;
    }
}
