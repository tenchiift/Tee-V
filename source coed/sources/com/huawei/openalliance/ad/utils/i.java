package com.huawei.openalliance.ad.utils;

import android.content.Context;
import android.content.res.Resources;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class i {
    private static final String Code = "CNStrUtil";

    private static String Code(long j) {
        float f10 = (j * 1.0f) / 1048576.0f;
        if (f10 < 0.1f) {
            f10 = 0.1f;
        }
        return String.format(Locale.getDefault(), "%.1f", Float.valueOf(f10));
    }

    public static String Code(Context context, int i10, String str, Object... objArr) {
        Resources resources = context.getResources();
        String string = null;
        try {
            if (cl.Code(context).Code()) {
                int identifier = resources.getIdentifier(str + "_zh", "string", context.getPackageName());
                string = objArr != null ? resources.getString(identifier, objArr) : resources.getString(identifier);
            }
        } catch (RuntimeException e10) {
            e = e10;
            ex.Z(Code, "getChinaString ".concat(e.getClass().getSimpleName()));
        } catch (Exception e11) {
            e = e11;
            ex.Z(Code, "getChinaString ".concat(e.getClass().getSimpleName()));
        }
        if (string == null) {
            return (objArr == null || objArr.length <= 0) ? resources.getString(i10) : resources.getString(i10, objArr);
        }
        return string;
    }

    public static String Code(Context context, long j) {
        if (context == null) {
            return "";
        }
        return context.getString(R.string.hiad_data_size_prompt, Code(j));
    }
}
