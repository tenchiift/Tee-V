package ce;

import j$.util.DesugarCollections;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import le.h;
import le.q;
import le.u;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final Logger f5794w = Logger.getLogger(a.class.getName());

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f5795a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f5796b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f5797c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f5798d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f5799e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f5800f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f5801g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f5802h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5803i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List<ce.b> f5804k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final List<u<? extends h>> f5805l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final List<u<? extends h>> f5806m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final List<u<? extends h>> f5807n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f5808o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ie.a f5809p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final long f5810q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public byte[] f5811r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f5812s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f5813t;
    public a u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public transient Integer f5814v;

    /* JADX INFO: renamed from: ce.a$a, reason: collision with other inner class name */
    public static final class C0059a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f5815a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public b f5816b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public c f5817c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f5818d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f5819e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f5820f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f5821g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f5822h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f5823i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f5824k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public ArrayList f5825l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public ArrayList f5826m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public ArrayList f5827n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public ArrayList f5828o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public ie.a.C0250a f5829p;

        public final void a(StringBuilder sb2) {
            sb2.append('(');
            sb2.append(this.f5815a);
            sb2.append(' ');
            sb2.append(this.f5816b);
            sb2.append(' ');
            sb2.append(this.f5817c);
            sb2.append(' ');
            if (this.f5818d) {
                sb2.append("resp[qr=1]");
            } else {
                sb2.append("query[qr=0]");
            }
            if (this.f5819e) {
                sb2.append(" aa");
            }
            if (this.f5820f) {
                sb2.append(" tr");
            }
            if (this.f5821g) {
                sb2.append(" rd");
            }
            if (this.f5822h) {
                sb2.append(" ra");
            }
            if (this.f5823i) {
                sb2.append(" ad");
            }
            if (this.j) {
                sb2.append(" cd");
            }
            sb2.append(")\n");
            ArrayList arrayList = this.f5825l;
            int i10 = 0;
            if (arrayList != null) {
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayList.get(i11);
                    i11++;
                    sb2.append("[Q: ");
                    sb2.append((ce.b) obj);
                    sb2.append("]\n");
                }
            }
            ArrayList arrayList2 = this.f5826m;
            if (arrayList2 != null) {
                int size2 = arrayList2.size();
                int i12 = 0;
                while (i12 < size2) {
                    Object obj2 = arrayList2.get(i12);
                    i12++;
                    sb2.append("[A: ");
                    sb2.append((u) obj2);
                    sb2.append("]\n");
                }
            }
            ArrayList arrayList3 = this.f5827n;
            if (arrayList3 != null) {
                int size3 = arrayList3.size();
                int i13 = 0;
                while (i13 < size3) {
                    Object obj3 = arrayList3.get(i13);
                    i13++;
                    sb2.append("[N: ");
                    sb2.append((u) obj3);
                    sb2.append("]\n");
                }
            }
            ArrayList arrayList4 = this.f5828o;
            if (arrayList4 != null) {
                int size4 = arrayList4.size();
                while (i10 < size4) {
                    Object obj4 = arrayList4.get(i10);
                    i10++;
                    u uVar = (u) obj4;
                    sb2.append("[X: ");
                    ie.a aVar = uVar.f27847b != u.b.OPT ? null : new ie.a((u<q>) uVar);
                    if (aVar != null) {
                        sb2.append(aVar.toString());
                    } else {
                        sb2.append(uVar);
                    }
                    sb2.append("]\n");
                }
            }
            if (sb2.charAt(sb2.length() - 1) == '\n') {
                sb2.setLength(sb2.length() - 1);
            }
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("Builder of DnsMessage");
            a(sb2);
            return sb2.toString();
        }
    }

    public enum b {
        QUERY,
        /* JADX INFO: Fake field, exist only in values array */
        INVERSE_QUERY,
        /* JADX INFO: Fake field, exist only in values array */
        STATUS,
        /* JADX INFO: Fake field, exist only in values array */
        UNASSIGNED3,
        /* JADX INFO: Fake field, exist only in values array */
        NOTIFY,
        /* JADX INFO: Fake field, exist only in values array */
        UPDATE;


        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b[] f5831c = new b[values().length];

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte f5833a = (byte) ordinal();

        static {
            for (b bVar : values()) {
                b[] bVarArr = f5831c;
                byte b10 = bVar.f5833a;
                if (bVarArr[b10] != null) {
                    throw new IllegalStateException();
                }
                bVarArr[b10] = bVar;
            }
        }

        b() {
        }
    }

    public enum c {
        NO_ERROR(0),
        /* JADX INFO: Fake field, exist only in values array */
        FORMAT_ERR(1),
        /* JADX INFO: Fake field, exist only in values array */
        SERVER_FAIL(2),
        /* JADX INFO: Fake field, exist only in values array */
        NX_DOMAIN(3),
        /* JADX INFO: Fake field, exist only in values array */
        NO_IMP(4),
        /* JADX INFO: Fake field, exist only in values array */
        REFUSED(5),
        /* JADX INFO: Fake field, exist only in values array */
        YXDOMAIN(6),
        /* JADX INFO: Fake field, exist only in values array */
        YXRRSET(7),
        /* JADX INFO: Fake field, exist only in values array */
        NXRRSET(8),
        /* JADX INFO: Fake field, exist only in values array */
        NOT_AUTH(9),
        /* JADX INFO: Fake field, exist only in values array */
        NOT_ZONE(10),
        /* JADX INFO: Fake field, exist only in values array */
        BADVERS_BADSIG(16),
        /* JADX INFO: Fake field, exist only in values array */
        BADKEY(17),
        /* JADX INFO: Fake field, exist only in values array */
        BADTIME(18),
        /* JADX INFO: Fake field, exist only in values array */
        BADMODE(19),
        /* JADX INFO: Fake field, exist only in values array */
        BADNAME(20),
        /* JADX INFO: Fake field, exist only in values array */
        BADALG(21),
        /* JADX INFO: Fake field, exist only in values array */
        BADTRUNC(22),
        /* JADX INFO: Fake field, exist only in values array */
        BADCOOKIE(23);


        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final HashMap f5835c = new HashMap(values().length);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte f5837a;

        static {
            for (c cVar : values()) {
                f5835c.put(Integer.valueOf(cVar.f5837a), cVar);
            }
        }

        c(int i10) {
            this.f5837a = (byte) i10;
        }
    }

    public a(C0059a c0059a) {
        this.f5813t = -1L;
        this.f5795a = c0059a.f5815a;
        this.f5796b = c0059a.f5816b;
        this.f5797c = c0059a.f5817c;
        this.f5810q = c0059a.f5824k;
        this.f5798d = c0059a.f5818d;
        this.f5799e = c0059a.f5819e;
        this.f5800f = c0059a.f5820f;
        this.f5801g = c0059a.f5821g;
        this.f5802h = c0059a.f5822h;
        this.f5803i = c0059a.f5823i;
        this.j = c0059a.j;
        if (c0059a.f5825l == null) {
            this.f5804k = Collections.EMPTY_LIST;
        } else {
            ArrayList arrayList = new ArrayList(c0059a.f5825l.size());
            arrayList.addAll(c0059a.f5825l);
            this.f5804k = DesugarCollections.unmodifiableList(arrayList);
        }
        if (c0059a.f5826m == null) {
            this.f5805l = Collections.EMPTY_LIST;
        } else {
            ArrayList arrayList2 = new ArrayList(c0059a.f5826m.size());
            arrayList2.addAll(c0059a.f5826m);
            this.f5805l = DesugarCollections.unmodifiableList(arrayList2);
        }
        if (c0059a.f5827n == null) {
            this.f5806m = Collections.EMPTY_LIST;
        } else {
            ArrayList arrayList3 = new ArrayList(c0059a.f5827n.size());
            arrayList3.addAll(c0059a.f5827n);
            this.f5806m = DesugarCollections.unmodifiableList(arrayList3);
        }
        ArrayList arrayList4 = c0059a.f5828o;
        int i10 = 0;
        if (arrayList4 == null && c0059a.f5829p == null) {
            this.f5807n = Collections.EMPTY_LIST;
        } else {
            int size = arrayList4 != null ? arrayList4.size() : 0;
            ArrayList arrayList5 = new ArrayList(c0059a.f5829p != null ? size + 1 : size);
            ArrayList arrayList6 = c0059a.f5828o;
            if (arrayList6 != null) {
                arrayList5.addAll(arrayList6);
            }
            ie.a.C0250a c0250a = c0059a.f5829p;
            if (c0250a != null) {
                ie.a aVar = new ie.a(c0250a);
                this.f5809p = aVar;
                if (aVar.f24560f == null) {
                    long j = 0;
                    aVar.f24560f = new u<>(de.a.j, u.b.OPT, aVar.f24555a, ((long) aVar.f24557c) | j | j, new q(aVar.f24558d));
                }
                arrayList5.add(aVar.f24560f);
            }
            this.f5807n = DesugarCollections.unmodifiableList(arrayList5);
        }
        List<u<? extends h>> list = this.f5807n;
        while (true) {
            if (i10 >= list.size()) {
                i10 = -1;
                break;
            } else if (list.get(i10).f27847b == u.b.OPT) {
                break;
            } else {
                i10++;
            }
        }
        this.f5808o = i10;
        if (i10 != -1) {
            do {
                i10++;
                if (i10 >= this.f5807n.size()) {
                    return;
                }
            } while (this.f5807n.get(i10).f27847b != u.b.OPT);
            throw new IllegalArgumentException("There must be only one OPT pseudo RR in the additional section");
        }
    }

    public a(a aVar) {
        this.f5813t = -1L;
        this.f5795a = 0;
        this.f5798d = aVar.f5798d;
        this.f5796b = aVar.f5796b;
        this.f5799e = aVar.f5799e;
        this.f5800f = aVar.f5800f;
        this.f5801g = aVar.f5801g;
        this.f5802h = aVar.f5802h;
        this.f5803i = aVar.f5803i;
        this.j = aVar.j;
        this.f5797c = aVar.f5797c;
        this.f5810q = aVar.f5810q;
        this.f5804k = aVar.f5804k;
        this.f5805l = aVar.f5805l;
        this.f5806m = aVar.f5806m;
        this.f5807n = aVar.f5807n;
        this.f5808o = aVar.f5808o;
    }

    public a(byte[] bArr) throws IOException {
        this.f5813t = -1L;
        DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(bArr));
        this.f5795a = dataInputStream.readUnsignedShort();
        int unsignedShort = dataInputStream.readUnsignedShort();
        int i10 = 0;
        this.f5798d = ((unsignedShort >> 15) & 1) == 1;
        int i11 = (unsignedShort >> 11) & 15;
        b bVar = b.QUERY;
        if (i11 < 0 || i11 > 15) {
            throw new IllegalArgumentException();
        }
        b[] bVarArr = b.f5831c;
        this.f5796b = i11 >= bVarArr.length ? null : bVarArr[i11];
        this.f5799e = ((unsignedShort >> 10) & 1) == 1;
        this.f5800f = ((unsignedShort >> 9) & 1) == 1;
        this.f5801g = ((unsignedShort >> 8) & 1) == 1;
        this.f5802h = ((unsignedShort >> 7) & 1) == 1;
        this.f5803i = ((unsignedShort >> 5) & 1) == 1;
        this.j = ((unsignedShort >> 4) & 1) == 1;
        int i12 = unsignedShort & 15;
        c cVar = c.NO_ERROR;
        if (i12 < 0 || i12 > 65535) {
            throw new IllegalArgumentException();
        }
        this.f5797c = (c) c.f5835c.get(Integer.valueOf(i12));
        this.f5810q = System.currentTimeMillis();
        int unsignedShort2 = dataInputStream.readUnsignedShort();
        int unsignedShort3 = dataInputStream.readUnsignedShort();
        int unsignedShort4 = dataInputStream.readUnsignedShort();
        int unsignedShort5 = dataInputStream.readUnsignedShort();
        this.f5804k = new ArrayList(unsignedShort2);
        for (int i13 = 0; i13 < unsignedShort2; i13++) {
            this.f5804k.add(new ce.b(dataInputStream, bArr));
        }
        this.f5805l = new ArrayList(unsignedShort3);
        for (int i14 = 0; i14 < unsignedShort3; i14++) {
            this.f5805l.add(u.e(dataInputStream, bArr));
        }
        this.f5806m = new ArrayList(unsignedShort4);
        for (int i15 = 0; i15 < unsignedShort4; i15++) {
            this.f5806m.add(u.e(dataInputStream, bArr));
        }
        this.f5807n = new ArrayList(unsignedShort5);
        for (int i16 = 0; i16 < unsignedShort5; i16++) {
            this.f5807n.add(u.e(dataInputStream, bArr));
        }
        List<u<? extends h>> list = this.f5807n;
        while (i10 < list.size()) {
            if (list.get(i10).f27847b == u.b.OPT) {
                this.f5808o = i10;
            }
            i10++;
        }
        i10 = -1;
        this.f5808o = i10;
    }

    public final C0059a a() {
        C0059a c0059a = new C0059a();
        c0059a.f5816b = b.QUERY;
        c cVar = c.NO_ERROR;
        c0059a.f5815a = this.f5795a;
        c0059a.f5816b = this.f5796b;
        c0059a.f5817c = this.f5797c;
        c0059a.f5818d = this.f5798d;
        c0059a.f5819e = this.f5799e;
        c0059a.f5820f = this.f5800f;
        c0059a.f5821g = this.f5801g;
        c0059a.f5822h = this.f5802h;
        c0059a.f5823i = this.f5803i;
        c0059a.j = this.j;
        c0059a.f5824k = this.f5810q;
        List<ce.b> list = this.f5804k;
        ArrayList arrayList = new ArrayList(list.size());
        c0059a.f5825l = arrayList;
        arrayList.addAll(list);
        List<u<? extends h>> list2 = this.f5805l;
        ArrayList arrayList2 = new ArrayList(list2.size());
        c0059a.f5826m = arrayList2;
        arrayList2.addAll(list2);
        List<u<? extends h>> list3 = this.f5806m;
        ArrayList arrayList3 = new ArrayList(list3.size());
        c0059a.f5827n = arrayList3;
        arrayList3.addAll(list3);
        List<u<? extends h>> list4 = this.f5807n;
        ArrayList arrayList4 = new ArrayList(list4.size());
        c0059a.f5828o = arrayList4;
        arrayList4.addAll(list4);
        return c0059a;
    }

    public final ArrayList b(Class cls) {
        List<u<? extends h>> list = this.f5805l;
        ArrayList arrayList = new ArrayList(list.size());
        Iterator<u<? extends h>> it = list.iterator();
        while (it.hasNext()) {
            Object objC = it.next().c(cls);
            if (objC != null) {
                arrayList.add(objC);
            }
        }
        return arrayList;
    }

    public final HashSet c(ce.b bVar) {
        if (this.f5797c != c.NO_ERROR) {
            return null;
        }
        List<u<? extends h>> list = this.f5805l;
        HashSet hashSet = new HashSet(list.size());
        for (u<? extends h> uVar : list) {
            if (uVar.d(bVar) && !hashSet.add(uVar.f27851f)) {
                f5794w.log(Level.WARNING, a9.a.e("DnsMessage contains duplicate answers. Record: ", String.valueOf(uVar), "; DnsMessage: ", String.valueOf(this)));
            }
        }
        return hashSet;
    }

    public final ce.b d() {
        return this.f5804k.get(0);
    }

    public final byte[] e() {
        byte[] bArr = this.f5811r;
        if (bArr != null) {
            return bArr;
        }
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(512);
        DataOutputStream dataOutputStream = new DataOutputStream(byteArrayOutputStream);
        int i10 = this.f5798d ? 32768 : 0;
        b bVar = this.f5796b;
        if (bVar != null) {
            i10 += bVar.f5833a << 11;
        }
        if (this.f5799e) {
            i10 += 1024;
        }
        if (this.f5800f) {
            i10 += 512;
        }
        if (this.f5801g) {
            i10 += 256;
        }
        if (this.f5802h) {
            i10 += 128;
        }
        if (this.f5803i) {
            i10 += 32;
        }
        if (this.j) {
            i10 += 16;
        }
        c cVar = this.f5797c;
        if (cVar != null) {
            i10 += cVar.f5837a;
        }
        try {
            dataOutputStream.writeShort((short) this.f5795a);
            dataOutputStream.writeShort((short) i10);
            List<ce.b> list = this.f5804k;
            if (list == null) {
                dataOutputStream.writeShort(0);
            } else {
                dataOutputStream.writeShort((short) list.size());
            }
            List<u<? extends h>> list2 = this.f5805l;
            if (list2 == null) {
                dataOutputStream.writeShort(0);
            } else {
                dataOutputStream.writeShort((short) list2.size());
            }
            List<u<? extends h>> list3 = this.f5806m;
            if (list3 == null) {
                dataOutputStream.writeShort(0);
            } else {
                dataOutputStream.writeShort((short) list3.size());
            }
            List<u<? extends h>> list4 = this.f5807n;
            if (list4 == null) {
                dataOutputStream.writeShort(0);
            } else {
                dataOutputStream.writeShort((short) list4.size());
            }
            if (list != null) {
                Iterator<ce.b> it = list.iterator();
                while (it.hasNext()) {
                    dataOutputStream.write(it.next().a());
                }
            }
            if (list2 != null) {
                Iterator<u<? extends h>> it2 = list2.iterator();
                while (it2.hasNext()) {
                    dataOutputStream.write(it2.next().f());
                }
            }
            if (list3 != null) {
                Iterator<u<? extends h>> it3 = list3.iterator();
                while (it3.hasNext()) {
                    dataOutputStream.write(it3.next().f());
                }
            }
            if (list4 != null) {
                Iterator<u<? extends h>> it4 = list4.iterator();
                while (it4.hasNext()) {
                    dataOutputStream.write(it4.next().f());
                }
            }
            dataOutputStream.flush();
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            this.f5811r = byteArray;
            return byteArray;
        } catch (IOException e10) {
            throw new AssertionError(e10);
        }
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof a)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        return Arrays.equals(e(), ((a) obj).e());
    }

    public final int hashCode() {
        if (this.f5814v == null) {
            this.f5814v = Integer.valueOf(Arrays.hashCode(e()));
        }
        return this.f5814v.intValue();
    }

    public final String toString() {
        String str = this.f5812s;
        if (str != null) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder("DnsMessage");
        a().a(sb2);
        String string = sb2.toString();
        this.f5812s = string;
        return string;
    }
}
