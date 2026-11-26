package le;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class n extends h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m.a f27823c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte f27824d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte f27825e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f27826f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final byte[] f27827g;

    public n(byte b10, byte b11, int i10, byte[] bArr) {
        this.f27824d = b10;
        m.a aVar = m.a.SHA1;
        this.f27823c = (m.a) m.f27813k.get(Byte.valueOf(b10));
        this.f27825e = b11;
        this.f27826f = i10;
        this.f27827g = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeByte(this.f27824d);
        dataOutputStream.writeByte(this.f27825e);
        dataOutputStream.writeShort(this.f27826f);
        byte[] bArr = this.f27827g;
        dataOutputStream.writeByte(bArr.length);
        dataOutputStream.write(bArr);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f27823c);
        sb2.append(' ');
        sb2.append((int) this.f27825e);
        sb2.append(' ');
        sb2.append(this.f27826f);
        sb2.append(' ');
        byte[] bArr = this.f27827g;
        sb2.append(bArr.length == 0 ? aw.ky : new BigInteger(1, bArr).toString(16).toUpperCase(Locale.ROOT));
        return sb2.toString();
    }
}
