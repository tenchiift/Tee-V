package vd;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final t f35440a;

    static {
        t tVar;
        try {
            Class.forName("java.nio.file.Files");
            tVar = new u();
        } catch (ClassNotFoundException unused) {
            tVar = new t();
        }
        f35440a = tVar;
        String str = z.f35459b;
        z.a.b(System.getProperty("java.io.tmpdir"));
        new wd.f(wd.f.class.getClassLoader());
    }

    public abstract g0 a(z zVar) throws IOException;

    public abstract void b(z zVar, z zVar2) throws IOException;

    public abstract void c(z zVar) throws IOException;

    public abstract void d(z zVar) throws IOException;

    public final boolean e(z zVar) throws IOException {
        return h(zVar) != null;
    }

    public abstract List<z> f(z zVar) throws IOException;

    public final k g(z zVar) throws IOException {
        k kVarH = h(zVar);
        if (kVarH != null) {
            return kVarH;
        }
        throw new FileNotFoundException("no such file: " + zVar);
    }

    public abstract k h(z zVar) throws IOException;

    public abstract j i(z zVar) throws IOException;

    public abstract g0 j(z zVar) throws IOException;

    public abstract i0 k(z zVar) throws IOException;
}
