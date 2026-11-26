package mf;

import ag.h0;
import ah.k0;
import android.content.Context;
import android.net.Uri;
import dc.s;
import dc.u;
import j$.util.Objects;
import java.io.File;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28314a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f28315b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile c f28316c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public dc.i f28317d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f28318e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public File f28319f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f28320g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ConcurrentLinkedQueue<k> f28321h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f28322i;

    public static final class a {
        public static final void a(File... fileArr) {
            for (File file : fileArr) {
                if (file.exists()) {
                    try {
                        gf.a.a(file);
                    } catch (IOException unused) {
                        file.toString();
                    }
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:45:0x00e8  */
        public static final dc.i b(File... fileArr) {
            dc.i iVar = new dc.i();
            int i10 = 0;
            for (File file : fileArr) {
                boolean zExists = file.exists();
                List listJ = u.f21755a;
                if (zExists) {
                    try {
                        ByteBuffer byteBufferWrap = ByteBuffer.wrap(nc.d.y(file));
                        ec.b bVarL = h0.l();
                        while (byteBufferWrap.hasRemaining()) {
                            try {
                                if (!byteBufferWrap.hasArray()) {
                                    throw new IllegalArgumentException("Only buffers with backing array supported");
                                }
                                long j = byteBufferWrap.getLong();
                                int i11 = byteBufferWrap.getInt();
                                if (byteBufferWrap.remaining() < i11) {
                                    throw new BufferUnderflowException();
                                }
                                int iPosition = byteBufferWrap.position() + byteBufferWrap.arrayOffset();
                                byte[] bArrArray = byteBufferWrap.array();
                                int i12 = iPosition + i11;
                                a8.d.h(i12, bArrArray.length);
                                k kVar = new k(j, Arrays.copyOfRange(bArrArray, iPosition, i12));
                                byteBufferWrap.position(byteBufferWrap.position() + i11);
                                bVarL.add(kVar);
                            } catch (BufferUnderflowException unused) {
                            }
                        }
                        if (bVarL.v() > 1) {
                            dc.p.S(bVarL, new k0(2));
                        }
                        listJ = h0.j(bVarL);
                    } catch (Exception unused2) {
                        file.toString();
                    }
                }
                if (!listJ.isEmpty()) {
                    if (iVar.isEmpty()) {
                        iVar.addAll(listJ);
                    } else {
                        if (iVar.isEmpty()) {
                            throw new NoSuchElementException("ArrayDeque is empty.");
                        }
                        if (((k) iVar.f21749b[iVar.C((iVar.v() - 1) + iVar.f21748a)]).f28311a < ((k) s.b0(listJ)).f28311a) {
                            iVar.addAll(listJ);
                        } else {
                            int i13 = iVar.f21750c;
                            for (int i14 = 0; i14 < i13; i14++) {
                                if (((k) iVar.get(i14)).f28311a > ((k) s.i0(listJ)).f28311a) {
                                    iVar.addAll(i14, listJ);
                                    break;
                                }
                            }
                        }
                    }
                }
            }
            Iterator it = iVar.iterator();
            while (it.hasNext()) {
                i10 += ((k) it.next()).f28313c;
            }
            while (i10 > 65536) {
                i10 -= ((k) iVar.removeFirst()).f28313c;
            }
            return iVar;
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f28323a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f28324b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f28325c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ b[] f28326d;

        static {
            b bVar = new b("NONE", 0);
            f28323a = bVar;
            b bVar2 = new b("WRITE_A", 1);
            f28324b = bVar2;
            b bVar3 = new b("WRITE_B", 2);
            f28325c = bVar3;
            f28326d = new b[]{bVar, bVar2, bVar3};
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f28326d.clone();
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f28327a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final c f28328b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final c f28329c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final c f28330d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ c[] f28331e;

        static {
            c cVar = new c("NONE", 0);
            f28327a = cVar;
            c cVar2 = new c("STASHED", 1);
            f28328b = cVar2;
            c cVar3 = new c("LOADED", 2);
            f28329c = cVar3;
            c cVar4 = new c("CLEAN", 3);
            f28330d = cVar4;
            f28331e = new c[]{cVar, cVar2, cVar3, cVar4};
        }

        public c() {
            throw null;
        }

        public static c valueOf(String str) {
            return (c) Enum.valueOf(c.class, str);
        }

        public static c[] values() {
            return (c[]) f28331e.clone();
        }
    }

    public /* synthetic */ class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f28332a;

        static {
            int[] iArr = new int[b.values().length];
            try {
                iArr[0] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[1] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[2] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[c.values().length];
            try {
                iArr2[1] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr2[2] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[3] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[0] = 4;
            } catch (NoSuchFieldError unused7) {
            }
            f28332a = iArr2;
        }
    }

    public l(Context context) {
        Context applicationContext = context.getApplicationContext();
        if (applicationContext == null) {
            throw new IllegalArgumentException("Required value was null.");
        }
        this.f28314a = applicationContext;
        this.f28315b = new Object();
        this.f28316c = c.f28327a;
        this.f28318e = b.f28323a;
        this.f28321h = new ConcurrentLinkedQueue<>();
        this.f28322i = System.currentTimeMillis();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a(c cVar) {
        if (this.f28316c.compareTo(cVar) >= 0) {
            return;
        }
        synchronized (this.f28315b) {
            try {
                c cVar2 = this.f28316c;
                if (cVar2.compareTo(cVar) >= 0) {
                    return;
                }
                Context context = this.f28314a;
                String strA = jf.a.a();
                File fileB = nc.d.B(new File(context.getCacheDir(), strA.equals(context.getPackageName()) ? "tracer" : "tracer-" + Uri.encode(strA.replace(':', '-'))), "logs");
                File fileB2 = nc.d.B(fileB, "a.log");
                File fileB3 = nc.d.B(fileB, "b.log");
                File fileB4 = nc.d.B(fileB, "stash-a.log");
                File fileB5 = nc.d.B(fileB, "stash-b.log");
                int iOrdinal = cVar2.ordinal();
                if (iOrdinal == 0) {
                    int iOrdinal2 = cVar.ordinal();
                    if (iOrdinal2 == 1) {
                        a.a(fileB4, fileB5);
                        cc.j[] jVarArr = {new cc.j(fileB2, fileB4), new cc.j(fileB3, fileB5)};
                        for (int i10 = 0; i10 < 2; i10++) {
                            cc.j jVar = jVarArr[i10];
                            File file = (File) jVar.f5588a;
                            File file2 = (File) jVar.f5589b;
                            if (file.exists()) {
                                try {
                                    file.renameTo(file2);
                                } catch (IOException unused) {
                                    file.toString();
                                    Objects.toString(file2);
                                }
                            }
                        }
                    } else if (iOrdinal2 == 2) {
                        this.f28317d = a.b(fileB2, fileB3);
                        a.a(fileB2, fileB3);
                    } else {
                        if (iOrdinal2 != 3) {
                            throw new AssertionError("Unreachable code");
                        }
                        a.a(fileB4, fileB5);
                        a.a(fileB2, fileB3);
                    }
                } else if (iOrdinal == 1) {
                    int iOrdinal3 = cVar.ordinal();
                    if (iOrdinal3 == 2) {
                        this.f28317d = a.b(fileB4, fileB5);
                        a.a(fileB4, fileB5);
                    } else {
                        if (iOrdinal3 != 3) {
                            throw new AssertionError("Unreachable code");
                        }
                        a.a(fileB4, fileB5);
                    }
                } else {
                    if (iOrdinal != 2) {
                        throw new AssertionError("Unreachable code");
                    }
                    if (d.f28332a[cVar.ordinal()] != 3) {
                        throw new AssertionError("Unreachable code");
                    }
                    this.f28317d = null;
                }
                this.f28316c = cVar;
                cc.r rVar = cc.r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
