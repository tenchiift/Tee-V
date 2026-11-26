package com.huawei.openalliance.ad.ppskit.net.http;

import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.af;
import com.huawei.openalliance.ad.ppskit.utils.as;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.net.InetAddress;
import java.util.ArrayList;
import java.util.List;
import okhttp3.Dns;

/* JADX INFO: loaded from: classes3.dex */
public class j implements Dns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17148a = "OkHttpDNS";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Dns f17149b = Dns.SYSTEM;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f17150c;

    public j(boolean z10) {
        this.f17150c = z10;
    }

    @Override // okhttp3.Dns
    public List<InetAddress> lookup(String str) {
        lw.a(f17148a, "lookup for :%s", de.b(str));
        List<InetAddress> arrayList = new ArrayList<>();
        if (this.f17150c) {
            if (af.b()) {
                arrayList = as.a(str);
            } else if (af.a()) {
                arrayList = af.a(str);
            }
            if (!arrayList.isEmpty()) {
                return arrayList;
            }
        }
        return f17149b.lookup(str);
    }
}
