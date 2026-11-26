package com.google.protobuf;

import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class u extends InputStream {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Iterator<ByteBuffer> f12563a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ByteBuffer f12564b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12565c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f12566d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12567e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f12568f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public byte[] f12569g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f12570h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f12571i;

    public u(Iterable<ByteBuffer> iterable) {
        this.f12563a = iterable.iterator();
        for (ByteBuffer byteBuffer : iterable) {
            this.f12565c++;
        }
        this.f12566d = -1;
        if (a()) {
            return;
        }
        this.f12564b = Internal.EMPTY_BYTE_BUFFER;
        this.f12566d = 0;
        this.f12567e = 0;
        this.f12571i = 0L;
    }

    public final boolean a() {
        this.f12566d++;
        Iterator<ByteBuffer> it = this.f12563a;
        if (!it.hasNext()) {
            return false;
        }
        ByteBuffer next = it.next();
        this.f12564b = next;
        this.f12567e = next.position();
        if (this.f12564b.hasArray()) {
            this.f12568f = true;
            this.f12569g = this.f12564b.array();
            this.f12570h = this.f12564b.arrayOffset();
        } else {
            this.f12568f = false;
            this.f12571i = x0.b(this.f12564b);
            this.f12569g = null;
        }
        return true;
    }

    public final void b(int i10) {
        int i11 = this.f12567e + i10;
        this.f12567e = i11;
        if (i11 == this.f12564b.limit()) {
            a();
        }
    }

    @Override // java.io.InputStream
    public final int read() throws IOException {
        if (this.f12566d == this.f12565c) {
            return -1;
        }
        if (this.f12568f) {
            int i10 = this.f12569g[this.f12567e + this.f12570h] & 255;
            b(1);
            return i10;
        }
        int iF = x0.f12606c.f(((long) this.f12567e) + this.f12571i) & 255;
        b(1);
        return iF;
    }

    @Override // java.io.InputStream
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        if (this.f12566d == this.f12565c) {
            return -1;
        }
        int iLimit = this.f12564b.limit();
        int i12 = this.f12567e;
        int i13 = iLimit - i12;
        if (i11 > i13) {
            i11 = i13;
        }
        if (this.f12568f) {
            System.arraycopy(this.f12569g, i12 + this.f12570h, bArr, i10, i11);
            b(i11);
            return i11;
        }
        int iPosition = this.f12564b.position();
        this.f12564b.position(this.f12567e);
        this.f12564b.get(bArr, i10, i11);
        this.f12564b.position(iPosition);
        b(i11);
        return i11;
    }
}
