package cb;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;

/* JADX INFO: loaded from: classes3.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f5563a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ab.c f5564b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final hb.b f5565c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final db.b f5566d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ab.e f5567e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i f5568f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f5569g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f5570h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public g f5571i;
    public RecyclerView j;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final db.b f5572a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f5573b;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public View f5575d;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f5574c = 1;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public d f5576e = d.f5556b;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f5577f = -1;

        public a(db.b bVar) {
            this.f5572a = bVar;
        }
    }

    public f(PivotLayoutManager pivotLayoutManager, ab.c cVar, hb.b bVar, db.b bVar2, ab.e eVar, i iVar) {
        this.f5563a = pivotLayoutManager;
        this.f5564b = cVar;
        this.f5565c = bVar;
        this.f5566d = bVar2;
        this.f5567e = eVar;
        this.f5568f = iVar;
        this.f5569g = new a(bVar2);
        c cVar2 = new c(bVar2, cVar);
        this.f5570h = cVar2;
        this.f5571i = cVar2;
    }
}
