package g3;

import ah.a1;
import ah.l5;
import android.graphics.Bitmap;
import cc.g;
import java.io.EOFException;
import java.io.IOException;
import m3.j;
import okhttp3.Headers;
import okhttp3.Response;
import vd.b0;
import vd.c0;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f23089a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f23090b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f23091c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f23092d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f23093e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Headers f23094f;

    public a(Response response) {
        l5 l5Var = new l5(this, 1);
        g gVar = g.f5586a;
        this.f23089a = cc.f.h(gVar, l5Var);
        this.f23090b = cc.f.h(gVar, new a1(this, 1));
        this.f23091c = response.sentRequestAtMillis();
        this.f23092d = response.receivedResponseAtMillis();
        this.f23093e = response.handshake() != null;
        this.f23094f = response.headers();
    }

    public a(c0 c0Var) throws EOFException {
        l5 l5Var = new l5(this, 1);
        g gVar = g.f5586a;
        this.f23089a = cc.f.h(gVar, l5Var);
        this.f23090b = cc.f.h(gVar, new a1(this, 1 == true ? 1 : 0));
        this.f23091c = Long.parseLong(c0Var.readUtf8LineStrict(Long.MAX_VALUE));
        this.f23092d = Long.parseLong(c0Var.readUtf8LineStrict(Long.MAX_VALUE));
        this.f23093e = Integer.parseInt(c0Var.readUtf8LineStrict(Long.MAX_VALUE)) > 0;
        int i10 = Integer.parseInt(c0Var.readUtf8LineStrict(Long.MAX_VALUE));
        Headers.Builder builder = new Headers.Builder();
        for (int i11 = 0; i11 < i10; i11++) {
            String utf8LineStrict = c0Var.readUtf8LineStrict(Long.MAX_VALUE);
            Bitmap.Config[] configArr = j.f28036a;
            int iG = n.G(utf8LineStrict, ':', 0, 6);
            if (iG == -1) {
                throw new IllegalArgumentException("Unexpected header: ".concat(utf8LineStrict).toString());
            }
            builder.addUnsafeNonAscii(n.l0(utf8LineStrict.substring(0, iG)).toString(), utf8LineStrict.substring(iG + 1));
        }
        this.f23094f = builder.build();
    }

    public final void a(b0 b0Var) throws IOException {
        b0Var.writeDecimalLong(this.f23091c);
        b0Var.writeByte(10);
        b0Var.writeDecimalLong(this.f23092d);
        b0Var.writeByte(10);
        b0Var.writeDecimalLong(this.f23093e ? 1L : 0L);
        b0Var.writeByte(10);
        Headers headers = this.f23094f;
        b0Var.writeDecimalLong(headers.size());
        b0Var.writeByte(10);
        int size = headers.size();
        for (int i10 = 0; i10 < size; i10++) {
            b0Var.writeUtf8(headers.name(i10));
            b0Var.writeUtf8(": ");
            b0Var.writeUtf8(headers.value(i10));
            b0Var.writeByte(10);
        }
    }
}
