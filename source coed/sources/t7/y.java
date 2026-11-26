package t7;

import android.app.PendingIntent;
import android.os.Bundle;
import com.google.android.gms.common.ConnectionResult;

/* JADX INFO: loaded from: classes.dex */
public abstract class y extends e0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f34386d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Bundle f34387e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ a f34388f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(a aVar, int i10, Bundle bundle) {
        super(aVar);
        this.f34388f = aVar;
        this.f34386d = i10;
        this.f34387e = bundle;
    }

    @Override // t7.e0
    public final /* bridge */ /* synthetic */ void a() {
        a aVar = this.f34388f;
        int i10 = this.f34386d;
        if (i10 != 0) {
            aVar.E(1, null);
            Bundle bundle = this.f34387e;
            d(new ConnectionResult(i10, bundle != null ? (PendingIntent) bundle.getParcelable("pendingIntent") : null));
        } else {
            if (e()) {
                return;
            }
            aVar.E(1, null);
            d(new ConnectionResult(8, null));
        }
    }

    public abstract void d(ConnectionResult connectionResult);

    public abstract boolean e();
}
