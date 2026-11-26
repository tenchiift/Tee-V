package k7;

import com.google.android.gms.common.api.Status;
import com.google.android.gms.common.api.internal.BasePendingResult;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class d0 extends BasePendingResult {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public b0 f26341k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f26342l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ d f26343m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(d dVar, boolean z10) {
        super(0);
        this.f26343m = dVar;
        this.f26342l = z10;
    }

    @Override // com.google.android.gms.common.api.internal.BasePendingResult
    public final /* synthetic */ r7.h b(Status status) {
        return new c0(status);
    }

    public abstract void k() throws o7.l;

    public final o7.o l() {
        if (this.f26341k == null) {
            this.f26341k = new b0(this);
        }
        return this.f26341k;
    }

    public final void m() {
        if (!this.f26342l) {
            Iterator it = this.f26343m.f26338g.iterator();
            while (it.hasNext()) {
                ((d.b) it.next()).e();
            }
            Iterator it2 = this.f26343m.f26339h.iterator();
            while (it2.hasNext()) {
                ((d.a) it2.next()).getClass();
            }
        }
        try {
            synchronized (this.f26343m.f26332a) {
                k();
            }
        } catch (o7.l unused) {
            f(new c0(new Status(2100, null)));
        }
    }
}
