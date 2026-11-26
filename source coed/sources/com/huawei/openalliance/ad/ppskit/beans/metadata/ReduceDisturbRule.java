package com.huawei.openalliance.ad.ppskit.beans.metadata;

import com.huawei.openalliance.ad.ppskit.beans.base.RspBean;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ReduceDisturbRule extends RspBean {
    private static final String TAG = "ReduceDisturbRule";
    private List<Rule> ruleList;
    private long timeStamp;

    public long a() {
        return this.timeStamp;
    }

    public void a(long j) {
        this.timeStamp = j;
    }

    public void a(List<Rule> list) {
        this.ruleList = list;
    }

    public List<Rule> b() {
        return this.ruleList;
    }
}
