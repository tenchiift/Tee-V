package vd;

import java.io.EOFException;
import java.io.IOException;
import java.util.zip.CRC32;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes3.dex */
public final class p implements i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte f35442a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c0 f35443b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Inflater f35444c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final q f35445d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CRC32 f35446e;

    public p(i0 i0Var) {
        c0 c0Var = new c0(i0Var);
        this.f35443b = c0Var;
        Inflater inflater = new Inflater(true);
        this.f35444c = inflater;
        this.f35445d = new q(c0Var, inflater);
        this.f35446e = new CRC32();
    }

    public static void a(String str, int i10, int i11) throws IOException {
        if (i11 == i10) {
            return;
        }
        StringBuilder sbF = androidx.appcompat.app.t.f(str, ": actual 0x");
        sbF.append(xc.n.O(8, b.d(i11)));
        sbF.append(" != expected 0x");
        sbF.append(xc.n.O(8, b.d(i10)));
        throw new IOException(sbF.toString());
    }

    public final void b(long j, e eVar, long j10) {
        d0 d0Var = eVar.f35399a;
        while (true) {
            int i10 = d0Var.f35394c;
            int i11 = d0Var.f35393b;
            if (j < i10 - i11) {
                break;
            }
            j -= (long) (i10 - i11);
            d0Var = d0Var.f35397f;
        }
        while (j10 > 0) {
            int i12 = (int) (((long) d0Var.f35393b) + j);
            int iMin = (int) Math.min(d0Var.f35394c - i12, j10);
            this.f35446e.update(d0Var.f35392a, i12, iMin);
            j10 -= (long) iMin;
            d0Var = d0Var.f35397f;
            j = 0;
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f35445d.close();
    }

    @Override // vd.i0
    public final long read(e eVar, long j) throws IOException {
        p pVar = this;
        if (j < 0) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.g(j, "byteCount < 0: ").toString());
        }
        if (j == 0) {
            return 0L;
        }
        byte b10 = pVar.f35442a;
        CRC32 crc32 = pVar.f35446e;
        c0 c0Var = pVar.f35443b;
        if (b10 == 0) {
            c0Var.require(10L);
            e eVar2 = c0Var.f35389b;
            byte bI = eVar2.i(3L);
            boolean z10 = ((bI >> 1) & 1) == 1;
            if (z10) {
                pVar.b(0L, c0Var.f35389b, 10L);
            }
            a("ID1ID2", 8075, c0Var.readShort());
            c0Var.skip(8L);
            if (((bI >> 2) & 1) == 1) {
                c0Var.require(2L);
                if (z10) {
                    b(0L, c0Var.f35389b, 2L);
                }
                long shortLe = eVar2.readShortLe() & 65535;
                c0Var.require(shortLe);
                if (z10) {
                    b(0L, c0Var.f35389b, shortLe);
                }
                c0Var.skip(shortLe);
            }
            if (((bI >> 3) & 1) == 1) {
                long jIndexOf = c0Var.indexOf((byte) 0, 0L, Long.MAX_VALUE);
                if (jIndexOf == -1) {
                    throw new EOFException();
                }
                if (z10) {
                    b(0L, c0Var.f35389b, jIndexOf + 1);
                }
                c0Var.skip(jIndexOf + 1);
            }
            if (((bI >> 4) & 1) == 1) {
                long jIndexOf2 = c0Var.indexOf((byte) 0, 0L, Long.MAX_VALUE);
                if (jIndexOf2 == -1) {
                    throw new EOFException();
                }
                if (z10) {
                    pVar = this;
                    pVar.b(0L, c0Var.f35389b, jIndexOf2 + 1);
                } else {
                    pVar = this;
                }
                c0Var.skip(jIndexOf2 + 1);
            } else {
                pVar = this;
            }
            if (z10) {
                a("FHCRC", c0Var.readShortLe(), (short) crc32.getValue());
                crc32.reset();
            }
            pVar.f35442a = (byte) 1;
        }
        if (pVar.f35442a == 1) {
            long j10 = eVar.f35400b;
            long j11 = pVar.f35445d.read(eVar, j);
            if (j11 != -1) {
                pVar.b(j10, eVar, j11);
                return j11;
            }
            pVar.f35442a = (byte) 2;
        }
        if (pVar.f35442a == 2) {
            a("CRC", c0Var.readIntLe(), (int) crc32.getValue());
            a("ISIZE", c0Var.readIntLe(), (int) pVar.f35444c.getBytesWritten());
            pVar.f35442a = (byte) 3;
            if (!c0Var.exhausted()) {
                throw new IOException("gzip finished without exhausting source");
            }
        }
        return -1L;
    }

    @Override // vd.i0
    public final j0 timeout() {
        return this.f35443b.f35388a.timeout();
    }
}
