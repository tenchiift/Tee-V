package le;

import j$.util.DesugarTimeZone;
import java.io.DataOutputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
public final class s extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u.b f27835c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ae.b.EnumC0005b f27836d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte f27837e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte f27838f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f27839g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Date f27840h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Date f27841i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final de.a f27842k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final byte[] f27843l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public transient String f27844m;

    public s(u.b bVar, byte b10, byte b11, long j, Date date, Date date2, int i10, de.a aVar, byte[] bArr) {
        this.f27835c = bVar;
        this.f27837e = b10;
        this.f27836d = ae.b.EnumC0005b.a(b10);
        this.f27838f = b11;
        this.f27839g = j;
        this.f27840h = date;
        this.f27841i = date2;
        this.j = i10;
        this.f27842k = aVar;
        this.f27843l = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        c(dataOutputStream);
        dataOutputStream.write(this.f27843l);
    }

    public final void c(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeShort(this.f27835c.f27874a);
        dataOutputStream.writeByte(this.f27837e);
        dataOutputStream.writeByte(this.f27838f);
        dataOutputStream.writeInt((int) this.f27839g);
        dataOutputStream.writeInt((int) (this.f27840h.getTime() / 1000));
        dataOutputStream.writeInt((int) (this.f27841i.getTime() / 1000));
        dataOutputStream.writeShort(this.j);
        this.f27842k.z(dataOutputStream);
    }

    public final String toString() {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyyMMddHHmmss");
        simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f27835c);
        sb2.append(' ');
        sb2.append(this.f27836d);
        sb2.append(' ');
        sb2.append((int) this.f27838f);
        sb2.append(' ');
        sb2.append(this.f27839g);
        sb2.append(' ');
        sb2.append(simpleDateFormat.format(this.f27840h));
        sb2.append(' ');
        sb2.append(simpleDateFormat.format(this.f27841i));
        sb2.append(' ');
        sb2.append(this.j);
        sb2.append(' ');
        sb2.append((CharSequence) this.f27842k);
        sb2.append(". ");
        if (this.f27844m == null) {
            this.f27844m = ne.b.a(this.f27843l);
        }
        sb2.append(this.f27844m);
        return sb2.toString();
    }
}
