package dc;

import ah.s0;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes3.dex */
public class a0 extends s0 {
    public static int c(int i10) {
        if (i10 < 0) {
            return i10;
        }
        if (i10 < 3) {
            return i10 + 1;
        }
        return i10 < 1073741824 ? (int) ((i10 / 0.75f) + 1.0f) : NetworkUtil.UNAVAILABLE;
    }
}
