package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.location.Address;
import android.location.Geocoder;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.metadata.PoiInfo;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class aq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18310a = "GeoLocationUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static long f18311b = -1;

    public static Address a(Context context, double d10, double d11, Locale locale) {
        List<Address> fromLocation;
        if (context == null) {
            return null;
        }
        try {
            fromLocation = new Geocoder(context, locale).getFromLocation(d11, d10, 1);
        } catch (Throwable th2) {
            lw.c(f18310a, "get geo ex:%s", th2.getClass().getSimpleName());
            fromLocation = null;
        }
        if (br.a(fromLocation)) {
            return null;
        }
        return fromLocation.get(0);
    }

    public static Address a(Context context, Double d10, Double d11) {
        if (d10 == null || d11 == null) {
            return null;
        }
        return a(context, d10.doubleValue(), d11.doubleValue(), Locale.getDefault());
    }

    public static com.huawei.openalliance.ad.ppskit.beans.metadata.Address a(Address address) {
        if (address == null) {
            return null;
        }
        com.huawei.openalliance.ad.ppskit.beans.metadata.Address address2 = new com.huawei.openalliance.ad.ppskit.beans.metadata.Address();
        address2.a(address.getCountryCode());
        address2.b(de.d(address.getAdminArea()));
        address2.c(de.d(address.getLocality()));
        address2.d(de.d(address.getSubLocality()));
        address2.e(de.d(address.getSubAdminArea()));
        address2.f(de.d(address.getThoroughfare()));
        address2.g(de.d(address.getSubThoroughfare()));
        address2.h(de.d(address.getFeatureName()));
        address2.i(address.getLocale().toString());
        return address2;
    }

    public static String a(Context context, String str, Location location) {
        PoiInfo poiInfoB = b(context, str, location);
        if (poiInfoB == null) {
            return "";
        }
        String strB = bq.b(poiInfoB);
        lw.a(f18310a, "getPoi, result: %s", dp.a(strB));
        return k.a(com.huawei.openalliance.ad.ppskit.constant.aw.jj, strB);
    }

    private static boolean a(Context context) {
        if (context == null) {
            return false;
        }
        boolean zAP = ConfigSpHandler.a(context).aP();
        lw.a(f18310a, "poi enable: %s", Boolean.valueOf(zAP));
        return zAP;
    }

    public static boolean a(Context context, String str) {
        if (context == null) {
            return false;
        }
        if (com.huawei.openalliance.ad.ppskit.handlers.af.a(context).ar(str)) {
            return true;
        }
        lw.b(f18310a, "collect geoinfo switch off");
        return false;
    }

    private static PoiInfo b(Context context, String str, Location location) {
        Object obj;
        PoiInfo poiInfo = null;
        if (location != null) {
            try {
                if (location.h() && b(context, str) && a(context)) {
                    f18311b = System.currentTimeMillis();
                    Address addressA = a(context, location.b().doubleValue(), location.c().doubleValue(), Locale.ENGLISH);
                    if (addressA != null && !TextUtils.isEmpty(addressA.getCountryCode())) {
                        PoiInfo poiInfo2 = new PoiInfo();
                        try {
                            poiInfo2.a(addressA.getCountryCode());
                            poiInfo2.b(addressA.getAdminArea());
                            poiInfo2.c(addressA.getLocality());
                            return poiInfo2;
                        } catch (Throwable th2) {
                            obj = th2;
                            poiInfo = poiInfo2;
                            lw.b(f18310a, "getPoi ex：%s", obj.getClass().getSimpleName());
                            return poiInfo;
                        }
                    }
                }
            } catch (Throwable th3) {
                obj = th3;
            }
        }
        return poiInfo;
    }

    private static boolean b(Context context, String str) {
        long jCurrentTimeMillis = System.currentTimeMillis() - f18311b;
        long jAm = com.huawei.openalliance.ad.ppskit.handlers.af.a(context).am(str);
        lw.a(f18310a, "refresh interval: %s, interval: %s", Long.valueOf(jAm), Long.valueOf(jCurrentTimeMillis));
        if (jCurrentTimeMillis > jAm) {
            lw.a(f18310a, "refresh poi");
            return true;
        }
        lw.a(f18310a, "not refresh poi");
        return false;
    }
}
