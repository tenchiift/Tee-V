package le;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class m extends h {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final HashMap f27813k = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f27814c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte f27815d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte f27816e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f27817f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final byte[] f27818g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f27819h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final byte[] f27820i;
    public final ArrayList j;

    public enum a {
        /* JADX INFO: Fake field, exist only in values array */
        RESERVED(0),
        SHA1(1);

        a(int i10) {
            if (i10 < 0 || i10 > 255) {
                throw new IllegalArgumentException();
            }
            m.f27813k.put(Byte.valueOf((byte) i10), this);
        }
    }

    public m() {
        throw null;
    }

    public m(byte b10, byte b11, int i10, byte[] bArr, byte[] bArr2, ArrayList arrayList) {
        this.f27815d = b10;
        a aVar = a.SHA1;
        this.f27814c = (a) f27813k.get(Byte.valueOf(b10));
        this.f27816e = b11;
        this.f27817f = i10;
        this.f27818g = bArr;
        this.f27819h = bArr2;
        this.j = arrayList;
        this.f27820i = o.c(arrayList);
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeByte(this.f27815d);
        dataOutputStream.writeByte(this.f27816e);
        dataOutputStream.writeShort(this.f27817f);
        byte[] bArr = this.f27818g;
        dataOutputStream.writeByte(bArr.length);
        dataOutputStream.write(bArr);
        byte[] bArr2 = this.f27819h;
        dataOutputStream.writeByte(bArr2.length);
        dataOutputStream.write(bArr2);
        dataOutputStream.write(this.f27820i);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f27814c);
        sb2.append(' ');
        sb2.append((int) this.f27816e);
        sb2.append(' ');
        sb2.append(this.f27817f);
        sb2.append(' ');
        byte[] bArr = this.f27818g;
        sb2.append(bArr.length == 0 ? aw.ky : new BigInteger(1, bArr).toString(16).toUpperCase(Locale.ROOT));
        sb2.append(' ');
        sb2.append(ne.a.a(this.f27819h));
        ArrayList arrayList = this.j;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            sb2.append(' ');
            sb2.append((u.b) obj);
        }
        return sb2.toString();
    }
}
