package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Template;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateRecord;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ua implements vk {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18010a = "ua";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private kn f18011b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f18012c;

    public ua(Context context) {
        this.f18012c = context.getApplicationContext();
        this.f18011b = com.huawei.openalliance.ad.ppskit.handlers.aj.a(context);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vk
    public TemplateRecord a(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return this.f18011b.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.vk
    public void a(List<Template> list) {
        if (list == null || list.isEmpty()) {
            Log.i(f18010a, "templates is empty, don't need to save");
            return;
        }
        Iterator<Template> it = list.iterator();
        while (it.hasNext()) {
            TemplateRecord templateRecordA = tr.a(it.next());
            if (templateRecordA != null) {
                this.f18011b.a(templateRecordA);
            }
        }
    }
}
