package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ApkInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Content;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class uk implements uj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18023a = "PreCheckFilter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18024b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18025c = 2;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f18026d = 3;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Context f18027e;

    public uk(Context context) {
        this.f18027e = context.getApplicationContext();
    }

    private int a(MetaData metaData) {
        ApkInfo apkInfoP;
        if (metaData == null || (apkInfoP = metaData.p()) == null || TextUtils.isEmpty(apkInfoP.a())) {
            return 3;
        }
        boolean zA = com.huawei.openalliance.ad.ppskit.utils.n.a(this.f18027e, apkInfoP.a());
        if (!TextUtils.isEmpty(apkInfoP.I())) {
            a(apkInfoP.I(), zA);
        }
        return zA ? 1 : 2;
    }

    private void a(MetaData metaData, String str, ti tiVar) {
        int iA = a(metaData);
        int i10 = 1;
        if (iA != 1) {
            i10 = iA != 2 ? 9 : 6;
        }
        tiVar.a(i10, str);
    }

    private void a(MetaData metaData, String str, String str2, ti tiVar) {
        int i10;
        ApkInfo apkInfoP;
        int iA = a(metaData);
        String strA = null;
        if (metaData != null && (apkInfoP = metaData.p()) != null) {
            strA = apkInfoP.a();
        }
        Intent intentA = com.huawei.openalliance.ad.ppskit.utils.n.a(this.f18027e, str, strA);
        int i11 = 2;
        if (intentA != null) {
            if (iA != 1) {
                i10 = iA != 2 ? 8 : 5;
            } else {
                i10 = 4;
            }
            tiVar.a(i10, str2);
            return;
        }
        if (iA == 1) {
            i11 = 3;
        } else if (iA != 2) {
            i11 = 7;
        }
        tiVar.a(i11, str2);
    }

    private void a(String str, boolean z10) {
        List<String> listS = com.huawei.openalliance.ad.ppskit.utils.f.s(this.f18027e);
        if (z10) {
            if (listS.contains(str)) {
                return;
            }
            listS.add(str);
            com.huawei.openalliance.ad.ppskit.utils.f.a(this.f18027e, listS);
            lw.a(f18023a, "add app to insApp file ,PkgNameEncoded: %s", str);
            return;
        }
        if (listS.contains(str)) {
            listS.remove(str);
            com.huawei.openalliance.ad.ppskit.utils.f.a(this.f18027e, listS);
            lw.a(f18023a, "remove app to insApp file ,PkgNameEncoded: %s", str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str, String str2, String str3, int i10, int i11, Content content) {
        MetaData metaDataC = content.c();
        if (metaDataC != null) {
            ContentRecord contentRecordA = tr.a(str, str2, str3, content, i10, null);
            if (contentRecordA == null) {
                lw.b(f18023a, "contentRecord is null");
                return;
            }
            contentRecordA.q(i11);
            Context context = this.f18027e;
            ti tiVar = new ti(context, ws.a(context, i10));
            tiVar.a(contentRecordA);
            String strL = metaDataC.l();
            ApkInfo apkInfoP = metaDataC.p();
            String strA = apkInfoP != null ? com.huawei.openalliance.ad.ppskit.utils.f.a(this.f18027e, apkInfoP.a()) : "";
            if (TextUtils.isEmpty(strL)) {
                a(metaDataC, strA, tiVar);
            } else {
                a(metaDataC, strL, strA, tiVar);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.uj
    public boolean a(final String str, final String str2, final String str3, final int i10, final int i11, final Content content) {
        if (content != null) {
            if (lw.a()) {
                lw.a(f18023a, "filterContents adType: %d contentid: %s", Integer.valueOf(i10), content.f());
            }
            com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.uk.1
                @Override // java.lang.Runnable
                public void run() {
                    uk.this.b(str, str2, str3, i10, i11, content);
                }
            });
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.uj
    public int b() {
        return 3;
    }
}
