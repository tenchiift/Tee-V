package u2;

import androidx.work.impl.WorkDatabase;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ l2.j f34561b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ UUID f34562c;

    public a(l2.j jVar, UUID uuid) {
        this.f34561b = jVar;
        this.f34562c = uuid;
    }

    @Override // u2.c
    public final void b() {
        l2.j jVar = this.f34561b;
        WorkDatabase workDatabase = jVar.f27098c;
        workDatabase.c();
        try {
            c.a(jVar, this.f34562c.toString());
            workDatabase.h();
            workDatabase.f();
            l2.e.a(jVar.f27097b, jVar.f27098c, jVar.f27100e);
        } catch (Throwable th2) {
            workDatabase.f();
            throw th2;
        }
    }
}
