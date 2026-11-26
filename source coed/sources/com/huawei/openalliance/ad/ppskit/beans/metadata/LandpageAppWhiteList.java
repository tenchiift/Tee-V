package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import androidx.appcompat.widget.q;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class LandpageAppWhiteList implements Serializable {
    private static final String ALLOW = "-1";
    private static final String REJECT = "-2";
    private static final String TAG = "LandpageAppWhiteList";
    private static final long serialVersionUID = -1613710950822978059L;
    private String type = "-1";
    private Set<String> packageList = null;
    private Map<String, Boolean> promptMap = new HashMap();

    public List<String> a() {
        return this.packageList == null ? new ArrayList() : new ArrayList(this.packageList);
    }

    public void a(String str) {
        try {
            if (TextUtils.isEmpty(str)) {
                return;
            }
            if (REJECT.equals(str)) {
                this.type = REJECT;
                return;
            }
            if ("-1".equals(str)) {
                this.type = "-1";
                return;
            }
            if (this.packageList == null) {
                this.packageList = new HashSet();
            }
            this.packageList.clear();
            String[] strArrSplit = str.split(",");
            int length = strArrSplit.length;
            if (length > 0) {
                for (int i10 = 0; i10 < length; i10++) {
                    if (!TextUtils.isEmpty(strArrSplit[i10])) {
                        this.packageList.add(strArrSplit[i10]);
                    }
                }
            }
            if (this.packageList.size() > 0) {
                this.type = null;
            }
        } catch (Throwable th2) {
            q.e("fromString:", TAG, th2);
        }
    }

    public void a(String str, boolean z10) {
        this.promptMap.put(str, Boolean.valueOf(z10));
    }

    public Map<String, Boolean> b() {
        return this.promptMap;
    }

    public boolean b(String str) {
        if ("-1".equals(this.type)) {
            return true;
        }
        if (REJECT.equals(this.type)) {
            return false;
        }
        Set<String> set = this.packageList;
        return set == null || set.contains(str);
    }

    public Boolean c(String str) {
        return this.promptMap.get(str);
    }
}
