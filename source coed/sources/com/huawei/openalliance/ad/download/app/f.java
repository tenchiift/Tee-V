package com.huawei.openalliance.ad.download.app;

import android.content.Context;
import com.huawei.hms.ads.base.R;
import com.huawei.openalliance.ad.utils.ax;

/* JADX INFO: loaded from: classes3.dex */
public abstract class f {
    public static void Code(Context context, long j, com.huawei.openalliance.ad.utils.n.a aVar) {
        com.huawei.openalliance.ad.utils.n.Code(context, context.getString(R.string.hiad_reminder_app_over_size, Long.valueOf(j)), context.getString(R.string.hiad_download_app_via_mobile_data), context.getString(R.string.hiad_continue_download_new), context.getString(R.string.hiad_dialog_cancel), aVar);
    }

    public static void Code(Context context, com.huawei.openalliance.ad.utils.n.a aVar) {
        com.huawei.openalliance.ad.utils.n.Code(context, "", context.getString(R.string.hiad_confirm_download_app), context.getString(R.string.hiad_download_install), context.getString(R.string.hiad_dialog_cancel), aVar);
    }

    public static void V(Context context, long j, com.huawei.openalliance.ad.utils.n.a aVar) {
        com.huawei.openalliance.ad.utils.n.Code(context, context.getString(R.string.hiad_dialog_title_tip), com.huawei.openalliance.ad.utils.i.Code(context, R.string.hiad_download_use_mobile_network, "hiad_download_use_mobile_network", ax.Code(context, j)), context.getString(R.string.hiad_continue_download_new), context.getString(R.string.hiad_dialog_cancel), aVar);
    }
}
