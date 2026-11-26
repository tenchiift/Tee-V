package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import java.io.Serializable;

/* JADX INFO: loaded from: classes3.dex */
public class DefaultTemplate implements Serializable {
    private static final String INVALID_ID = "-1";
    private static final long serialVersionUID = 3193003283515036853L;
    private String defTptId;
    private Integer tptFcCtl;

    public String a() {
        return this.defTptId;
    }

    public void a(Integer num) {
        this.tptFcCtl = num;
    }

    public void a(String str) {
        this.defTptId = str;
    }

    public Integer b() {
        return this.tptFcCtl;
    }

    public boolean c() {
        return (TextUtils.isEmpty(this.defTptId) || "-1".equals(this.defTptId)) ? false : true;
    }
}
