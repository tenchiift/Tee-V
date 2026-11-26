package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.Serializable;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class ExSplashCacheBlockList implements Serializable {
    private static final String TAG = "ExSplashCacheBlockList";
    private static final long serialVersionUID = -1613230950822978151L;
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
            q.e("updateConfig:", TAG, th2);
        }
    }

    public boolean b(String str) {
        Set<String> set;
        boolean z10 = false;
        if (!TextUtils.isEmpty(str) && (set = this.packageList) != null) {
            for (String str2 : set) {
                if (!TextUtils.isEmpty(str2) && str.equals(str2)) {
                    z10 = true;
                    break;
                }
            }
            lw.b(TAG, "check result:" + z10);
        }
        return z10;
    }
}
