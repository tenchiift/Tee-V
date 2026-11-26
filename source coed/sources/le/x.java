package le;

import java.io.DataOutputStream;
import java.io.IOException;
import java.math.BigInteger;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class x extends h {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final HashMap f27886g = new HashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final HashMap f27887h = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final HashMap f27888i = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte f27889c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte f27890d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte f27891e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f27892f;

    public enum a {
        /* JADX INFO: Fake field, exist only in values array */
        EF5("caConstraint"),
        /* JADX INFO: Fake field, exist only in values array */
        EF13("serviceCertificateConstraint"),
        /* JADX INFO: Fake field, exist only in values array */
        EF21("trustAnchorAssertion"),
        /* JADX INFO: Fake field, exist only in values array */
        EF29("domainIssuedCertificate");

        a(String str) {
            x.f27886g.put(Byte.valueOf(b), this);
        }
    }

    public enum b {
        /* JADX INFO: Fake field, exist only in values array */
        EF5("noHash"),
        /* JADX INFO: Fake field, exist only in values array */
        EF13("sha256"),
        /* JADX INFO: Fake field, exist only in values array */
        EF21("sha512");

        b(String str) {
            x.f27888i.put(Byte.valueOf(b), this);
        }
    }

    public enum c {
        /* JADX INFO: Fake field, exist only in values array */
        EF5("fullCertificate"),
        /* JADX INFO: Fake field, exist only in values array */
        EF13("subjectPublicKeyInfo");

        c(String str) {
            x.f27887h.put(Byte.valueOf(b), this);
        }
    }

    static {
        a.values();
        c.values();
        b.values();
    }

    public x(byte b10, byte b11, byte b12, byte[] bArr) {
        this.f27889c = b10;
        this.f27890d = b11;
        this.f27891e = b12;
        this.f27892f = bArr;
    }

    @Override // le.h
    public final void a(DataOutputStream dataOutputStream) throws IOException {
        dataOutputStream.writeByte(this.f27889c);
        dataOutputStream.writeByte(this.f27890d);
        dataOutputStream.writeByte(this.f27891e);
        dataOutputStream.write(this.f27892f);
    }

    public final String toString() {
        return ((int) this.f27889c) + ' ' + ((int) this.f27890d) + ' ' + ((int) this.f27891e) + ' ' + new BigInteger(1, this.f27892f).toString(16);
    }
}
