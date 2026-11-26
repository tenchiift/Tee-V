package de;

import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.io.Serializable;
import java.net.IDN;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import ne.e;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class a extends e implements Serializable, Comparable {
    public static final a j = new a(".", true);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final boolean f21808k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f21809a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f21810b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public transient byte[] f21811c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public transient String f21812d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient be.b[] f21813e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public transient be.b[] f21814f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public transient int f21815g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f21816h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public transient String f21817i;

    static {
        new a("in-addr.arpa", true);
        new a("ip6.arpa", true);
        f21808k = true;
    }

    public a(String str, boolean z10) {
        boolean zIsEmpty = str.isEmpty();
        a aVar = j;
        if (zIsEmpty) {
            this.f21810b = aVar.f21810b;
        } else {
            int length = str.length();
            int i10 = length - 1;
            if (length >= 2 && str.charAt(i10) == '.') {
                str = str.subSequence(0, i10).toString();
            }
            if (z10) {
                this.f21810b = str;
            } else {
                this.f21810b = aVar.f21809a.equals(str) ? aVar.f21809a : IDN.toASCII(str);
            }
        }
        String lowerCase = this.f21810b.toLowerCase(Locale.US);
        this.f21809a = lowerCase;
        if (f21808k) {
            u();
            if (this.f21811c.length > 255) {
                throw new b.a(lowerCase, this.f21811c);
            }
        }
    }

    public a(be.b[] bVarArr, boolean z10) {
        this.f21814f = bVarArr;
        this.f21813e = new be.b[bVarArr.length];
        int length = 0;
        for (int i10 = 0; i10 < bVarArr.length; i10++) {
            length += bVarArr[i10].length() + 1;
            this.f21813e[i10] = bVarArr[i10].k();
        }
        this.f21810b = q(bVarArr, length);
        String strQ = q(this.f21813e, length);
        this.f21809a = strQ;
        if (z10 && f21808k) {
            u();
            if (this.f21811c.length > 255) {
                throw new b.a(strQ, this.f21811c);
            }
        }
    }

    public static a a(a aVar, a aVar2) {
        aVar.v();
        aVar2.v();
        int length = aVar.f21814f.length;
        be.b[] bVarArr = aVar2.f21814f;
        be.b[] bVarArr2 = new be.b[length + bVarArr.length];
        System.arraycopy(bVarArr, 0, bVarArr2, 0, bVarArr.length);
        be.b[] bVarArr3 = aVar.f21814f;
        System.arraycopy(bVarArr3, 0, bVarArr2, aVar2.f21814f.length, bVarArr3.length);
        return new a(bVarArr2, true);
    }

    public static a b(String str) {
        return new a(str, false);
    }

    public static be.b[] l(String str) {
        String[] strArrSplit = str.split("[.。．｡]", 128);
        for (int i10 = 0; i10 < strArrSplit.length / 2; i10++) {
            String str2 = strArrSplit[i10];
            int length = (strArrSplit.length - i10) - 1;
            strArrSplit[i10] = strArrSplit[length];
            strArrSplit[length] = str2;
        }
        try {
            be.b bVar = be.b.f4662e;
            be.b[] bVarArr = new be.b[strArrSplit.length];
            for (int i11 = 0; i11 < strArrSplit.length; i11++) {
                bVarArr[i11] = be.b.l(strArrSplit[i11]);
            }
            return bVarArr;
        } catch (be.b.a e10) {
            throw new b.C0216b(str, e10.f4668a);
        }
    }

    public static String q(be.b[] bVarArr, int i10) {
        StringBuilder sb2 = new StringBuilder(i10);
        for (int length = bVarArr.length - 1; length >= 0; length--) {
            sb2.append((CharSequence) bVarArr[length]);
            sb2.append('.');
        }
        sb2.setLength(sb2.length() - 1);
        return sb2.toString();
    }

    public static a r(DataInputStream dataInputStream, byte[] bArr) throws IOException {
        int unsignedByte = dataInputStream.readUnsignedByte();
        if ((unsignedByte & 192) == 192) {
            int unsignedByte2 = dataInputStream.readUnsignedByte() + ((unsignedByte & 63) << 8);
            HashSet hashSet = new HashSet();
            hashSet.add(Integer.valueOf(unsignedByte2));
            return s(bArr, unsignedByte2, hashSet);
        }
        if (unsignedByte == 0) {
            return j;
        }
        byte[] bArr2 = new byte[unsignedByte];
        dataInputStream.readFully(bArr2);
        return a(new a(new String(bArr2, StandardCharsets.US_ASCII), true), r(dataInputStream, bArr));
    }

    public static a s(byte[] bArr, int i10, HashSet<Integer> hashSet) throws IllegalStateException {
        int i11 = bArr[i10];
        int i12 = i11 & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if ((i11 & 192) != 192) {
            if (i12 == 0) {
                return j;
            }
            int i13 = i10 + 1;
            return a(new a(new String(bArr, i13, i12, StandardCharsets.US_ASCII), true), s(bArr, i13 + i12, hashSet));
        }
        int i14 = ((i11 & 63) << 8) + (bArr[i10 + 1] & SnappyFramed.STREAM_IDENTIFIER_FLAG);
        if (hashSet.contains(Integer.valueOf(i14))) {
            throw new IllegalStateException("Cyclic offsets detected.");
        }
        hashSet.add(Integer.valueOf(i14));
        return s(bArr, i14, hashSet);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f21809a.compareTo(((a) obj).f21809a);
    }

    public final boolean equals(Object obj) {
        if (obj == null || !(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        u();
        aVar.u();
        return Arrays.equals(this.f21811c, aVar.f21811c);
    }

    public final int hashCode() {
        if (this.f21815g == 0 && !p()) {
            u();
            this.f21815g = Arrays.hashCode(this.f21811c);
        }
        return this.f21815g;
    }

    public final int k() {
        v();
        return this.f21813e.length;
    }

    public final boolean m(a aVar) {
        v();
        aVar.v();
        if (this.f21813e.length < aVar.f21813e.length) {
            return false;
        }
        int i10 = 0;
        while (true) {
            be.b[] bVarArr = aVar.f21813e;
            if (i10 >= bVarArr.length) {
                return true;
            }
            if (!this.f21813e[i10].equals(bVarArr[i10])) {
                return false;
            }
            i10++;
        }
    }

    public final boolean p() {
        String str = this.f21809a;
        return str.isEmpty() || str.equals(".");
    }

    @Override // java.lang.CharSequence
    public final String toString() {
        if (this.f21817i == null) {
            v();
            if (this.f21813e.length == 0) {
                return ".";
            }
            StringBuilder sb2 = new StringBuilder();
            for (int length = this.f21813e.length - 1; length >= 0; length--) {
                sb2.append(this.f21813e[length].toString());
                if (length != 0) {
                    sb2.append('.');
                }
            }
            this.f21817i = sb2.toString();
        }
        return this.f21817i;
    }

    public final void u() {
        if (this.f21811c != null) {
            return;
        }
        v();
        be.b[] bVarArr = this.f21813e;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(64);
        int length = bVarArr.length;
        while (true) {
            length--;
            if (length < 0) {
                byteArrayOutputStream.write(0);
                this.f21811c = byteArrayOutputStream.toByteArray();
                return;
            }
            be.b bVar = bVarArr[length];
            if (bVar.f4667d == null) {
                bVar.f4667d = bVar.f4664a.getBytes(StandardCharsets.US_ASCII);
            }
            byteArrayOutputStream.write(bVar.f4667d.length);
            byte[] bArr = bVar.f4667d;
            byteArrayOutputStream.write(bArr, 0, bArr.length);
        }
    }

    public final void v() {
        if (this.f21813e == null || this.f21814f == null) {
            if (!p()) {
                this.f21813e = l(this.f21809a);
                this.f21814f = l(this.f21810b);
            } else {
                be.b[] bVarArr = new be.b[0];
                this.f21813e = bVarArr;
                this.f21814f = bVarArr;
            }
        }
    }

    public final int x() {
        if (this.f21816h < 0) {
            if (p()) {
                this.f21816h = 1;
            } else {
                this.f21816h = this.f21809a.length() + 2;
            }
        }
        return this.f21816h;
    }

    public final a y(int i10) {
        v();
        be.b[] bVarArr = this.f21813e;
        if (i10 > bVarArr.length) {
            throw new IllegalArgumentException();
        }
        if (i10 == bVarArr.length) {
            return this;
        }
        return i10 == 0 ? j : new a((be.b[]) Arrays.copyOfRange(this.f21814f, 0, i10), false);
    }

    public final void z(DataOutputStream dataOutputStream) throws IOException {
        u();
        dataOutputStream.write(this.f21811c);
    }
}
