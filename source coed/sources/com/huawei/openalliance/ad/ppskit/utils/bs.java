package com.huawei.openalliance.ad.ppskit.utils;

import android.annotation.TargetApi;
import android.content.Context;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.provider.Settings;
import com.huawei.openalliance.ad.ppskit.beans.inner.LocationSwitches;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.parameter.RequestOptions;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class bs {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18463a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18464b = "LocationUtils";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final long f18465c = 30000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static LocationManager f18466d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static String f18467e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static volatile Location f18468f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f18469g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f18470h = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f18471i = 2;
    private static long j = -1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static long f18472k = 1800000;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static volatile boolean f18473l;

    public static int a(Context context) {
        return d(context) ? 1 : 0;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0025  */
    public static Location a(Context context, String str) {
        Location locationA;
        LocationSwitches locationSwitchesB = b(context, str);
        if (locationSwitchesB.c()) {
            d(context, str);
            b(context);
            locationA = f18468f != null ? f18468f.a() : null;
            if (locationA == null) {
                locationA = new Location();
            }
            locationA.a(locationSwitchesB);
            return locationA;
        }
        lw.b(f18464b, "loc_tag isLocationAvailable = false, return null");
        if (locationA == null) {
            locationA = new Location();
        }
        locationA.a(locationSwitchesB);
        return locationA;
    }

    public static Location a(Context context, String str, RequestOptions requestOptions, Location location) {
        android.location.Location lastKnownLocation;
        if (!a(requestOptions) || !b(context, str).c()) {
            return null;
        }
        if (location != null) {
            return location;
        }
        try {
            LocationManager locationManager = (LocationManager) context.getSystemService(com.huawei.openalliance.ad.constant.av.at);
            f18466d = locationManager;
            if (locationManager == null) {
                lw.d(f18464b, "loc_tag getLocationByNative, nativeLocationManager is null, return");
                return null;
            }
            List<String> providers = locationManager.getProviders(true);
            if (providers.contains("network")) {
                f18467e = "network";
            } else {
                if (!providers.contains("gps")) {
                    lw.c(f18464b, "loc_tag nativeLocationProvider wrong, return");
                    return null;
                }
                f18467e = "gps";
            }
            if (lw.a()) {
                lw.a(f18464b, "loc_tag native location provider is: %s", f18467e);
            }
            String str2 = f18467e;
            if (str2 != null && (lastKnownLocation = f18466d.getLastKnownLocation(str2)) != null) {
                Location location2 = new Location();
                location2.a(Double.valueOf(lastKnownLocation.getLongitude()));
                location2.b(Double.valueOf(lastKnownLocation.getLatitude()));
                location2.a(Long.valueOf(System.currentTimeMillis()));
                if (lw.a()) {
                    lw.a(f18464b, "getLastKnownLocation lat: %s, lon: %s", dp.a(String.valueOf(location2.c())), dp.a(String.valueOf(location2.b())));
                }
                return location2;
            }
            return null;
        } catch (Throwable th2) {
            a9.b.f("loc_tag getLocationByNative, exception = ", f18464b, th2);
        }
    }

    private static boolean a() {
        return Build.VERSION.SDK_INT >= 23;
    }

    public static boolean a(Context context, String str, RequestOptions requestOptions) {
        return a(requestOptions) && b(context, str).c();
    }

    public static boolean a(RequestOptions requestOptions) {
        if (requestOptions == null || requestOptions.p() == null) {
            return true;
        }
        return requestOptions.p().booleanValue();
    }

    public static LocationSwitches b(Context context, String str) {
        boolean zD;
        boolean zI = com.huawei.openalliance.ad.ppskit.s.a(context).i();
        boolean zE = e(context);
        boolean z10 = false;
        try {
            zD = d(context);
        } catch (Throwable th2) {
            a9.b.f("loc_tag hasLocationPermission = ", f18464b, th2);
            zD = false;
        }
        if (lw.a()) {
            lw.a(f18464b, "loc_tag isBaseLocationSwitch = %s", Boolean.valueOf(zI));
            lw.a(f18464b, "loc_tag isGpsSwitchOpen = %s", Boolean.valueOf(zE));
            lw.a(f18464b, "loc_tag hasLocationPermission = %s", Boolean.valueOf(zD));
        }
        if (zI && zE && zD) {
            boolean zAk = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).ak(str);
            lw.a(f18464b, "loc_tag isSdkServerLocationSwitch = %s", Boolean.valueOf(zAk));
            z10 = zAk;
        }
        LocationSwitches locationSwitches = new LocationSwitches();
        locationSwitches.a(zI ? 1 : 0);
        locationSwitches.b(zE ? 1 : 0);
        locationSwitches.a(z10);
        return locationSwitches;
    }

    private static void b(Context context) {
        if (f18468f == null) {
            if (lw.a()) {
                lw.a(f18464b, "restoreLastKnownLocation");
            }
            Location locationAB = ConfigSpHandler.a(context).aB();
            if (locationAB != null) {
                f18468f = locationAB;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final Context context, int i10) {
        lw.a(f18464b, "loc_tag getLocationByNative");
        LocationManager locationManager = (LocationManager) context.getSystemService(com.huawei.openalliance.ad.constant.av.at);
        f18466d = locationManager;
        if (locationManager == null) {
            lw.d(f18464b, "loc_tag getLocationByNative, nativeLocationManager is null, return");
            return;
        }
        List<String> providers = locationManager.getProviders(true);
        String str = "network";
        if (!providers.contains("network")) {
            str = "gps";
            if (!providers.contains("gps")) {
                lw.c(f18464b, "loc_tag nativeLocationProvider wrong, return");
                return;
            }
        }
        f18467e = str;
        if (lw.a()) {
            lw.a(f18464b, "loc_tag native location provider is: %s", f18467e);
        }
        try {
            String str2 = f18467e;
            if (str2 != null) {
                if (1 == i10) {
                    android.location.Location lastKnownLocation = f18466d.getLastKnownLocation(str2);
                    if (lastKnownLocation == null) {
                        lw.c(f18464b, "loc_tag getLocationByNative, but location is null");
                        return;
                    } else {
                        lw.a(f18464b, "loc_tag getLocationByNative getLastKnownLocation lat = %s, lon = %s", dp.a(String.valueOf(lastKnownLocation.getLatitude())), dp.a(String.valueOf(lastKnownLocation.getLongitude())));
                        b(context, lastKnownLocation);
                        return;
                    }
                }
                if (2 != i10) {
                    lw.a(f18464b, "loc_tag requestLocationByNative not correct type");
                    return;
                }
                lw.b(f18464b, "loc_tag getLocationByNative requestLocationUpdates");
                f18473l = false;
                final LocationListener locationListener = new LocationListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.bs.2
                    @Override // android.location.LocationListener
                    public void onLocationChanged(android.location.Location location) {
                        try {
                            if (location != null) {
                                lw.a(bs.f18464b, "loc_tag getLocationByNative Listener lat =  %s, lon = %s", dp.a(String.valueOf(location.getLatitude())), dp.a(String.valueOf(location.getLongitude())));
                                bs.b(context, location);
                            } else {
                                lw.c(bs.f18464b, "loc_tag getLocationByNative Listener, but location is null");
                            }
                        } catch (Throwable th2) {
                            lw.c(bs.f18464b, "onLocationChanged ex: %s", th2.getClass().getSimpleName());
                        }
                        bs.b(this);
                    }

                    @Override // android.location.LocationListener
                    public void onProviderDisabled(String str3) {
                        lw.a(bs.f18464b, "loc_tag getLocationByNative onProviderDisabled");
                        bs.b(this);
                    }

                    @Override // android.location.LocationListener
                    public void onProviderEnabled(String str3) {
                        lw.a(bs.f18464b, "loc_tag getLocationByNative onProviderEnabled");
                        bs.b(this);
                    }

                    @Override // android.location.LocationListener
                    public void onStatusChanged(String str3, int i11, Bundle bundle) {
                        lw.a(bs.f18464b, "loc_tag getLocationByNative onStatusChanged");
                        bs.b(this);
                    }
                };
                f18466d.requestSingleUpdate(f18467e, locationListener, Looper.getMainLooper());
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bs.3
                    @Override // java.lang.Runnable
                    public void run() {
                        bs.b(locationListener);
                    }
                }, f18465c);
            }
        } catch (Throwable th2) {
            a9.b.f("loc_tag getLocationByNative, exception = ", f18464b, th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(Context context, android.location.Location location) {
        if (location == null) {
            return;
        }
        synchronized (f18469g) {
            try {
                if (f18468f == null) {
                    f18468f = new Location();
                }
                f18468f.a(Double.valueOf(location.getLongitude()));
                f18468f.b(Double.valueOf(location.getLatitude()));
                f18468f.a(Long.valueOf(System.currentTimeMillis()));
                ConfigSpHandler.a(context).a(f18468f);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(LocationListener locationListener) {
        if (f18473l || f18466d == null || locationListener == null) {
            return;
        }
        lw.b(f18464b, "loc_tag remove native location updates");
        try {
            f18466d.removeUpdates(locationListener);
        } catch (Throwable th2) {
            lw.b(f18464b, "loc_tag remove native location updates ex: %s", th2.getClass().getSimpleName());
        }
        f18473l = true;
    }

    private static boolean c(Context context) {
        String str;
        if (context == null) {
            str = "loc_tag isGpsSwitchOpen Context is null";
        } else {
            try {
                int i10 = Settings.Secure.getInt(context.getContentResolver(), "location_mode");
                lw.b(f18464b, "loc_tag isGpsSwitchOpen locationMode is " + i10);
                return i10 == 3;
            } catch (Settings.SettingNotFoundException unused) {
                str = "loc_tag isGpsSwitchOpen SettingNotFoundException";
            }
        }
        lw.d(f18464b, str);
        return false;
    }

    private static boolean c(Context context, String str) {
        long jAbs = Math.abs(System.currentTimeMillis() - j);
        f18472k = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).am(str);
        lw.a(f18464b, "loc_tag isRefreshOk intervalRefreshTime = " + f18472k + ", intervalTime = " + jAbs);
        if (jAbs >= f18472k) {
            return true;
        }
        lw.a(f18464b, "loc_tag isRefreshOk = false, too frequently (no ok)");
        return false;
    }

    private static void d(final Context context, String str) {
        if (c(context, str)) {
            j = System.currentTimeMillis();
            lw.a(f18464b, "update lastRefreshTime");
            r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bs.1
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        bs.b(context, 2);
                    } catch (Throwable th2) {
                        a9.b.f("loc_tag asyncLocation exception: ", bs.f18464b, th2);
                    }
                }
            });
        }
    }

    @TargetApi(23)
    private static boolean d(Context context) {
        if (context == null) {
            return false;
        }
        if (!a()) {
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
            if (!cm.a(context, (String) obj)) {
                return false;
            }
        }
        return true;
    }

    private static boolean e(Context context) {
        return c(context);
    }
}
