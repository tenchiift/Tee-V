package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.MotionData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.d;

/* JADX INFO: loaded from: classes3.dex */
public class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18863a = "TDownloadUtil";

    public static boolean a(Context context, ContentRecord contentRecord) {
        String str;
        lw.a(f18863a, "checkAndDownloadContent");
        if (contentRecord == null) {
            str = "content is null";
        } else {
            if (!com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.aW())) {
                ip ipVarA = im.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.ht);
                final kg kgVarA = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
                boolean z10 = true;
                for (final Asset asset : contentRecord.aW()) {
                    if (asset != null && asset.e() != null && !com.huawei.openalliance.ad.ppskit.utils.ao.c(ipVarA.c(context, ipVarA.d(context, asset.e().a())))) {
                        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.v.1
                            @Override // java.lang.Runnable
                            public void run() {
                                SourceParam sourceParamB = v.b(asset);
                                if (sourceParamB != null) {
                                    sourceParamB.c(true);
                                    sourceParamB.e(com.huawei.openalliance.ad.ppskit.constant.aw.ht);
                                    d dVarA = kgVarA.a(sourceParamB);
                                    if (dVarA == null || TextUtils.isEmpty(dVarA.a())) {
                                        lw.b(v.f18863a, "down asset failed");
                                    }
                                }
                            }
                        });
                        z10 = false;
                    }
                }
                if (contentRecord.aX() != null && !com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.aX().c())) {
                    for (final MotionData motionData : contentRecord.aX().c()) {
                        if (motionData != null && !com.huawei.openalliance.ad.ppskit.utils.ao.c(ipVarA.c(context, ipVarA.d(context, motionData.g())))) {
                            com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.v.2
                                @Override // java.lang.Runnable
                                public void run() {
                                    d dVarA = kgVarA.a(v.b(motionData));
                                    if (dVarA == null || TextUtils.isEmpty(dVarA.a())) {
                                        lw.b(v.f18863a, "down motion failed %s", dVarA);
                                    }
                                }
                            });
                            z10 = false;
                        }
                    }
                }
                lw.b(f18863a, "result: %s", Boolean.valueOf(z10));
                return z10;
            }
            str = "assets is null";
        }
        lw.b(f18863a, str);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SourceParam b(Asset asset) {
        if (asset == null || asset.e() == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(asset.e().a());
        sourceParam.b(asset.e().f());
        sourceParam.b(asset.e().h() == 0);
        sourceParam.c(true);
        sourceParam.a(com.huawei.openalliance.ad.ppskit.constant.aw.aB);
        sourceParam.a(true);
        return sourceParam;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static SourceParam b(MotionData motionData) {
        if (motionData == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(motionData.g());
        sourceParam.b(motionData.h());
        sourceParam.b(true);
        sourceParam.c(true);
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        return sourceParam;
    }
}
