package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.MetaData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.constant.dm;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import java.io.File;
import java.util.Iterator;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class bo extends bk {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f14040b = 10;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f14041c = "CmdArContentVertify";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f14042d = "1";

    public bo() {
        super(ez.an);
    }

    private String a(XRInfo xRInfo, String str) {
        String strE = de.e(xRInfo.b());
        File[] fileArrListFiles = new File(str).listFiles();
        int i10 = 0;
        if (de.a(strE)) {
            int length = fileArrListFiles.length;
            while (i10 < length) {
                File file = fileArrListFiles[i10];
                if (com.huawei.openalliance.ad.ppskit.constant.z.a(file.getName())) {
                    return file.getCanonicalPath();
                }
                i10++;
            }
        } else {
            int length2 = fileArrListFiles.length;
            while (i10 < length2) {
                File file2 = fileArrListFiles[i10];
                if (file2.getName().equals(strE)) {
                    return file2.getCanonicalPath();
                }
                i10++;
            }
        }
        lw.b(f14041c, "checkArModelFileValid failed");
        return null;
    }

    private boolean a(Context context, XRInfo xRInfo) {
        ImageInfo imageInfoA = xRInfo.a();
        if (imageInfoA == null) {
            return false;
        }
        File fileA = ip.a(context, com.huawei.openalliance.ad.ppskit.constant.aw.hq);
        try {
            String str = fileA.getCanonicalPath() + File.separator + dm.f14754c + com.huawei.openalliance.ad.ppskit.utils.ao.g(imageInfoA.c());
            File file = new File(str);
            if (file.exists() && file.isDirectory()) {
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(file.listFiles())) {
                    return !TextUtils.isEmpty(a(xRInfo, str));
                }
                lw.b(f14041c, "unzip file dir is empty");
                return false;
            }
            lw.b(f14041c, "unzip file not exist or is not directory");
            return false;
        } catch (Throwable th2) {
            lw.b(f14041c, "Exception ar content is not prepared:".concat(th2.getClass().getSimpleName()));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.bk, com.huawei.openalliance.ad.ppskit.fa
    public String a(Context context, String str, String str2, String str3) throws JSONException {
        JSONObject jSONObject = new JSONObject(str3);
        String string = jSONObject.getString("content");
        if (de.a(string)) {
            return "contentNull";
        }
        if (com.huawei.openalliance.ad.ppskit.utils.ay.c() < 10 && !s.e(context)) {
            return com.huawei.openalliance.ad.ppskit.constant.ac.f14101k;
        }
        try {
            if (!dh.Q(context)) {
                lw.c(f14041c, "Xr kit IS NOT EXIST");
                return com.huawei.openalliance.ad.ppskit.constant.ac.f14097f;
            }
            ContentRecord contentRecordA = r.a(context, str, string, jSONObject);
            if (contentRecordA == null) {
                lw.b(f14041c, "contentRecord is not exist");
                return "contentNull";
            }
            MetaData metaDataD = contentRecordA.d();
            if (metaDataD == null) {
                lw.b(f14041c, "metaData is not exist");
                return com.huawei.openalliance.ad.ppskit.constant.ac.f14098g;
            }
            List<XRInfo> listC = metaDataD.C();
            if (com.huawei.openalliance.ad.ppskit.utils.br.a(listC)) {
                lw.b(f14041c, "xrInfoList is not exist");
                return com.huawei.openalliance.ad.ppskit.constant.ac.f14099h;
            }
            String strH = com.huawei.openalliance.ad.ppskit.utils.f.h(context);
            String strI = com.huawei.openalliance.ad.ppskit.utils.f.i(context);
            if (de.a(strH) || de.a(strI)) {
                lw.b(f14041c, "arEngine or xrKit not exist");
                return com.huawei.openalliance.ad.ppskit.constant.ac.f14100i;
            }
            Iterator<XRInfo> it = listC.iterator();
            while (it.hasNext()) {
                if (!a(context, it.next())) {
                    lw.b(f14041c, "ar Content is not prepared");
                    return com.huawei.openalliance.ad.ppskit.constant.ac.j;
                }
            }
            return "1";
        } catch (Exception unused) {
            lw.c(f14041c, "XrKitFeatureFactory IS NOT EXIST");
            return com.huawei.openalliance.ad.ppskit.constant.ac.f14097f;
        }
    }
}
