package androidx.appcompat.app;

import android.content.Context;
import android.location.LocationManager;

/* JADX INFO: loaded from: classes.dex */
public final class b0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static b0 f1369d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1370a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LocationManager f1371b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f1372c = new a();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f1373a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f1374b;
    }

    public b0(Context context, LocationManager locationManager) {
        this.f1370a = context;
        this.f1371b = locationManager;
    }
}
