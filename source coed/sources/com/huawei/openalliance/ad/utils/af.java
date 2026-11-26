package com.huawei.openalliance.ad.utils;

import android.annotation.TargetApi;
import android.content.Context;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.provider.Settings;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.beans.metadata.Location;
import com.huawei.openalliance.ad.inter.HiAd;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class af {
    private static Location B = null;
    private static final byte[] C = new byte[0];
    private static final String Code = "LocationUtils";
    private static final int D = 2;
    private static final int F = 1;
    private static LocationManager I = null;
    private static final int L = 1;
    private static long S = -1;
    private static final long V = 30000;
    private static String Z = null;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static long f20346a = 1800000;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static volatile boolean f20347b;

    private static void B(final Context context) {
        ex.V(Code, "loc_tag sendAsyncLocation go!");
        if (I(context)) {
            S = System.currentTimeMillis();
            ex.V(Code, "update lastRefreshTime");
            g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.af.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        af.Z(context);
                    } catch (Throwable th2) {
                        ex.Z(af.Code, "loc_tag asyncLocation exception: ".concat(th2.getClass().getSimpleName()));
                    }
                }
            });
        }
    }

    private static void C(final Context context) {
        ex.Code(Code, "loc_tag getLocationByKit");
        try {
            new ae(context, new ae.a() { // from class: com.huawei.openalliance.ad.utils.af.5
                @Override // com.huawei.openalliance.ad.utils.ae.a
                public void Code() {
                    try {
                        af.V(context, 2);
                    } catch (Throwable th2) {
                        ex.V(af.Code, "onLocationAcquireFailed ex: %s", th2.getClass().getSimpleName());
                    }
                }

                @Override // com.huawei.openalliance.ad.utils.ae.a
                public void Code(android.location.Location location) {
                    try {
                        af.Code(location);
                    } catch (Throwable th2) {
                        ex.V(af.Code, "onLocationAcquired ex: %s", th2.getClass().getSimpleName());
                    }
                }
            }).Code();
        } catch (Throwable th2) {
            ex.Z(Code, "loc_tag getLocationByKit, exception = ".concat(th2.getClass().getSimpleName()));
        }
    }

    public static Location Code(Context context, RequestOptions requestOptions, Location location) {
        boolean zV = V(context, requestOptions);
        boolean z10 = false;
        ex.V(Code, "loc_tag media allow: %s", Boolean.valueOf(zV));
        com.huawei.openalliance.ad.beans.inner.b bVarF = F(context);
        if (zV && bVarF.Z()) {
            z10 = true;
        }
        Location location2 = null;
        if (!z10) {
            ex.V(Code, "loc_tag isLocationAvailable = false, return null");
        } else if (location == null) {
            B(context);
            Location location3 = B;
            if (location3 != null) {
                location2 = location3.Code();
            }
        } else {
            location2 = location.Code();
            location2.Code(Long.valueOf(System.currentTimeMillis()));
            location2.Code(1);
        }
        if (location2 == null) {
            location2 = new Location();
        }
        location2.Code(bVarF);
        return location2;
    }

    public static Location Code(android.location.Location location) {
        if (location == null) {
            return null;
        }
        synchronized (C) {
            try {
                if (B == null) {
                    B = new Location();
                }
                B.Code(Double.valueOf(location.getLongitude()));
                B.V(Double.valueOf(location.getLatitude()));
                B.Code(Long.valueOf(System.currentTimeMillis()));
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return B;
    }

    public static void Code(final Context context, RequestOptions requestOptions) {
        if (V(context, requestOptions) && I(context)) {
            if (ex.Code()) {
                ex.Code(Code, "loc_tag sendAsyncLocationByNative go!");
            }
            g.I(new Runnable() { // from class: com.huawei.openalliance.ad.utils.af.1
                @Override // java.lang.Runnable
                public void run() {
                    if (af.F(context).Z()) {
                        af.V(context, 1);
                    } else {
                        ex.V(af.Code, "loc_tag sendAsyncLocationByNative failed because switch is off");
                    }
                }
            });
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v5 */
    /* JADX WARN: Type inference failed for: r7v6, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v8 */
    private static com.huawei.openalliance.ad.beans.inner.b D(Context context) {
        ?? A;
        boolean zI = cl.Code(context).I();
        boolean zB = b(context);
        boolean z10 = false;
        try {
            A = a(context);
        } catch (Throwable th2) {
            ex.Z(Code, "loc_tag hasLocationPermission = ".concat(th2.getClass().getSimpleName()));
            A = 0;
        }
        if (ex.Code()) {
            ex.Code(Code, "loc_tag isBaseLocationSwitch = %s", Boolean.valueOf(zI));
            ex.Code(Code, "loc_tag isGpsSwitchOpen = %s", Boolean.valueOf(zB));
            ex.Code(Code, "loc_tag hasLocationPermission = %s", Boolean.valueOf((boolean) A));
        }
        com.huawei.openalliance.ad.beans.inner.b bVar = new com.huawei.openalliance.ad.beans.inner.b();
        bVar.Code(zI ? 1 : 0);
        bVar.V(zB ? 1 : 0);
        bVar.I(A);
        if (zI && zB && A != 0) {
            z10 = true;
        }
        bVar.V(z10);
        return bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static com.huawei.openalliance.ad.beans.inner.b F(Context context) {
        com.huawei.openalliance.ad.beans.inner.b bVarD = D(context);
        boolean z10 = false;
        if (bVarD.B()) {
            boolean zB = ec.Code(context).B();
            ex.Code(Code, "loc_tag isSdkServerLocationSwitch = %s", Boolean.valueOf(zB));
            z10 = zB;
        }
        bVarD.Code(z10);
        return bVarD;
    }

    private static boolean I(Context context) {
        long jAbs = Math.abs(System.currentTimeMillis() - S);
        f20346a = ec.Code(context).S();
        ex.Code(Code, "loc_tag isRefreshOk intervalRefreshTime = " + f20346a + ", intervalTime = " + jAbs);
        if (jAbs >= f20346a) {
            return true;
        }
        ex.Code(Code, "loc_tag isRefreshOk = false, too frequently (no ok)");
        return false;
    }

    private static boolean L(Context context) {
        String str;
        if (context == null) {
            str = "loc_tag isGpsSwitchOpen Context is null";
        } else {
            try {
                int i10 = Settings.Secure.getInt(context.getContentResolver(), "location_mode");
                ex.V(Code, "loc_tag isGpsSwitchOpen locationMode is " + i10);
                return i10 == 3;
            } catch (Settings.SettingNotFoundException unused) {
                str = "loc_tag isGpsSwitchOpen SettingNotFoundException";
            }
        }
        ex.Z(Code, str);
        return false;
    }

    private static boolean S(Context context) {
        boolean z10;
        try {
            Class.forName("com.huawei.hms.location.LocationServices");
            Class.forName("com.huawei.hms.location.FusedLocationProviderClient");
            z10 = true;
        } catch (Throwable unused) {
            ex.Z(Code, "loc_tag check location sdk available error");
            z10 = false;
        }
        return z10 && f.Code(context, f.I(context));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(Context context, int i10) {
        ex.Code(Code, "loc_tag getLocationByNative");
        LocationManager locationManager = (LocationManager) context.getSystemService(com.huawei.openalliance.ad.constant.av.at);
        I = locationManager;
        if (locationManager == null) {
            ex.Z(Code, "loc_tag getLocationByNative, nativeLocationManager is null, return");
            return;
        }
        List<String> providers = locationManager.getProviders(true);
        String str = "network";
        if (!providers.contains("network")) {
            str = "gps";
            if (!providers.contains("gps")) {
                ex.I(Code, "loc_tag nativeLocationProvider wrong, return");
                return;
            }
        }
        Z = str;
        if (ex.Code()) {
            ex.Code(Code, "loc_tag native location provider is: %s", Z);
        }
        try {
            String str2 = Z;
            if (str2 != null) {
                if (1 == i10) {
                    android.location.Location lastKnownLocation = I.getLastKnownLocation(str2);
                    if (lastKnownLocation == null) {
                        ex.I(Code, "loc_tag getLocationByNative, but location is null");
                        return;
                    } else {
                        ex.Code(Code, "loc_tag getLocationByNative getLastKnownLocation lat = %s, lon = %s", bf.Code(String.valueOf(lastKnownLocation.getLatitude())), bf.Code(String.valueOf(lastKnownLocation.getLongitude())));
                        Code(lastKnownLocation);
                        return;
                    }
                }
                if (2 != i10) {
                    ex.Code(Code, "loc_tag requestLocationByNative not correct type");
                    return;
                }
                ex.V(Code, "loc_tag getLocationByNative requestLocationUpdates");
                f20347b = false;
                final LocationListener locationListener = new LocationListener() { // from class: com.huawei.openalliance.ad.utils.af.3
                    @Override // android.location.LocationListener
                    public void onLocationChanged(android.location.Location location) {
                        try {
                            if (location != null) {
                                ex.Code(af.Code, "loc_tag getLocationByNative Listener lat = %s, lon = %s", bf.Code(String.valueOf(location.getLatitude())), bf.Code(String.valueOf(location.getLongitude())));
                                af.Code(location);
                            } else {
                                ex.I(af.Code, "loc_tag getLocationByNative Listener, but location is null");
                            }
                        } catch (Throwable th2) {
                            ex.V(af.Code, "onLocationChanged ex: %s", th2.getClass().getSimpleName());
                        }
                        af.V(this);
                    }

                    @Override // android.location.LocationListener
                    public void onProviderDisabled(String str3) {
                        ex.Code(af.Code, "loc_tag getLocationByNative onProviderDisabled");
                        af.V(this);
                    }

                    @Override // android.location.LocationListener
                    public void onProviderEnabled(String str3) {
                        ex.Code(af.Code, "loc_tag getLocationByNative onProviderEnabled");
                        af.V(this);
                    }

                    @Override // android.location.LocationListener
                    public void onStatusChanged(String str3, int i11, Bundle bundle) {
                        ex.Code(af.Code, "loc_tag getLocationByNative onStatusChanged");
                        af.V(this);
                    }
                };
                I.requestSingleUpdate(Z, locationListener, Looper.getMainLooper());
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.utils.af.4
                    @Override // java.lang.Runnable
                    public void run() {
                        if (af.f20347b) {
                            return;
                        }
                        af.V(locationListener);
                    }
                }, V);
            }
        } catch (Throwable th2) {
            ex.Z(Code, "loc_tag getLocationByNative, exception = ".concat(th2.getClass().getSimpleName()));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(LocationListener locationListener) {
        if (f20347b || I == null || locationListener == null) {
            return;
        }
        ex.V(Code, "loc_tag remove native location updates");
        try {
            I.removeUpdates(locationListener);
        } catch (Throwable th2) {
            ex.V(Code, "loc_tag remove native location updates ex: %s", th2.getClass().getSimpleName());
        }
        f20347b = true;
    }

    private static boolean V() {
        return Build.VERSION.SDK_INT >= 23;
    }

    private static boolean V(Context context, RequestOptions requestOptions) {
        Boolean boolI;
        if (requestOptions == null || requestOptions.I() == null) {
            RequestOptions requestConfiguration = HiAd.getInstance(context).getRequestConfiguration();
            if (requestConfiguration == null || requestConfiguration.I() == null) {
                return true;
            }
            boolI = requestConfiguration.I();
        } else {
            boolI = requestOptions.I();
        }
        return boolI.booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void Z(Context context) {
        if (S(context)) {
            ex.V(Code, "loc_tag asyncLocation has location-sdk");
            try {
                C(context);
                return;
            } catch (Throwable th2) {
                ex.I(Code, "loc_tag get location by kit error, ".concat(th2.getClass().getSimpleName()));
                ex.Code(5, th2);
            }
        } else {
            ex.V(Code, "loc_tag asyncLocation has not location-sdk");
        }
        V(context, 2);
    }

    @TargetApi(23)
    private static boolean a(Context context) {
        if (context == null) {
            return false;
        }
        if (!V()) {
            return true;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add("android.permission.ACCESS_FINE_LOCATION");
        arrayList.add("android.permission.ACCESS_COARSE_LOCATION");
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            if (!ao.Code(context, (String) obj)) {
                return false;
            }
        }
        return true;
    }

    private static boolean b(Context context) {
        try {
            return L(context);
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("get location service switch exception: ", Code, th2);
            return false;
        }
    }
}
