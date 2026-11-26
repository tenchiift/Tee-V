package ae;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f545a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap f546b = new HashMap();

    public enum a {
        SHA1(1),
        SHA256(2),
        /* JADX INFO: Fake field, exist only in values array */
        GOST(3),
        SHA384(4);


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte f551a;

        a(int i10) {
            if (i10 < 0 || i10 > 255) {
                throw new IllegalArgumentException();
            }
            byte b10 = (byte) i10;
            this.f551a = b10;
            b.f546b.put(Byte.valueOf(b10), this);
        }
    }

    /* JADX INFO: renamed from: ae.b$b, reason: collision with other inner class name */
    public enum EnumC0005b {
        RSAMD5(1),
        /* JADX INFO: Fake field, exist only in values array */
        DH(2),
        DSA(3),
        RSASHA1(5),
        DSA_NSEC3_SHA1(6),
        RSASHA1_NSEC3_SHA1(7),
        RSASHA256(8),
        RSASHA512(10),
        ECC_GOST(12),
        ECDSAP256SHA256(13),
        ECDSAP384SHA384(14),
        /* JADX INFO: Fake field, exist only in values array */
        INDIRECT(252),
        /* JADX INFO: Fake field, exist only in values array */
        PRIVATEDNS(253),
        /* JADX INFO: Fake field, exist only in values array */
        PRIVATEOID(254);

        EnumC0005b(int i10) {
            if (i10 < 0 || i10 > 255) {
                throw new IllegalArgumentException();
            }
            b.f545a.put(Byte.valueOf((byte) i10), this);
        }

        public static EnumC0005b a(byte b10) {
            return (EnumC0005b) b.f545a.get(Byte.valueOf(b10));
        }
    }
}
