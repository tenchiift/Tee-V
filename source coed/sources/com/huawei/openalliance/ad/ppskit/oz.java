package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
public class oz extends ox {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17236a = "JsonBeanConverter";

    @Override // com.huawei.openalliance.ad.ppskit.pa
    public String a() {
        return "application/json";
    }

    @Override // com.huawei.openalliance.ad.ppskit.ox
    public String a(Object obj) throws JSONException {
        if (obj == null) {
            return "";
        }
        try {
            return bq.a(obj);
        } catch (JSONException e10) {
            lw.c(f17236a, "convert json JSONException!");
            throw e10;
        }
    }
}
