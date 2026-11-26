package je;

import java.io.IOException;
import le.h;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a f25640d = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final fe.b f25641c;

    public a() {
        fe.b bVar = new fe.b(new zd.b());
        super(bVar);
        this.f25641c = bVar;
        new fe.b(new zd.b()).f26483l = ke.c.EnumC0264c.f26488c;
        new fe.b(new zd.b()).f26483l = ke.c.EnumC0264c.f26487b;
    }

    @Override // je.c
    public final <D extends h> d<D> a(ce.b bVar) throws IOException {
        fe.c cVarI = this.f25641c.i(bVar);
        return new d(bVar, cVarI.f22817a, cVarI.f22818b);
    }
}
