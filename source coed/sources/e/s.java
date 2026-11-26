package e;

import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import vd.c0;
import vd.k0;
import vd.z;

/* JADX INFO: loaded from: classes.dex */
public final class s extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21900a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21901b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s(Object obj, int i10) {
        super(0);
        this.f21900a = i10;
        this.f21901b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        int iK;
        c0 c0Var;
        Throwable th2;
        cc.j jVar;
        Throwable th3;
        Throwable th4;
        Throwable th5;
        cc.j jVar2;
        int i10 = this.f21900a;
        Object obj = this.f21901b;
        switch (i10) {
            case 0:
                ((u) obj).c();
                return cc.r.f5602a;
            default:
                wd.f fVar = (wd.f) obj;
                ClassLoader classLoader = fVar.f36294b;
                vd.t tVar = fVar.f36295c;
                ArrayList list = Collections.list(classLoader.getResources(""));
                ArrayList arrayList = new ArrayList();
                int size = list.size();
                boolean z10 = false;
                int i11 = 0;
                while (i11 < size) {
                    Object obj2 = list.get(i11);
                    i11++;
                    URL url = (URL) obj2;
                    if (kotlin.jvm.internal.l.a(url.getProtocol(), "file")) {
                        String str = z.f35459b;
                        jVar2 = new cc.j(tVar, z.a.a(new File(url.toURI())));
                    } else {
                        jVar2 = null;
                    }
                    if (jVar2 != null) {
                        arrayList.add(jVar2);
                    }
                }
                ArrayList list2 = Collections.list(classLoader.getResources("META-INF/MANIFEST.MF"));
                ArrayList arrayList2 = new ArrayList();
                int size2 = list2.size();
                int i12 = 0;
                while (true) {
                    if (i12 >= size2) {
                        return dc.s.l0(arrayList2, arrayList);
                    }
                    int i13 = i12 + 1;
                    String string = ((URL) list2.get(i12)).toString();
                    if (xc.l.w(string, "jar:file:", z10) && (iK = xc.n.K(6, string, "!")) != -1) {
                        String str2 = z.f35459b;
                        z zVarA = z.a.a(new File(URI.create(string.substring(4, iK))));
                        wd.g gVar = wd.g.f36297a;
                        vd.j jVarI = tVar.i(zVarA);
                        try {
                            long size3 = jVarI.size() - ((long) 22);
                            long j = 0;
                            if (size3 < 0) {
                                throw new IOException("not a zip: size=" + jVarI.size());
                            }
                            z zVar = zVarA;
                            long jMax = Math.max(size3 - 65536, 0L);
                            while (true) {
                                long j10 = j;
                                c0 c0Var2 = new c0(jVarI.h(size3));
                                try {
                                    if (c0Var2.readIntLe() == 101010256) {
                                        int shortLe = c0Var2.readShortLe() & 65535;
                                        int shortLe2 = c0Var2.readShortLe() & 65535;
                                        long shortLe3 = c0Var2.readShortLe() & 65535;
                                        if (shortLe3 != (c0Var2.readShortLe() & 65535) || shortLe != 0 || shortLe2 != 0) {
                                            throw new IOException("unsupported zip: spanned");
                                        }
                                        c0Var2.skip(4L);
                                        long intLe = ((long) c0Var2.readIntLe()) & 4294967295L;
                                        int shortLe4 = c0Var2.readShortLe() & 65535;
                                        wd.d dVar = new wd.d(shortLe3, intLe, shortLe4);
                                        c0Var2.readUtf8(shortLe4);
                                        c0Var2.close();
                                        long j11 = size3 - ((long) 20);
                                        if (j11 > j10) {
                                            c0 c0Var3 = new c0(jVarI.h(j11));
                                            try {
                                                if (c0Var3.readIntLe() == 117853008) {
                                                    int intLe2 = c0Var3.readIntLe();
                                                    long longLe = c0Var3.readLongLe();
                                                    if (c0Var3.readIntLe() != 1 || intLe2 != 0) {
                                                        throw new IOException("unsupported zip: spanned");
                                                    }
                                                    c0 c0Var4 = new c0(jVarI.h(longLe));
                                                    try {
                                                        int intLe3 = c0Var4.readIntLe();
                                                        if (intLe3 != 101075792) {
                                                            throw new IOException("bad zip: expected " + wd.l.b(101075792) + " but was " + wd.l.b(intLe3));
                                                        }
                                                        c0Var4.skip(12L);
                                                        int intLe4 = c0Var4.readIntLe();
                                                        int intLe5 = c0Var4.readIntLe();
                                                        long longLe2 = c0Var4.readLongLe();
                                                        if (longLe2 != c0Var4.readLongLe() || intLe4 != 0 || intLe5 != 0) {
                                                            throw new IOException("unsupported zip: spanned");
                                                        }
                                                        c0Var4.skip(8L);
                                                        wd.d dVar2 = new wd.d(longLe2, c0Var4.readLongLe(), shortLe4);
                                                        try {
                                                            cc.r rVar = cc.r.f5602a;
                                                            try {
                                                                c0Var4.close();
                                                                th5 = null;
                                                            } catch (Throwable th6) {
                                                                th5 = th6;
                                                            }
                                                            dVar = dVar2;
                                                        } catch (Throwable th7) {
                                                            th4 = th7;
                                                            dVar = dVar2;
                                                            try {
                                                                c0Var4.close();
                                                            } catch (Throwable th8) {
                                                                a1.h.b(th4, th8);
                                                            }
                                                            th5 = th4;
                                                        }
                                                        if (th5 != null) {
                                                            throw th5;
                                                        }
                                                    } catch (Throwable th9) {
                                                        th4 = th9;
                                                    }
                                                }
                                                cc.r rVar2 = cc.r.f5602a;
                                                try {
                                                    c0Var3.close();
                                                    th3 = null;
                                                } catch (Throwable th10) {
                                                    th3 = th10;
                                                }
                                            } catch (Throwable th11) {
                                                try {
                                                    c0Var3.close();
                                                } catch (Throwable th12) {
                                                    a1.h.b(th11, th12);
                                                }
                                                th3 = th11;
                                            }
                                            if (th3 != null) {
                                                throw th3;
                                            }
                                            break;
                                        }
                                        wd.d dVar3 = dVar;
                                        ArrayList arrayList3 = new ArrayList();
                                        c0 c0Var5 = new c0(jVarI.h(dVar3.f36289b));
                                        try {
                                            long j12 = dVar3.f36288a;
                                            while (true) {
                                                if (j10 >= j12) {
                                                    c0 c0Var6 = c0Var5;
                                                    cc.r rVar3 = cc.r.f5602a;
                                                    try {
                                                        c0Var6.close();
                                                        th2 = null;
                                                        break;
                                                    } catch (Throwable th13) {
                                                        th2 = th13;
                                                        break;
                                                    }
                                                }
                                                wd.h hVarC = wd.l.c(c0Var5);
                                                c0Var = c0Var5;
                                                long j13 = j12;
                                                try {
                                                    if (hVarC.f36305h >= dVar3.f36289b) {
                                                        throw new IOException("bad zip: local file header offset >= central directory offset");
                                                    }
                                                    if (((Boolean) gVar.invoke(hVarC)).booleanValue()) {
                                                        arrayList3.add(hVarC);
                                                    }
                                                    j10++;
                                                    c0Var5 = c0Var;
                                                    j12 = j13;
                                                } catch (Throwable th14) {
                                                    th = th14;
                                                }
                                                Throwable th15 = th;
                                                try {
                                                    c0Var.close();
                                                } catch (Throwable th16) {
                                                    a1.h.b(th15, th16);
                                                }
                                                th2 = th15;
                                                break;
                                            }
                                        } catch (Throwable th17) {
                                            th = th17;
                                            c0Var = c0Var5;
                                        }
                                        if (th2 != null) {
                                            throw th2;
                                        }
                                        k0 k0Var = new k0(zVar, tVar, wd.l.a(arrayList3));
                                        try {
                                            jVarI.close();
                                            break;
                                        } catch (Throwable unused) {
                                        }
                                        jVar = new cc.j(k0Var, wd.f.f36293e);
                                        break;
                                        try {
                                            jVarI.close();
                                            throw th;
                                        } catch (Throwable th18) {
                                            a1.h.b(th, th18);
                                            throw th;
                                        }
                                    }
                                    z zVar2 = zVar;
                                    c0Var2.close();
                                    size3--;
                                    if (size3 < jMax) {
                                        throw new IOException("not a zip: end of central directory signature not found");
                                    }
                                    zVar = zVar2;
                                    j = j10;
                                } catch (Throwable th19) {
                                    c0Var2.close();
                                    throw th19;
                                }
                            }
                        } catch (Throwable th20) {
                            jVarI.close();
                            throw th20;
                        }
                    } else {
                        jVar = null;
                    }
                    if (jVar != null) {
                        arrayList2.add(jVar);
                    }
                    i12 = i13;
                    size2 = size2;
                    z10 = false;
                }
                break;
        }
    }
}
