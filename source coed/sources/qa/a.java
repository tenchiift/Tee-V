package qa;

import j$.util.DesugarCollections;
import java.util.Date;
import java.util.Iterator;
import oa.l;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements d.a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f31604f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a8.d f31605a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Date f31606b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f31607c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public d f31608d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f31609e;

    static {
        d dVar = new d();
        a aVar = new a();
        aVar.f31605a = new a8.d();
        aVar.f31608d = dVar;
        f31604f = aVar;
    }

    @Override // qa.d.a
    public final void a(boolean z10) {
        if (!this.f31609e && z10) {
            this.f31605a.getClass();
            Date date = new Date();
            Date date2 = this.f31606b;
            if (date2 == null || date.after(date2)) {
                this.f31606b = date;
                if (this.f31607c) {
                    Iterator it = DesugarCollections.unmodifiableCollection(c.f31611c.f31613b).iterator();
                    while (it.hasNext()) {
                        sa.a aVar = ((l) it.next()).f29791e;
                        Date date3 = this.f31606b;
                        aVar.a(date3 != null ? (Date) date3.clone() : null);
                    }
                }
            }
        }
        this.f31609e = z10;
    }
}
