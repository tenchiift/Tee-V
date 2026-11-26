package t7;

import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends y {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ a f34352g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(a aVar, int i10) {
        super(aVar, i10, null);
        this.f34352g = aVar;
    }

    @Override // t7.y
    public final void d(ConnectionResult connectionResult) {
        a aVar = this.f34352g;
        aVar.j.a(connectionResult);
        aVar.z(connectionResult);
    }

    @Override // t7.y
    public final boolean e() {
        this.f34352g.j.a(ConnectionResult.f10643e);
        return true;
    }
}
