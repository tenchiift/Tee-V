package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import com.huawei.hms.dnsbackup.Address;
import com.huawei.hms.dnsbackup.DNSBackup;
import com.huawei.hms.dnsbackup.DNSResult;
import com.huawei.openalliance.ad.ppskit.lw;
import java.net.InetAddress;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class as {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18316a = "HMSDNSUtil";

    public static List<InetAddress> a(String str) {
        List addressList;
        ArrayList arrayList = new ArrayList();
        DNSResult dNSResultSyncLookupDNS = DNSBackup.DNSBackupApi.syncLookupDNS(str);
        if (dNSResultSyncLookupDNS != null && (addressList = dNSResultSyncLookupDNS.getAddressList()) != null && !addressList.isEmpty()) {
            Iterator it = addressList.iterator();
            while (it.hasNext()) {
                String address = ((Address) it.next()).getAddress();
                if (!TextUtils.isEmpty(address)) {
                    lw.a(f18316a, "ip:%s", address);
                    arrayList.add(InetAddress.getByName(address));
                }
            }
        }
        return arrayList;
    }
}
