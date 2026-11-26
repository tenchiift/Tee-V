package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.Context;
import com.huawei.openalliance.ad.ppskit.utils.ai;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.de;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class f {

    public interface a {
        void a();

        void a(boolean z10);
    }

    public static void a(Context context, long j, ai.d dVar) {
        ai.a(context, context.getString(R.string.hiad_dialog_title_tip), de.a(context, R.string.hiad_download_use_mobile_network, "hiad_download_use_mobile_network", ao.a(context, j)), context.getString(R.string.hiad_continue_download_new), context.getString(R.string.hiad_dialog_cancel), dVar);
    }

    public static void a(Context context, ai.d dVar) {
        ai.a(context, context.getString(R.string.hiad_dialog_title_tip), context.getString(R.string.hiad_whether_download), context.getString(R.string.hiad_continue_download_new), context.getString(R.string.hiad_dialog_cancel), dVar);
    }

    public static void b(Context context, long j, ai.d dVar) {
        ai.a(context, context.getString(R.string.hiad_reminder_app_over_size, Long.valueOf(j)), context.getString(R.string.hiad_download_app_via_mobile_data), context.getString(R.string.hiad_continue_download_new), context.getString(R.string.hiad_dialog_cancel), dVar);
    }

    public static void b(Context context, ai.d dVar) {
        ai.a(context, context.getString(R.string.hiad_dialog_title_tip), de.a(context, R.string.hiad_non_wifi_download_prompt, "hiad_non_wifi_download_prompt", new Object[0]), context.getString(R.string.hiad_continue_download_new), context.getString(R.string.hiad_dialog_cancel), dVar);
    }

    public static void c(Context context, ai.d dVar) {
        ai.a(context, "", context.getString(R.string.hiad_confirm_download_app), context.getString(R.string.hiad_download_install), context.getString(R.string.hiad_dialog_cancel), dVar);
    }
}
