package a3;

import a1.h;
import cc.r;
import ic.i;
import java.io.Closeable;
import java.io.EOFException;
import java.io.Flushable;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.jvm.internal.l;
import m3.j;
import pc.p;
import vd.b0;
import vd.z;
import xc.n;
import zc.a2;
import zc.c0;
import zc.d0;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Closeable, Flushable {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final xc.g f287q = new xc.g("[a-z0-9_-]{1,120}");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z f288a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f289b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z f290c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final z f291d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final z f292e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinkedHashMap<String, b> f293f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ed.e f294g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f295h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f296i;
    public b0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f297k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f298l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f299m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f300n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f301o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final e f302p;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f303a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f304b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean[] f305c = new boolean[2];

        public a(b bVar) {
            this.f303a = bVar;
        }

        public final void a(boolean z10) {
            d dVar = d.this;
            synchronized (dVar) {
                try {
                    if (this.f304b) {
                        throw new IllegalStateException("editor is closed");
                    }
                    if (l.a(this.f303a.f313g, this)) {
                        d.a(dVar, this, z10);
                    }
                    this.f304b = true;
                    r rVar = r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public final z b(int i10) {
            z zVar;
            d dVar = d.this;
            synchronized (dVar) {
                if (this.f304b) {
                    throw new IllegalStateException("editor is closed");
                }
                this.f305c[i10] = true;
                z zVar2 = this.f303a.f310d.get(i10);
                e eVar = dVar.f302p;
                z zVar3 = zVar2;
                if (!eVar.e(zVar3)) {
                    j.a(eVar.j(zVar3));
                }
                zVar = zVar2;
            }
            return zVar;
        }
    }

    public final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f307a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long[] f308b = new long[2];

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList<z> f309c = new ArrayList<>(2);

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ArrayList<z> f310d = new ArrayList<>(2);

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f311e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f312f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public a f313g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f314h;

        public b(String str) {
            this.f307a = str;
            StringBuilder sb2 = new StringBuilder(str);
            sb2.append('.');
            int length = sb2.length();
            for (int i10 = 0; i10 < 2; i10++) {
                sb2.append(i10);
                this.f309c.add(d.this.f288a.d(sb2.toString()));
                sb2.append(".tmp");
                this.f310d.add(d.this.f288a.d(sb2.toString()));
                sb2.setLength(length);
            }
        }

        public final c a() {
            if (!this.f311e || this.f313g != null || this.f312f) {
                return null;
            }
            ArrayList<z> arrayList = this.f309c;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                d dVar = d.this;
                if (i10 >= size) {
                    this.f314h++;
                    return dVar.new c(this);
                }
                if (!dVar.f302p.e(arrayList.get(i10))) {
                    try {
                        dVar.p(this);
                    } catch (IOException unused) {
                    }
                    return null;
                }
                i10++;
            }
        }
    }

    public final class c implements Closeable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f316a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f317b;

        public c(b bVar) {
            this.f316a = bVar;
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            if (this.f317b) {
                return;
            }
            this.f317b = true;
            d dVar = d.this;
            synchronized (dVar) {
                try {
                    b bVar = this.f316a;
                    int i10 = bVar.f314h - 1;
                    bVar.f314h = i10;
                    if (i10 == 0 && bVar.f312f) {
                        xc.g gVar = d.f287q;
                        dVar.p(bVar);
                    }
                    r rVar = r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    /* JADX INFO: renamed from: a3.d$d, reason: collision with other inner class name */
    @ic.e(c = "coil.disk.DiskLruCache$launchCleanup$1", f = "DiskLruCache.kt", l = {}, m = "invokeSuspend")
    public static final class C0004d extends i implements p<c0, gc.d<? super r>, Object> {
        public C0004d(gc.d<? super C0004d> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return d.this.new C0004d(dVar);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((C0004d) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            cc.l.a(obj);
            d dVar = d.this;
            synchronized (dVar) {
                if (!dVar.f298l || dVar.f299m) {
                    return r.f5602a;
                }
                try {
                    dVar.q();
                } catch (IOException unused) {
                    dVar.f300n = true;
                }
                try {
                    if (dVar.f296i >= 2000) {
                        dVar.s();
                    }
                } catch (IOException unused2) {
                    dVar.f301o = true;
                    dVar.j = new b0(new vd.d());
                }
                return r.f5602a;
            }
        }
    }

    public d(long j, vd.l lVar, z zVar, y yVar) {
        this.f288a = zVar;
        this.f289b = j;
        if (j <= 0) {
            throw new IllegalArgumentException("maxSize <= 0");
        }
        this.f290c = zVar.d("journal");
        this.f291d = zVar.d("journal.tmp");
        this.f292e = zVar.d("journal.bkp");
        this.f293f = new LinkedHashMap<>(0, 0.75f, true);
        this.f294g = d0.a(gc.f.a.a(new a2(), yVar.S(1)));
        this.f302p = new e(lVar);
    }

    /* JADX WARN: Code duplicated, block: B:58:0x0112 A[Catch: all -> 0x0031, TRY_LEAVE, TryCatch #0 {, blocks: (B:3:0x0001, B:7:0x000f, B:11:0x0016, B:13:0x001c, B:15:0x002c, B:23:0x003a, B:25:0x0052, B:29:0x006f, B:31:0x007d, B:33:0x0084, B:26:0x0058, B:28:0x0068, B:37:0x00a4, B:39:0x00ab, B:42:0x00b0, B:44:0x00be, B:47:0x00c3, B:52:0x00fe, B:54:0x0109, B:58:0x0112, B:48:0x00db, B:50:0x00f0, B:51:0x00fb, B:36:0x0094, B:61:0x0117, B:62:0x011e), top: B:65:0x0001 }] */
    public static final void a(d dVar, a aVar, boolean z10) {
        synchronized (dVar) {
            b bVar = aVar.f303a;
            if (!l.a(bVar.f313g, aVar)) {
                throw new IllegalStateException("Check failed.");
            }
            if (z10 && !bVar.f312f) {
                int i10 = 0;
                while (true) {
                    if (i10 >= 2) {
                        for (int i11 = 0; i11 < 2; i11++) {
                            z zVar = bVar.f310d.get(i11);
                            z zVar2 = bVar.f309c.get(i11);
                            if (dVar.f302p.e(zVar)) {
                                dVar.f302p.b(zVar, zVar2);
                            } else {
                                e eVar = dVar.f302p;
                                z zVar3 = bVar.f309c.get(i11);
                                if (!eVar.e(zVar3)) {
                                    j.a(eVar.j(zVar3));
                                }
                            }
                            long j = bVar.f308b[i11];
                            Long l10 = dVar.f302p.g(zVar2).f35431d;
                            long jLongValue = l10 != null ? l10.longValue() : 0L;
                            bVar.f308b[i11] = jLongValue;
                            dVar.f295h = (dVar.f295h - j) + jLongValue;
                        }
                        break;
                    }
                    if (aVar.f305c[i10] && !dVar.f302p.e(bVar.f310d.get(i10))) {
                        aVar.a(false);
                        return;
                    }
                    i10++;
                }
            } else {
                for (int i12 = 0; i12 < 2; i12++) {
                    dVar.f302p.d(bVar.f310d.get(i12));
                }
            }
            bVar.f313g = null;
            if (bVar.f312f) {
                dVar.p(bVar);
                return;
            }
            dVar.f296i++;
            b0 b0Var = dVar.j;
            if (z10 || bVar.f311e) {
                bVar.f311e = true;
                b0Var.writeUtf8("CLEAN");
                b0Var.writeByte(32);
                b0Var.writeUtf8(bVar.f307a);
                for (long j10 : bVar.f308b) {
                    b0Var.writeByte(32);
                    b0Var.writeDecimalLong(j10);
                }
                b0Var.writeByte(10);
            } else {
                dVar.f293f.remove(bVar.f307a);
                b0Var.writeUtf8("REMOVE");
                b0Var.writeByte(32);
                b0Var.writeUtf8(bVar.f307a);
                b0Var.writeByte(10);
            }
            b0Var.flush();
            if (dVar.f295h > dVar.f289b) {
                dVar.i();
            } else if (dVar.f296i >= 2000) {
                dVar.i();
            }
        }
    }

    public static void r(String str) {
        if (!f287q.f36837a.matcher(str).matches()) {
            throw new IllegalArgumentException(a3.c.d('\"', "keys must match regex [a-z0-9_-]{1,120}: \"", str).toString());
        }
    }

    public final synchronized a b(String str) {
        if (this.f299m) {
            throw new IllegalStateException("cache is closed");
        }
        r(str);
        h();
        b bVar = this.f293f.get(str);
        if ((bVar != null ? bVar.f313g : null) != null) {
            return null;
        }
        if (bVar != null && bVar.f314h != 0) {
            return null;
        }
        if (!this.f300n && !this.f301o) {
            b0 b0Var = this.j;
            b0Var.writeUtf8("DIRTY");
            b0Var.writeByte(32);
            b0Var.writeUtf8(str);
            b0Var.writeByte(10);
            b0Var.flush();
            if (this.f297k) {
                return null;
            }
            if (bVar == null) {
                bVar = new b(str);
                this.f293f.put(str, bVar);
            }
            a aVar = new a(bVar);
            bVar.f313g = aVar;
            return aVar;
        }
        i();
        return null;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() {
        try {
            if (this.f298l && !this.f299m) {
                for (b bVar : (b[]) this.f293f.values().toArray(new b[0])) {
                    a aVar = bVar.f313g;
                    if (aVar != null) {
                        b bVar2 = aVar.f303a;
                        if (l.a(bVar2.f313g, aVar)) {
                            bVar2.f312f = true;
                        }
                    }
                }
                q();
                d0.c(this.f294g);
                this.j.close();
                this.j = null;
                this.f299m = true;
                return;
            }
            this.f299m = true;
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final synchronized c d(String str) {
        c cVarA;
        if (this.f299m) {
            throw new IllegalStateException("cache is closed");
        }
        r(str);
        h();
        b bVar = this.f293f.get(str);
        if (bVar != null && (cVarA = bVar.a()) != null) {
            boolean z10 = true;
            this.f296i++;
            b0 b0Var = this.j;
            b0Var.writeUtf8("READ");
            b0Var.writeByte(32);
            b0Var.writeUtf8(str);
            b0Var.writeByte(10);
            if (this.f296i < 2000) {
                z10 = false;
            }
            if (z10) {
                i();
            }
            return cVarA;
        }
        return null;
    }

    @Override // java.io.Flushable
    public final synchronized void flush() {
        if (this.f298l) {
            if (this.f299m) {
                throw new IllegalStateException("cache is closed");
            }
            q();
            this.j.flush();
        }
    }

    public final synchronized void h() {
        try {
            if (this.f298l) {
                return;
            }
            this.f302p.d(this.f291d);
            if (this.f302p.e(this.f292e)) {
                if (this.f302p.e(this.f290c)) {
                    this.f302p.d(this.f292e);
                } else {
                    this.f302p.b(this.f292e, this.f290c);
                }
            }
            if (this.f302p.e(this.f290c)) {
                try {
                    l();
                    k();
                    this.f298l = true;
                    return;
                } catch (IOException unused) {
                    try {
                        close();
                        cd.f.i(this.f302p, this.f288a);
                        this.f299m = false;
                        s();
                        this.f298l = true;
                    } catch (Throwable th2) {
                        this.f299m = false;
                        throw th2;
                    }
                }
            }
            s();
            this.f298l = true;
        } catch (Throwable th3) {
            throw th3;
        }
    }

    public final void i() {
        zc.f.b(this.f294g, null, new C0004d(null), 3);
    }

    public final void k() throws IOException {
        Iterator<b> it = this.f293f.values().iterator();
        long j = 0;
        while (it.hasNext()) {
            b next = it.next();
            int i10 = 0;
            if (next.f313g == null) {
                while (i10 < 2) {
                    j += next.f308b[i10];
                    i10++;
                }
            } else {
                next.f313g = null;
                while (i10 < 2) {
                    z zVar = next.f309c.get(i10);
                    e eVar = this.f302p;
                    eVar.d(zVar);
                    eVar.d(next.f310d.get(i10));
                    i10++;
                }
                it.remove();
            }
        }
        this.f295h = j;
    }

    public final void l() throws Throwable {
        e eVar = this.f302p;
        vd.l lVar = eVar.f320b;
        z zVar = this.f290c;
        vd.c0 c0Var = new vd.c0(lVar.k(zVar));
        try {
            String utf8LineStrict = c0Var.readUtf8LineStrict(Long.MAX_VALUE);
            String utf8LineStrict2 = c0Var.readUtf8LineStrict(Long.MAX_VALUE);
            String utf8LineStrict3 = c0Var.readUtf8LineStrict(Long.MAX_VALUE);
            String utf8LineStrict4 = c0Var.readUtf8LineStrict(Long.MAX_VALUE);
            String utf8LineStrict5 = c0Var.readUtf8LineStrict(Long.MAX_VALUE);
            if (!"libcore.io.DiskLruCache".equals(utf8LineStrict) || !"1".equals(utf8LineStrict2) || !l.a(String.valueOf(1), utf8LineStrict3) || !l.a(String.valueOf(2), utf8LineStrict4) || utf8LineStrict5.length() > 0) {
                throw new IOException("unexpected journal header: [" + utf8LineStrict + ", " + utf8LineStrict2 + ", " + utf8LineStrict3 + ", " + utf8LineStrict4 + ", " + utf8LineStrict5 + ']');
            }
            int i10 = 0;
            int i11 = 0;
            while (true) {
                try {
                    m(c0Var.readUtf8LineStrict(Long.MAX_VALUE));
                    i11++;
                } catch (EOFException unused) {
                    this.f296i = i11 - this.f293f.size();
                    if (c0Var.exhausted()) {
                        this.j = new b0(new f(eVar.f320b.a(zVar), new a3.b(this, i10)));
                    } else {
                        s();
                    }
                    r rVar = r.f5602a;
                    try {
                        c0Var.close();
                        th = null;
                    } catch (Throwable th2) {
                        th = th2;
                    }
                }
            }
        } catch (Throwable th3) {
            th = th3;
            try {
                c0Var.close();
            } catch (Throwable th4) {
                h.b(th, th4);
            }
        }
        if (th != null) {
            throw th;
        }
    }

    public final void m(String str) throws IOException {
        String strSubstring;
        int iG = n.G(str, ' ', 0, 6);
        if (iG == -1) {
            throw new IOException(androidx.appcompat.widget.y.e("unexpected journal line: ", str));
        }
        int i10 = iG + 1;
        int iG2 = n.G(str, ' ', i10, 4);
        LinkedHashMap<String, b> linkedHashMap = this.f293f;
        if (iG2 == -1) {
            strSubstring = str.substring(i10);
            if (iG == 6 && xc.l.w(str, "REMOVE", false)) {
                linkedHashMap.remove(strSubstring);
                return;
            }
        } else {
            strSubstring = str.substring(i10, iG2);
        }
        b bVar = linkedHashMap.get(strSubstring);
        if (bVar == null) {
            bVar = new b(strSubstring);
            linkedHashMap.put(strSubstring, bVar);
        }
        b bVar2 = bVar;
        if (iG2 == -1 || iG != 5 || !xc.l.w(str, "CLEAN", false)) {
            if (iG2 == -1 && iG == 5 && xc.l.w(str, "DIRTY", false)) {
                bVar2.f313g = new a(bVar2);
                return;
            } else {
                if (iG2 != -1 || iG != 4 || !xc.l.w(str, "READ", false)) {
                    throw new IOException(androidx.appcompat.widget.y.e("unexpected journal line: ", str));
                }
                return;
            }
        }
        List listW = n.W(str.substring(iG2 + 1), new char[]{' '}, 6);
        bVar2.f311e = true;
        bVar2.f313g = null;
        if (listW.size() != 2) {
            throw new IOException("unexpected journal line: " + listW);
        }
        try {
            int size = listW.size();
            for (int i11 = 0; i11 < size; i11++) {
                bVar2.f308b[i11] = Long.parseLong((String) listW.get(i11));
            }
        } catch (NumberFormatException unused) {
            throw new IOException("unexpected journal line: " + listW);
        }
    }

    public final void p(b bVar) throws IOException {
        b0 b0Var;
        int i10 = bVar.f314h;
        String str = bVar.f307a;
        if (i10 > 0 && (b0Var = this.j) != null) {
            b0Var.writeUtf8("DIRTY");
            b0Var.writeByte(32);
            b0Var.writeUtf8(str);
            b0Var.writeByte(10);
            b0Var.flush();
        }
        if (bVar.f314h > 0 || bVar.f313g != null) {
            bVar.f312f = true;
            return;
        }
        for (int i11 = 0; i11 < 2; i11++) {
            this.f302p.d(bVar.f309c.get(i11));
            long j = this.f295h;
            long[] jArr = bVar.f308b;
            this.f295h = j - jArr[i11];
            jArr[i11] = 0;
        }
        this.f296i++;
        b0 b0Var2 = this.j;
        if (b0Var2 != null) {
            b0Var2.writeUtf8("REMOVE");
            b0Var2.writeByte(32);
            b0Var2.writeUtf8(str);
            b0Var2.writeByte(10);
        }
        this.f293f.remove(str);
        if (this.f296i >= 2000) {
            i();
        }
    }

    public final void q() throws IOException {
        while (this.f295h > this.f289b) {
            for (b bVar : this.f293f.values()) {
                if (!bVar.f312f) {
                    p(bVar);
                }
            }
            return;
        }
        this.f300n = false;
    }

    public final synchronized void s() {
        Throwable th2;
        try {
            b0 b0Var = this.j;
            if (b0Var != null) {
                b0Var.close();
            }
            b0 b0Var2 = new b0(this.f302p.j(this.f291d));
            int i10 = 0;
            try {
                b0Var2.writeUtf8("libcore.io.DiskLruCache");
                b0Var2.writeByte(10);
                b0Var2.writeUtf8("1");
                b0Var2.writeByte(10);
                b0Var2.writeDecimalLong(1);
                b0Var2.writeByte(10);
                b0Var2.writeDecimalLong(2);
                b0Var2.writeByte(10);
                b0Var2.writeByte(10);
                for (b bVar : this.f293f.values()) {
                    if (bVar.f313g != null) {
                        b0Var2.writeUtf8("DIRTY");
                        b0Var2.writeByte(32);
                        b0Var2.writeUtf8(bVar.f307a);
                        b0Var2.writeByte(10);
                    } else {
                        b0Var2.writeUtf8("CLEAN");
                        b0Var2.writeByte(32);
                        b0Var2.writeUtf8(bVar.f307a);
                        for (long j : bVar.f308b) {
                            b0Var2.writeByte(32);
                            b0Var2.writeDecimalLong(j);
                        }
                        b0Var2.writeByte(10);
                    }
                }
                r rVar = r.f5602a;
                try {
                    b0Var2.close();
                    th2 = null;
                } catch (Throwable th3) {
                    th2 = th3;
                }
            } catch (Throwable th4) {
                try {
                    b0Var2.close();
                } catch (Throwable th5) {
                    h.b(th4, th5);
                }
                th2 = th4;
            }
            if (th2 != null) {
                throw th2;
            }
            if (this.f302p.e(this.f290c)) {
                this.f302p.b(this.f290c, this.f292e);
                this.f302p.b(this.f291d, this.f290c);
                this.f302p.d(this.f292e);
            } else {
                this.f302p.b(this.f291d, this.f290c);
            }
            this.j = new b0(new f(this.f302p.f320b.a(this.f290c), new a3.b(this, i10)));
            this.f296i = 0;
            this.f297k = false;
            this.f301o = false;
        } catch (Throwable th6) {
            throw th6;
        }
    }
}
