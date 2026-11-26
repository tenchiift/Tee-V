package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.location.Location;
import android.os.Looper;
import com.huawei.hmf.tasks.Task;
import com.huawei.hms.ads.ex;
import com.huawei.hms.location.FusedLocationProviderClient;
import com.huawei.hms.location.LocationAvailability;
import com.huawei.hms.location.LocationCallback;
import com.huawei.hms.location.LocationRequest;
import com.huawei.hms.location.LocationResult;
import com.huawei.hms.location.LocationServices;

/* JADX INFO: loaded from: classes3.dex */
public class ae {
    private static final long B = 5000;
    private static final String I = "LocationUtils";
    private static final long Z = 30000;
    private FusedLocationProviderClient C;
    LocationCallback Code;
    private volatile boolean F = false;
    private a S;
    LocationRequest V;

    public interface a {
        void Code();

        void Code(Location location);
    }

    public ae(Context context, final a aVar) {
        if (context == null || aVar == null) {
            return;
        }
        this.S = aVar;
        this.C = LocationServices.getFusedLocationProviderClient(context);
        LocationRequest locationRequest = new LocationRequest();
        this.V = locationRequest;
        locationRequest.setPriority(100);
        this.V.setNumUpdates(1);
        this.V.setInterval(5000L);
        this.Code = new LocationCallback() { // from class: com.huawei.openalliance.ad.utils.ae.1
            public void onLocationAvailability(LocationAvailability locationAvailability) {
                if (locationAvailability != null) {
                    ex.Code(ae.I, "loc_tag onLocationResult onLocationAvailability isLocationAvailable: %s", Boolean.valueOf(locationAvailability.isLocationAvailable()));
                }
            }

            public void onLocationResult(LocationResult locationResult) {
                String str;
                ex.Code(ae.I, "loc_tag getLocationByKit onLocationResult-callback");
                if (locationResult == null) {
                    str = "loc_tag getLocationByKit onLocationResult-callback is null";
                } else {
                    if (!ad.Code(locationResult.getLocations())) {
                        Location location = (Location) locationResult.getLocations().get(0);
                        if (location != null) {
                            ex.Code(ae.I, "loc_tag getLocationByKit onLocationResult-callback lat = " + bf.Code(String.valueOf(location.getLatitude())) + ", lon = " + bf.Code(String.valueOf(location.getLongitude())));
                            aVar.Code(location);
                        } else {
                            str = "loc_tag getLocationByKit onLocationResult-callback location is null";
                        }
                        ae.this.F = true;
                    }
                    str = "loc_tag getLocationByKit onLocationResult-callback getLocations() is wrong";
                }
                ex.I(ae.I, str);
                aVar.Code();
                ae.this.F = true;
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        if (this.F) {
            return;
        }
        try {
            Task taskRemoveLocationUpdates = this.C.removeLocationUpdates(this.Code);
            ea.c<Void> cVar = new ea.c<Void>() { // from class: com.huawei.openalliance.ad.utils.ae.6
                @Override // ea.c
                /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
                public void onSuccess(Void r10) {
                    ex.Code(ae.I, "loc_tag removeLocationUpdates onSuccess");
                    ae.this.F = true;
                }
            };
            fa.f fVar = (fa.f) taskRemoveLocationUpdates;
            fVar.getClass();
            ea.e eVar = ea.e.f22455c;
            fVar.e(new fa.e(eVar.f22457b, cVar));
            ((fa.f) taskRemoveLocationUpdates).e(new fa.c(eVar.f22457b, new ea.b() { // from class: com.huawei.openalliance.ad.utils.ae.5
                @Override // ea.b
                public void onFailure(Exception exc) {
                    ex.Code(ae.I, "loc_tag removeLocationUpdates onFailure:%s", exc.getClass().getSimpleName());
                    ae.this.F = false;
                }
            }));
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("loc_tag removeLocationUpdates encounter exception:", I, th2);
        }
    }

    public void Code() {
        if (this.C == null) {
            return;
        }
        this.F = false;
        Task taskRequestLocationUpdates = this.C.requestLocationUpdates(this.V, this.Code, Looper.getMainLooper());
        ea.c<Void> cVar = new ea.c<Void>() { // from class: com.huawei.openalliance.ad.utils.ae.3
            @Override // ea.c
            /* JADX INFO: renamed from: Code, reason: merged with bridge method [inline-methods] */
            public void onSuccess(Void r10) {
                ex.V(ae.I, "loc_tag requestLocationUpdates onSuccess");
            }
        };
        fa.f fVar = (fa.f) taskRequestLocationUpdates;
        fVar.getClass();
        ea.e eVar = ea.e.f22455c;
        fVar.e(new fa.e(eVar.f22457b, cVar));
        ((fa.f) taskRequestLocationUpdates).e(new fa.c(eVar.f22457b, new ea.b() { // from class: com.huawei.openalliance.ad.utils.ae.2
            @Override // ea.b
            public void onFailure(Exception exc) {
                ex.Z(ae.I, "loc_tag requestLocationUpdates onFailure");
                ae.this.S.Code();
                ae.this.F = true;
            }
        }));
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.utils.ae.4
            @Override // java.lang.Runnable
            public void run() {
                if (ae.this.F) {
                    return;
                }
                ae.this.V();
            }
        }, Z);
    }
}
