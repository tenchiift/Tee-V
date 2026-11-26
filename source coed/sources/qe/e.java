package qe;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class e extends m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final OutputStream f31686a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f31687b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m f31688c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final re.c f31689d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f31690e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f31691f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f31692g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f31693h = new byte[1];

    public e(OutputStream outputStream, p[] pVarArr, re.c cVar, a aVar) throws IOException {
        this.f31686a = outputStream;
        this.f31689d = cVar;
        h hVar = new h(outputStream);
        this.f31687b = hVar;
        this.f31688c = hVar;
        for (int length = pVarArr.length - 1; length >= 0; length--) {
            p pVar = pVarArr[length];
            m mVar = this.f31688c;
            r rVar = pVar.f31703a;
            this.f31688c = rVar.f31721d == 0 ? new x(mVar, aVar) : new s(mVar, rVar, aVar);
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byteArrayOutputStream.write(0);
        byteArrayOutputStream.write(pVarArr.length - 1);
        for (int i10 = 0; i10 < pVarArr.length; i10++) {
            pVarArr[i10].getClass();
            se.b.s(byteArrayOutputStream, 33L);
            byte[] bArr = pVarArr[i10].f31704b;
            se.b.s(byteArrayOutputStream, bArr.length);
            byteArrayOutputStream.write(bArr);
        }
        while ((byteArrayOutputStream.size() & 3) != 0) {
            byteArrayOutputStream.write(0);
        }
        byte[] byteArray = byteArrayOutputStream.toByteArray();
        int length2 = byteArray.length + 4;
        this.f31690e = length2;
        if (length2 > 1024) {
            throw new y();
        }
        byteArray[0] = (byte) (byteArray.length / 4);
        outputStream.write(byteArray);
        se.b.t(outputStream, byteArray);
        this.f31691f = (9223372036854775804L - ((long) length2)) - ((long) cVar.f32136a);
    }

    @Override // qe.m
    public final void a() throws IOException {
        this.f31688c.a();
        b();
        long j = this.f31687b.f31696b;
        while (true) {
            long j10 = 3 & j;
            OutputStream outputStream = this.f31686a;
            if (j10 == 0) {
                outputStream.write(this.f31689d.a());
                return;
            } else {
                outputStream.write(0);
                j++;
            }
        }
    }

    public final void b() throws IOException {
        long j = this.f31687b.f31696b;
        if (j < 0 || j > this.f31691f || this.f31692g < 0) {
            throw new b0("XZ Stream has grown too big");
        }
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public final void flush() throws IOException {
        this.f31688c.flush();
        b();
    }

    @Override // java.io.OutputStream
    public final void write(int i10) throws IOException {
        byte[] bArr = this.f31693h;
        bArr[0] = (byte) i10;
        write(bArr, 0, 1);
    }

    @Override // java.io.OutputStream
    public final void write(byte[] bArr, int i10, int i11) throws IOException {
        this.f31688c.write(bArr, i10, i11);
        this.f31689d.c(bArr, i10, i11);
        this.f31692g += (long) i11;
        b();
    }
}
