package wd;

import cc.n;
import dc.m;
import dc.p;
import e.s;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.JarURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import vd.g0;
import vd.i0;
import vd.t;
import vd.v;
import vd.z;

/* JADX INFO: loaded from: classes3.dex */
public final class f extends vd.l {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final z f36293e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ClassLoader f36294b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final t f36295c = vd.l.f35440a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f36296d = new n(new s(this, 1));

    public static final class a {
        public static final boolean a(z zVar) {
            z zVar2 = f.f36293e;
            vd.h hVarA = zVar.f35460a;
            vd.h hVar = c.f36283a;
            int i10 = vd.b.f35380b;
            hVarA.getClass();
            int iW = hVarA.w(hVar.u(), i10);
            if (iW == -1) {
                vd.h hVar2 = zVar.f35460a;
                vd.h hVar3 = c.f36284b;
                hVar2.getClass();
                iW = hVar2.w(hVar3.u(), i10);
            }
            if (iW != -1) {
                hVarA = vd.h.A(hVarA, iW + 1, 0, 2);
            } else if (zVar.e() != null && hVarA.p() == 2) {
                hVarA = vd.h.f35414d;
            }
            return !xc.l.q(hVarA.E(), ".class", true);
        }
    }

    static {
        String str = z.f35459b;
        f36293e = z.a.b("/");
    }

    public f(ClassLoader classLoader) {
        this.f36294b = classLoader;
    }

    public static String l(z zVar) {
        z zVar2 = f36293e;
        zVar2.getClass();
        return c.b(zVar2, zVar, true).c(zVar2).f35460a.E();
    }

    @Override // vd.l
    public final g0 a(z zVar) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // vd.l
    public final void b(z zVar, z zVar2) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // vd.l
    public final void c(z zVar) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // vd.l
    public final void d(z zVar) throws IOException {
        throw new IOException(this + " is read-only");
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // vd.l
    public final List<z> f(z zVar) throws FileNotFoundException {
        String strL = l(zVar);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        boolean z10 = false;
        for (cc.j jVar : (List) this.f36296d.getValue()) {
            vd.l lVar = (vd.l) jVar.f5588a;
            z zVar2 = (z) jVar.f5589b;
            try {
                List<z> listF = lVar.f(zVar2.d(strL));
                ArrayList arrayList = new ArrayList();
                for (Object obj : listF) {
                    if (a.a((z) obj)) {
                        arrayList.add(obj);
                    }
                }
                ArrayList arrayList2 = new ArrayList(m.O(arrayList));
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj2 = arrayList.get(i10);
                    i10++;
                    arrayList2.add(f36293e.d(xc.n.R(((z) obj2).f35460a.E(), zVar2.f35460a.E()).replace('\\', '/')));
                }
                p.P(arrayList2, linkedHashSet);
                z10 = true;
            } catch (IOException unused) {
            }
        }
        if (z10) {
            return dc.s.x0(linkedHashSet);
        }
        throw new FileNotFoundException("file not found: " + zVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // vd.l
    public final vd.k h(z zVar) throws IOException {
        if (!a.a(zVar)) {
            return null;
        }
        String strL = l(zVar);
        for (cc.j jVar : (List) this.f36296d.getValue()) {
            vd.k kVarH = ((vd.l) jVar.f5588a).h(((z) jVar.f5589b).d(strL));
            if (kVarH != null) {
                return kVarH;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // vd.l
    public final vd.j i(z zVar) throws FileNotFoundException {
        if (!a.a(zVar)) {
            throw new FileNotFoundException("file not found: " + zVar);
        }
        String strL = l(zVar);
        for (cc.j jVar : (List) this.f36296d.getValue()) {
            try {
                return ((vd.l) jVar.f5588a).i(((z) jVar.f5589b).d(strL));
            } catch (FileNotFoundException unused) {
            }
        }
        throw new FileNotFoundException("file not found: " + zVar);
    }

    @Override // vd.l
    public final g0 j(z zVar) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // vd.l
    public final i0 k(z zVar) throws IOException {
        if (!a.a(zVar)) {
            throw new FileNotFoundException("file not found: " + zVar);
        }
        z zVar2 = f36293e;
        zVar2.getClass();
        URL resource = this.f36294b.getResource(c.b(zVar2, zVar, false).c(zVar2).f35460a.E());
        if (resource == null) {
            throw new FileNotFoundException("file not found: " + zVar);
        }
        URLConnection uRLConnectionOpenConnection = resource.openConnection();
        if (uRLConnectionOpenConnection instanceof JarURLConnection) {
            ((JarURLConnection) uRLConnectionOpenConnection).setUseCaches(false);
        }
        return v.b(uRLConnectionOpenConnection.getInputStream());
    }
}
