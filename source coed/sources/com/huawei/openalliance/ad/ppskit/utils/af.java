package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.framework.network.restclient.dnkeeper.DNKeeperManager;
import com.huawei.hms.framework.network.restclient.dnkeeper.RequestHost;
import com.huawei.hms.framework.network.restclient.hwhttp.dns.DnsResult;
import com.huawei.hms.network.ShareNetworkKit;
import com.huawei.openalliance.ad.ppskit.lw;
import java.net.InetAddress;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class af {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18154a = "DNSUtil";

    public static List<InetAddress> a(String str) {
        List addressList;
        lw.b(f18154a, "lookup:" + dp.a(str));
        ArrayList arrayList = new ArrayList();
        DnsResult dnsResultQueryIpsSync = DNKeeperManager.getInstance().queryIpsSync(new RequestHost(str));
        if (dnsResultQueryIpsSync != null && (addressList = dnsResultQueryIpsSync.getAddressList()) != null && !addressList.isEmpty()) {
            Iterator it = addressList.iterator();
            while (it.hasNext()) {
                String value = ((DnsResult.Address) it.next()).getValue();
                if (!TextUtils.isEmpty(value)) {
                    lw.a(f18154a, "ip:%s", value);
                    arrayList.add(InetAddress.getByName(value));
                }
            }
        }
        return arrayList;
    }

    public static void a(Context context) {
        try {
            if (c()) {
                lw.b(f18154a, "init DNKeeper");
                DNKeeperManager.getInstance().init(context.getApplicationContext());
            }
        } catch (Throwable th2) {
            lw.c(f18154a, "init DNKeeper error: %s", th2.getClass().getSimpleName());
        }
    }

    public static boolean a() {
        try {
            Class.forName("com.huawei.hms.framework.network.restclient.dnkeeper.DNKeeperManager");
            return true;
        } catch (Throwable unused) {
            lw.c(f18154a, "check DNKeeperManager available error");
            return false;
        }
    }

    public static void b(String str) {
        if (a()) {
            DNKeeperManager.getInstance().removeCache(str);
        }
    }

    public static boolean b() {
        try {
            Class.forName("com.huawei.hms.dnsbackup.DNSBackup");
            return true;
        } catch (Throwable unused) {
            lw.c(f18154a, "check DNSBackup available error");
            return false;
        }
    }

    private static boolean c() {
        if (!a()) {
            return false;
        }
        boolean zIsInit = ShareNetworkKit.isInit();
        lw.b(f18154a, "ShareNetworkKit: %s", Boolean.valueOf(zIsInit));
        return zIsInit;
    }
}
