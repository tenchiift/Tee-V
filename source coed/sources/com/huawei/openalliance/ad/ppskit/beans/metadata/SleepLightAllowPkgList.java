package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import androidx.appcompat.widget.q;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class SleepLightAllowPkgList implements Serializable {
    private static final String TAG = "SleepLightAllowPkgList";
    private static final long serialVersionUID = -954757843135550084L;
    private Set<String> packageList = null;

    public void a(String str) {
        try {
            if (TextUtils.isEmpty(str)) {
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
        } catch (Throwable th2) {
            q.e("fromString:", TAG, th2);
        }
    }

    public boolean b(String str) {
        Set<String> set = this.packageList;
        return set != null && set.contains(str);
    }
}
