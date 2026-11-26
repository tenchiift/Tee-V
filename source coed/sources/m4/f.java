package m4;

import b5.m;
import i4.j;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f28084b = new m(new byte[65025], 0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f28085c = new c();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public i4.m f28086d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i4.f f28087e;

    public abstract int b(i4.b bVar, j jVar) throws InterruptedException, IOException;

    public void e() {
        c cVar = this.f28085c;
        e.b bVar = cVar.f28066a;
        bVar.f28078a = 0;
        bVar.f28079b = 0L;
        bVar.f28080c = 0;
        bVar.f28081d = 0;
        bVar.f28082e = 0;
        cVar.f28067b.t();
        cVar.f28069d = -1;
        this.f28084b.t();
    }
}
