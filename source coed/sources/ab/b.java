package ab;

import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f487a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f488b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final db.b f489c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f490d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final hb.b f491e;

    public b(PivotLayoutManager pivotLayoutManager, c cVar, db.b bVar, e eVar, hb.b bVar2) {
        this.f487a = pivotLayoutManager;
        this.f488b = cVar;
        this.f489c = bVar;
        this.f490d = eVar;
        this.f491e = bVar2;
    }

    public final int a(RecyclerView.z zVar) {
        c cVar = this.f488b;
        if (cVar.b()) {
            return cVar.f493b;
        }
        if (zVar.b() < 1) {
            return 0;
        }
        return this.f489c.g(zVar.b() - 1) + 1;
    }

    public final int b(RecyclerView.z zVar) {
        c cVar = this.f488b;
        if (cVar.a()) {
            return cVar.f493b;
        }
        if (zVar.b() < 1) {
            return 0;
        }
        return this.f489c.g(zVar.b() - 1) + 1;
    }
}
