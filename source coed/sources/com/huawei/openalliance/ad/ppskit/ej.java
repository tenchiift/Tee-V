package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import com.huawei.android.hms.ppskit.d;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
public class ej extends bs {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f15598b = "CmdReqSdkConfig";

    public ej() {
        super("reqConfig");
    }

    @Override // com.huawei.openalliance.ad.ppskit.bs, com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public void a(Context context, String str, String str2, String str3, d dVar) throws JSONException {
        super.a(context, str, str2, str3, dVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public int b() {
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bs
    public String c() {
        return f15598b;
    }
}
