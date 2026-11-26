package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.utils.br;
import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class AdSource implements Serializable {
    private static final long serialVersionUID = 30457300;
    private int displayPosition;
    private String dspLogo;
    private String dspName;

    public static AdSource a(List<AdSource> list) {
        if (br.a(list)) {
            return null;
        }
        for (AdSource adSource : list) {
            if (a(adSource)) {
                return adSource;
            }
        }
        return null;
    }

    private static boolean a(AdSource adSource) {
        return adSource != null && adSource.c() == 1;
    }

    public static AdSource b(List<AdSource> list) {
        if (br.a(list)) {
            return null;
        }
        for (AdSource adSource : list) {
            if (b(adSource)) {
                return adSource;
            }
        }
        return null;
    }

    private static boolean b(AdSource adSource) {
        return adSource != null && adSource.c() == 2;
    }

    public String a() {
        return this.dspName;
    }

    public void a(int i10) {
        this.displayPosition = i10;
    }

    public void a(String str) {
        this.dspName = str;
    }

    public String b() {
        return this.dspLogo;
    }

    public void b(String str) {
        this.dspLogo = str;
    }

    public int c() {
        return this.displayPosition;
    }
}
