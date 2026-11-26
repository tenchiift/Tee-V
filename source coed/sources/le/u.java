package le;

import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Date;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.logging.Logger;
import le.h;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class u<D extends h> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final de.a f27846a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f27847b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f27848c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f27849d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f27850e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final D f27851f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public transient byte[] f27852g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient Integer f27853h;

    public enum a {
        IN(1),
        /* JADX INFO: Fake field, exist only in values array */
        CH(3),
        /* JADX INFO: Fake field, exist only in values array */
        HS(4),
        NONE(254),
        ANY(SnappyFramed.STREAM_IDENTIFIER_FLAG);


        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final HashMap<Integer, a> f27857e = new HashMap<>();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27859a;

        static {
            for (a aVar : values()) {
                f27857e.put(Integer.valueOf(aVar.f27859a), aVar);
            }
        }

        a(int i10) {
            this.f27859a = i10;
        }
    }

    public enum b {
        UNKNOWN(-1, null),
        A(1, le.a.class),
        NS(2, l.class),
        /* JADX INFO: Fake field, exist only in values array */
        MD(3, null),
        /* JADX INFO: Fake field, exist only in values array */
        MF(4, null),
        CNAME(5, c.class),
        SOA(6, v.class),
        /* JADX INFO: Fake field, exist only in values array */
        MB(7, null),
        /* JADX INFO: Fake field, exist only in values array */
        MG(8, null),
        /* JADX INFO: Fake field, exist only in values array */
        MR(9, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(10, null),
        /* JADX INFO: Fake field, exist only in values array */
        WKS(11, null),
        /* JADX INFO: Fake field, exist only in values array */
        PTR(12, r.class),
        /* JADX INFO: Fake field, exist only in values array */
        HINFO(13, null),
        /* JADX INFO: Fake field, exist only in values array */
        MINFO(14, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(15, k.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(16, y.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(17, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(18, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(19, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(20, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(21, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(22, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(23, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(24, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(25, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(26, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(27, null),
        AAAA(28, le.b.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(29, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(30, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(31, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(32, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(33, w.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(34, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(35, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(36, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(37, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(38, null),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(39, e.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(40, null),
        OPT(41, q.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(42, null),
        DS(43, g.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(44, null),
        /* JADX INFO: Fake field, exist only in values array */
        IPSECKEY(45, null),
        RRSIG(46, s.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(47, o.class),
        DNSKEY(48, f.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(49, null),
        NSEC3(50, m.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(51, n.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(52, x.class),
        /* JADX INFO: Fake field, exist only in values array */
        HIP(55, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(56, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(57, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(58, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(59, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(60, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(61, p.class),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(62, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(99, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(100, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(101, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(102, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(103, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(104, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(105, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(106, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(107, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(108, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(109, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(249, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(250, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(251, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(252, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILB(253, null),
        /* JADX INFO: Fake field, exist only in values array */
        MAILA(254, null),
        ANY(SnappyFramed.STREAM_IDENTIFIER_FLAG, null),
        /* JADX INFO: Fake field, exist only in values array */
        URI(256, null),
        /* JADX INFO: Fake field, exist only in values array */
        CAA(257, null),
        /* JADX INFO: Fake field, exist only in values array */
        TA(32768, null),
        /* JADX INFO: Fake field, exist only in values array */
        DLV(32769, d.class);


        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public static final HashMap f27871o = new HashMap();

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final HashMap f27872p = new HashMap();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27874a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Class<?> f27875b;

        static {
            for (b bVar : values()) {
                f27871o.put(Integer.valueOf(bVar.f27874a), bVar);
                Class<?> cls = bVar.f27875b;
                if (cls != null) {
                    f27872p.put(cls, bVar);
                }
            }
        }

        b() {
            throw null;
        }

        b(int i10, Class cls) {
            this.f27874a = i10;
            this.f27875b = cls;
        }

        public static b a(int i10) {
            b bVar = (b) f27871o.get(Integer.valueOf(i10));
            return bVar == null ? UNKNOWN : bVar;
        }
    }

    public u(de.a aVar, b bVar, int i10, long j, D d10) {
        this(aVar, bVar, a.NONE, i10, j, d10);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public u(de.a aVar, b bVar, a aVar2, int i10, long j, h hVar) {
        this.f27846a = aVar;
        this.f27847b = bVar;
        this.f27848c = aVar2;
        this.f27849d = i10;
        this.f27850e = j;
        this.f27851f = hVar;
    }

    public static void b(AbstractCollection abstractCollection, Class cls, Collection collection) {
        Iterator it = collection.iterator();
        while (it.hasNext()) {
            u uVarC = ((u) it.next()).c(cls);
            if (uVarC != null) {
                abstractCollection.add(uVarC);
            }
        }
    }

    public static u<h> e(DataInputStream dataInputStream, byte[] bArr) throws IOException {
        h aVar;
        h lVar;
        h vVar;
        List list;
        de.a aVarR = de.a.r(dataInputStream, bArr);
        b bVarA = b.a(dataInputStream.readUnsignedShort());
        int unsignedShort = dataInputStream.readUnsignedShort();
        a aVar2 = a.f27857e.get(Integer.valueOf(unsignedShort & 32767));
        long unsignedShort2 = (((long) dataInputStream.readUnsignedShort()) << 16) + ((long) dataInputStream.readUnsignedShort());
        int unsignedShort3 = dataInputStream.readUnsignedShort();
        int iOrdinal = bVarA.ordinal();
        if (iOrdinal != 1) {
            if (iOrdinal == 2) {
                lVar = new l(de.a.r(dataInputStream, bArr));
            } else if (iOrdinal != 5) {
                if (iOrdinal == 6) {
                    vVar = new v(de.a.r(dataInputStream, bArr), de.a.r(dataInputStream, bArr), ((long) dataInputStream.readInt()) & 4294967295L, dataInputStream.readInt(), dataInputStream.readInt(), dataInputStream.readInt(), ((long) dataInputStream.readInt()) & 4294967295L);
                } else if (iOrdinal == 12) {
                    lVar = new r(de.a.r(dataInputStream, bArr));
                } else if (iOrdinal == 28) {
                    byte[] bArr2 = new byte[16];
                    dataInputStream.readFully(bArr2);
                    aVar = new le.b(bArr2);
                } else if (iOrdinal == 33) {
                    lVar = new w(dataInputStream.readUnsignedShort(), dataInputStream.readUnsignedShort(), dataInputStream.readUnsignedShort(), de.a.r(dataInputStream, bArr));
                } else if (iOrdinal == 39) {
                    lVar = new e(de.a.r(dataInputStream, bArr));
                } else if (iOrdinal == 41) {
                    if (unsignedShort3 == 0) {
                        list = Collections.EMPTY_LIST;
                    } else {
                        ArrayList arrayList = new ArrayList(4);
                        while (unsignedShort3 > 0) {
                            int unsignedShort4 = dataInputStream.readUnsignedShort();
                            int unsignedShort5 = dataInputStream.readUnsignedShort();
                            byte[] bArr3 = new byte[unsignedShort5];
                            dataInputStream.read(bArr3);
                            ie.a.b bVar = (ie.a.b) ie.a.b.f24566d.get(Integer.valueOf(unsignedShort4));
                            if (bVar == null) {
                                bVar = ie.a.b.UNKNOWN;
                            }
                            arrayList.add(bVar.ordinal() != 1 ? new ie.d(unsignedShort4, bArr3) : new ie.c(bArr3));
                            unsignedShort3 -= unsignedShort5 + 4;
                        }
                        list = arrayList;
                    }
                    lVar = new q(list);
                } else if (iOrdinal == 43) {
                    i.a aVarC = i.c(dataInputStream, unsignedShort3);
                    lVar = new g(aVarC.f27806b, aVarC.f27807c, aVarC.f27805a, aVarC.f27808d);
                } else if (iOrdinal == 59) {
                    byte[] bArr4 = new byte[unsignedShort3];
                    dataInputStream.readFully(bArr4);
                    aVar = new p(bArr4);
                } else if (iOrdinal == 82) {
                    i.a aVarC2 = i.c(dataInputStream, unsignedShort3);
                    lVar = new d(aVarC2.f27806b, aVarC2.f27807c, aVarC2.f27805a, aVarC2.f27808d);
                } else if (iOrdinal == 15) {
                    vVar = new k(dataInputStream.readUnsignedShort(), de.a.r(dataInputStream, bArr));
                } else if (iOrdinal != 16) {
                    switch (iOrdinal) {
                        case 46:
                            b bVarA2 = b.a(dataInputStream.readUnsignedShort());
                            byte b10 = dataInputStream.readByte();
                            byte b11 = dataInputStream.readByte();
                            long j = ((long) dataInputStream.readInt()) & 4294967295L;
                            Date date = new Date((((long) dataInputStream.readInt()) & 4294967295L) * 1000);
                            Date date2 = new Date((((long) dataInputStream.readInt()) & 4294967295L) * 1000);
                            int unsignedShort6 = dataInputStream.readUnsignedShort();
                            de.a aVarR2 = de.a.r(dataInputStream, bArr);
                            int iX = (unsignedShort3 - aVarR2.x()) - 18;
                            byte[] bArr5 = new byte[iX];
                            if (dataInputStream.read(bArr5) != iX) {
                                throw new IOException();
                            }
                            lVar = new s(bVarA2, b10, b11, j, date, date2, unsignedShort6, aVarR2, bArr5);
                            break;
                            break;
                        case 47:
                            Logger logger = o.f27828f;
                            de.a aVarR3 = de.a.r(dataInputStream, bArr);
                            int iX2 = unsignedShort3 - aVarR3.x();
                            byte[] bArr6 = new byte[iX2];
                            if (dataInputStream.read(bArr6) != iX2) {
                                throw new IOException();
                            }
                            vVar = new o(aVarR3, o.d(bArr6));
                            break;
                            break;
                        case 48:
                            short s10 = dataInputStream.readShort();
                            byte b12 = dataInputStream.readByte();
                            byte b13 = dataInputStream.readByte();
                            byte[] bArr7 = new byte[unsignedShort3 - 4];
                            dataInputStream.readFully(bArr7);
                            aVar = new f(s10, b12, b13, bArr7);
                            break;
                        default:
                            switch (iOrdinal) {
                                case 50:
                                    HashMap map = m.f27813k;
                                    byte b14 = dataInputStream.readByte();
                                    byte b15 = dataInputStream.readByte();
                                    int unsignedShort7 = dataInputStream.readUnsignedShort();
                                    int unsignedByte = dataInputStream.readUnsignedByte();
                                    byte[] bArr8 = new byte[unsignedByte];
                                    if (dataInputStream.read(bArr8) != unsignedByte) {
                                        throw new IOException();
                                    }
                                    int unsignedByte2 = dataInputStream.readUnsignedByte();
                                    byte[] bArr9 = new byte[unsignedByte2];
                                    if (dataInputStream.read(bArr9) != unsignedByte2) {
                                        throw new IOException();
                                    }
                                    int i10 = unsignedShort3 - ((unsignedByte + 6) + unsignedByte2);
                                    byte[] bArr10 = new byte[i10];
                                    if (dataInputStream.read(bArr10) != i10) {
                                        throw new IOException();
                                    }
                                    lVar = new m(b14, b15, unsignedShort7, bArr8, bArr9, o.d(bArr10));
                                    break;
                                    break;
                                case 51:
                                    byte b16 = dataInputStream.readByte();
                                    byte b17 = dataInputStream.readByte();
                                    int unsignedShort8 = dataInputStream.readUnsignedShort();
                                    int unsignedByte3 = dataInputStream.readUnsignedByte();
                                    byte[] bArr11 = new byte[unsignedByte3];
                                    if (dataInputStream.read(bArr11) != unsignedByte3 && unsignedByte3 != 0) {
                                        throw new IOException();
                                    }
                                    aVar = new n(b16, b17, unsignedShort8, bArr11);
                                    break;
                                    break;
                                case 52:
                                    HashMap map2 = x.f27886g;
                                    byte b18 = dataInputStream.readByte();
                                    byte b19 = dataInputStream.readByte();
                                    byte b20 = dataInputStream.readByte();
                                    int i11 = unsignedShort3 - 3;
                                    byte[] bArr12 = new byte[i11];
                                    if (dataInputStream.read(bArr12) != i11) {
                                        throw new IOException();
                                    }
                                    aVar = new x(b18, b19, b20, bArr12);
                                    break;
                                    break;
                                default:
                                    lVar = new z(dataInputStream, unsignedShort3);
                                    break;
                            }
                            break;
                    }
                } else {
                    byte[] bArr13 = new byte[unsignedShort3];
                    dataInputStream.readFully(bArr13);
                    aVar = new y(bArr13);
                }
                lVar = vVar;
            } else {
                lVar = new c(de.a.r(dataInputStream, bArr));
            }
            return new u<>(aVarR, bVarA, aVar2, unsignedShort, unsignedShort2, lVar);
        }
        byte[] bArr14 = new byte[4];
        dataInputStream.readFully(bArr14);
        aVar = new le.a(bArr14);
        lVar = aVar;
        return new u<>(aVarR, bVarA, aVar2, unsignedShort, unsignedShort2, lVar);
    }

    public final <E extends h> u<E> a(Class<E> cls) {
        u<E> uVarC = c(cls);
        if (uVarC != null) {
            return uVarC;
        }
        throw new IllegalArgumentException(a9.a.e("The instance ", String.valueOf(this), " can not be cast to a Record with", String.valueOf(cls)));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final <E extends h> u<E> c(Class<E> cls) {
        if (this.f27847b.f27875b == cls) {
            return this;
        }
        return null;
    }

    public final boolean d(ce.b bVar) {
        b bVar2 = bVar.f5839b;
        if (bVar2 != this.f27847b && bVar2 != b.ANY) {
            return false;
        }
        a aVar = bVar.f5840c;
        return (aVar == this.f27848c || aVar == a.ANY) && bVar.f5838a.equals(this.f27846a);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof u)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        u uVar = (u) obj;
        return this.f27846a.equals(uVar.f27846a) && this.f27847b == uVar.f27847b && this.f27848c == uVar.f27848c && this.f27851f.equals(uVar.f27851f);
    }

    public final byte[] f() {
        if (this.f27852g == null) {
            int iX = this.f27846a.x() + 10;
            D d10 = this.f27851f;
            d10.b();
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(d10.f27796a.length + iX);
            try {
                g(new DataOutputStream(byteArrayOutputStream));
                this.f27852g = byteArrayOutputStream.toByteArray();
            } catch (IOException e10) {
                throw new AssertionError(e10);
            }
        }
        return (byte[]) this.f27852g.clone();
    }

    public final void g(DataOutputStream dataOutputStream) throws IOException {
        D d10 = this.f27851f;
        if (d10 == null) {
            throw new IllegalStateException("Empty Record has no byte representation");
        }
        DataOutputStream dataOutputStream2 = new DataOutputStream(dataOutputStream);
        this.f27846a.z(dataOutputStream2);
        dataOutputStream2.writeShort(this.f27847b.f27874a);
        dataOutputStream2.writeShort(this.f27849d);
        dataOutputStream2.writeInt((int) this.f27850e);
        d10.b();
        dataOutputStream2.writeShort(d10.f27796a.length);
        d10.b();
        dataOutputStream2.write(d10.f27796a);
    }

    public final int hashCode() {
        if (this.f27853h == null) {
            this.f27853h = Integer.valueOf(this.f27851f.hashCode() + ((this.f27848c.hashCode() + ((this.f27847b.hashCode() + ((this.f27846a.hashCode() + 37) * 37)) * 37)) * 37));
        }
        return this.f27853h.intValue();
    }

    public final String toString() {
        String str = this.f27846a.f21810b;
        String strValueOf = String.valueOf(this.f27848c);
        String strValueOf2 = String.valueOf(this.f27847b);
        String strValueOf3 = String.valueOf(this.f27851f);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        sb2.append(".\t");
        sb2.append(this.f27850e);
        sb2.append("\t");
        a0.f.d(sb2, strValueOf, "\t", strValueOf2, "\t");
        sb2.append(strValueOf3);
        return sb2.toString();
    }
}
