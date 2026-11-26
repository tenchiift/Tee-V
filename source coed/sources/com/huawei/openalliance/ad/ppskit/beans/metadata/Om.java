package com.huawei.openalliance.ad.ppskit.beans.metadata;

import a0.a;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class Om implements Serializable {
    private static final long serialVersionUID = -3949617175593568464L;
    private String resourceUrl;
    private String vendorKey;
    private String verificationParameters;

    public String a() {
        return this.vendorKey;
    }

    public String b() {
        return this.resourceUrl;
    }

    public String c() {
        return this.verificationParameters;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("Om{vendorKey='");
        sb2.append(this.vendorKey);
        sb2.append("', resourceUrl='");
        sb2.append(this.resourceUrl);
        sb2.append("', verificationParameters='");
        return a.c(sb2, this.verificationParameters, "'}");
    }
}
