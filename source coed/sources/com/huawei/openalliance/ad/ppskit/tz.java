package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SpareCheckResult;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.Asset;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.MotionData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.v3.TemplateData;
import com.huawei.openalliance.ad.ppskit.constant.ba;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import com.huawei.openalliance.ad.ppskit.provider.InnerApiProvider;
import com.huawei.openalliance.ad.ppskit.provider.a;
import com.huawei.openalliance.ad.ppskit.sourcefetch.SourceParam;
import com.huawei.openalliance.ad.ppskit.sourcefetch.c;
import com.huawei.openalliance.ad.ppskit.sourcefetch.d;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.Callable;
import java.util.concurrent.Future;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class tz extends te {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f17986i = "TemplateContentProcessor";
    private static final String j = "videoDwnNetwork";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f17987k = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Context f17988l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.handlers.ai f17989m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private kg f17990n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f17991o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private String f17992p;

    public tz(Context context, boolean z10) {
        super(context, z10, -1);
        this.f17992p = "3";
        this.f17988l = context;
        this.f17990n = com.huawei.openalliance.ad.ppskit.handlers.z.a(context);
        this.f17989m = new com.huawei.openalliance.ad.ppskit.handlers.ai(context);
        this.f17991o = z10;
    }

    private SourceParam a(Asset asset, long j10) {
        if (asset == null || asset.e() == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(asset.e().a());
        sourceParam.b(asset.e().f());
        sourceParam.b(asset.e().h() == 0);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(j10));
        return sourceParam;
    }

    private SourceParam a(Asset asset, long j10, String str) {
        if (asset == null || asset.d() == null) {
            return null;
        }
        if (this.f17991o && tf.a(str) && !com.huawei.openalliance.ad.ppskit.utils.cf.c(this.f17988l)) {
            lw.b(f17986i, "pre content only download in wifi");
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(asset.d().a());
        sourceParam.b(asset.d().d() != null ? asset.d().d().b() : null);
        sourceParam.b(asset.d().d() == null || asset.d().d().d() == 0);
        sourceParam.c(true);
        sourceParam.a(Long.valueOf(j10));
        return sourceParam;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public SourceParam a(MotionData motionData, long j10) {
        if (motionData == null) {
            return null;
        }
        SourceParam sourceParam = new SourceParam();
        sourceParam.c(motionData.g());
        sourceParam.b(motionData.h());
        sourceParam.b(true);
        sourceParam.c(true);
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        sourceParam.a(Long.valueOf(j10));
        return sourceParam;
    }

    private String a(Context context, ContentRecord contentRecord, String str, String str2, SourceParam sourceParam) {
        ip ipVarA = im.a(context, str2);
        String strD = ipVarA.d(context, str);
        if (!com.huawei.openalliance.ad.ppskit.utils.ao.c(ipVarA.c(context, strD))) {
            return null;
        }
        if (contentRecord != null) {
            contentRecord.p(a(str));
            if (sourceParam != null) {
                sourceParam.a(contentRecord);
            }
        } else if (sourceParam != null) {
            sourceParam.a(Integer.valueOf(a(str)));
        }
        c.a(context, strD, ipVarA, sourceParam, str2);
        return strD;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String a(ContentRecord contentRecord, SourceParam sourceParam, boolean z10) {
        if (sourceParam == null) {
            return null;
        }
        sourceParam.a(contentRecord);
        sourceParam.c(contentRecord.a() != 16);
        sourceParam.e(com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        d dVarA = this.f17990n.a(sourceParam);
        if (dVarA != null) {
            return dVarA.a();
        }
        return null;
    }

    private String a(ContentRecord contentRecord, String str, List<Asset> list, Asset asset, SourceParam sourceParam) {
        String strA = a(contentRecord, sourceParam, true);
        if (!de.a(strA)) {
            asset.b(InnerApiProvider.a(this.f17988l, strA, com.huawei.openalliance.ad.ppskit.constant.aw.ht));
        } else if (!c(asset.h())) {
            str = null;
        }
        list.add(asset);
        return str;
    }

    private String a(String str) {
        String str2 = this.f17992p;
        List<ContentResource> listB = com.huawei.openalliance.ad.ppskit.handlers.o.a(this.f17988l).b(com.huawei.openalliance.ad.ppskit.utils.da.a(str), com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        return (com.huawei.openalliance.ad.ppskit.utils.br.a(listB) || listB.get(0) == null) ? str2 : String.valueOf(listB.get(0).l());
    }

    private void a(final ContentRecord contentRecord, final TemplateData templateData, final long j10, final int i10, final int i11) {
        com.huawei.openalliance.ad.ppskit.utils.r.c(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.tz.3
            @Override // java.lang.Runnable
            public void run() {
                TemplateData templateData2 = templateData;
                if (templateData2 == null || com.huawei.openalliance.ad.ppskit.utils.br.a(templateData2.c())) {
                    return;
                }
                for (MotionData motionData : templateData.c()) {
                    SourceParam sourceParamA = tz.this.a(motionData, j10);
                    sourceParamA.a(contentRecord);
                    if (motionData != null && tz.this.a(contentRecord.g(), (ContentRecord) null, (Asset) null, motionData.g(), sourceParamA)) {
                        return;
                    }
                    if (tz.this.a(i10, contentRecord.ac())) {
                        sourceParamA.e(true);
                        sourceParamA.a(Integer.valueOf(com.huawei.openalliance.ad.ppskit.utils.f.a(i11)));
                        tz.this.a(contentRecord, sourceParamA, false);
                    }
                }
            }
        });
    }

    private boolean a(final ContentRecord contentRecord, final Asset asset, final String str, final SourceParam sourceParam) {
        Object obj;
        boolean zBooleanValue;
        Future futureA = com.huawei.openalliance.ad.ppskit.utils.dg.a(new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.tz.1
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Boolean call() {
                return Boolean.valueOf(tz.this.b(contentRecord, asset, str, sourceParam));
            }
        });
        Future futureA2 = com.huawei.openalliance.ad.ppskit.utils.dg.a(new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.tz.2
            @Override // java.util.concurrent.Callable
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public Boolean call() {
                return Boolean.valueOf(!com.huawei.openalliance.ad.ppskit.utils.ay.b(tz.this.f17988l) && com.huawei.openalliance.ad.ppskit.utils.e.a(tz.this.f17988l, contentRecord, str, asset));
            }
        });
        try {
            Boolean bool = (Boolean) futureA.get();
            zBooleanValue = bool.booleanValue();
            try {
                lw.a(f17986i, "sdk res: %s", bool);
            } catch (Throwable th2) {
                obj = th2;
                lw.c(f17986i, "sdk res err: %s", obj.getClass().getSimpleName());
            }
        } catch (Throwable th3) {
            obj = th3;
            zBooleanValue = false;
        }
        if (!zBooleanValue && !com.huawei.openalliance.ad.ppskit.utils.ay.b(this.f17988l)) {
            try {
                Boolean bool2 = (Boolean) futureA2.get();
                zBooleanValue = bool2.booleanValue();
                lw.a(f17986i, "kit res: %s", bool2);
            } catch (Throwable th4) {
                lw.c(f17986i, "kit res err: %s", th4.getClass().getSimpleName());
            }
        }
        lw.b(f17986i, "isExistBoth: %s", Boolean.valueOf(zBooleanValue));
        return zBooleanValue;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(String str, ContentRecord contentRecord, Asset asset, String str2, SourceParam sourceParam) {
        return a(this.f17988l, str) ? b(contentRecord, asset, str2, sourceParam) : a(contentRecord, asset, str2, sourceParam);
    }

    private String b(String str) {
        String strF = com.huawei.openalliance.ad.ppskit.utils.ao.f(this.f17988l, str, com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        if (com.huawei.openalliance.ad.ppskit.utils.ao.b(this.f17988l, strF)) {
            return a.b.a(this.f17988l, strF, com.huawei.openalliance.ad.ppskit.constant.aw.ht);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean b(ContentRecord contentRecord, Asset asset, String str, SourceParam sourceParam) {
        String strA = a(this.f17988l, contentRecord, str, com.huawei.openalliance.ad.ppskit.constant.aw.ht, sourceParam);
        if (TextUtils.isEmpty(strA)) {
            return false;
        }
        if (asset == null) {
            return true;
        }
        asset.b(InnerApiProvider.a(this.f17988l, strA, com.huawei.openalliance.ad.ppskit.constant.aw.ht));
        return true;
    }

    private int c(ContentRecord contentRecord) {
        if (contentRecord.aX() != null && contentRecord.aX().a() != null) {
            try {
                JSONArray jSONArray = new JSONArray(contentRecord.aX().a());
                for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                    JSONObject jSONObject = jSONArray.getJSONObject(i10);
                    if (!jSONObject.isNull(j)) {
                        return jSONObject.optInt(j);
                    }
                }
            } catch (Throwable th2) {
                lw.b(f17986i, "getDownNetwork err: %s", th2.getClass().getSimpleName());
            }
        }
        return 0;
    }

    private boolean c(String str) {
        try {
            return new JSONObject(str).optInt("optional", 0) == 1;
        } catch (Throwable th2) {
            lw.b(f17986i, "isOptional err: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public SpareCheckResult a(ContentRecord contentRecord) {
        ContentTemplateRecord contentTemplateRecordA = this.f17989m.a(contentRecord);
        if (contentTemplateRecordA == null || com.huawei.openalliance.ad.ppskit.utils.br.a(contentTemplateRecordA.d())) {
            return new SpareCheckResult(false, "assets is null", "");
        }
        for (Asset asset : contentTemplateRecordA.d()) {
            if (asset.d() != null && de.a(b(asset.d().a()))) {
                lw.b(f17986i, "image not exists");
                return new SpareCheckResult(false, "image path is null", "");
            }
            if (asset.e() != null && de.a(b(asset.e().a()))) {
                lw.b(f17986i, "video not exists");
                return new SpareCheckResult(false, "video path is null", "");
            }
        }
        lw.b(f17986i, "spare exists");
        return new SpareCheckResult(true, "assets exists", "null");
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public ContentRecord a(ContentRecord contentRecord, int i10, long j10) {
        return this.f17989m.a(contentRecord, i10, j10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public ContentRecord a(ContentRecord contentRecord, int i10, long j10, byte[] bArr, int i11) {
        Asset next;
        SourceParam sourceParamA;
        contentRecord = contentRecord;
        lw.b(f17986i, "downloadElements start");
        ContentRecord contentRecord2 = null;
        if (contentRecord != null && !de.a(contentRecord.aU()) && !com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.aW())) {
            String strH = contentRecord.h();
            int iC = c(contentRecord);
            String strA = com.huawei.openalliance.ad.ppskit.utils.f.a(i11);
            this.f17992p = strA;
            contentRecord.p(strA);
            ArrayList arrayList = new ArrayList();
            Iterator<Asset> it = contentRecord.aW().iterator();
            loop0: while (true) {
                String str = strH;
                while (true) {
                    if (!it.hasNext()) {
                        contentRecord.l(arrayList);
                        TemplateData templateDataAX = contentRecord.aX();
                        a(contentRecord, templateDataAX, j10, iC, i11);
                        if (str != null) {
                            contentRecord.a(bArr);
                            contentRecord.t(UUID.randomUUID().toString());
                            contentRecord.Q(this.f17989m.a(contentRecord.g(), contentRecord.aU()));
                            if (1 == i10) {
                                contentRecord.e(720);
                                contentRecord.f(1080);
                            } else {
                                contentRecord.e(1080);
                                contentRecord.f(720);
                            }
                            contentRecord.j(ba.f14377l);
                            this.f17989m.a(contentRecord, arrayList, templateDataAX);
                            contentRecord2 = contentRecord;
                        }
                        lw.b(f17986i, "downloadElements end, showContentId = %s", str);
                        break loop0;
                    }
                    next = it.next();
                    if (next != null) {
                        if (next.d() != null) {
                            sourceParamA = a(next, j10, contentRecord.T());
                            if (!a(contentRecord.g(), contentRecord, next, next.d().a(), sourceParamA)) {
                                sourceParamA.e(true);
                                sourceParamA.a(Integer.valueOf(this.f17992p));
                                break;
                            }
                            arrayList.add(next);
                            if (lw.a()) {
                                lw.a(f17986i, "asset img path: %s", next.g());
                            }
                        } else if (next.e() != null) {
                            sourceParamA = a(next, j10);
                            if (!a(contentRecord.g(), contentRecord, next, next.e().a(), sourceParamA)) {
                                sourceParamA.e(true);
                                sourceParamA.a(Integer.valueOf(this.f17992p));
                                if (a(iC, contentRecord.ac())) {
                                    break;
                                }
                                ap.a(this.f17988l, contentRecord);
                                lw.b(f17986i, "video content can only download in wifi");
                                return null;
                            }
                            arrayList.add(next);
                            if (lw.a()) {
                                lw.a(f17986i, "asset video path: %s", next.g());
                            }
                        } else {
                            arrayList.add(next);
                        }
                    }
                }
                contentRecord = contentRecord;
                strH = a(contentRecord, str, arrayList, next, sourceParamA);
            }
        }
        return contentRecord2;
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public void a() {
        List<ContentRecord> listA = this.f17989m.a();
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            lw.b(f17986i, "trimAllContents, cacheContents is empty.");
            return;
        }
        for (ContentRecord contentRecord : listA) {
            if (contentRecord != null) {
                if (!com.huawei.openalliance.ad.ppskit.utils.br.a(contentRecord.aW())) {
                    if (lw.a()) {
                        lw.a(f17986i, "begin check %s, %s", contentRecord.h(), contentRecord.aU());
                    }
                    for (Asset asset : contentRecord.aW()) {
                        if (asset != null && (asset.d() != null || asset.e() != null)) {
                            if (lw.a()) {
                                lw.a(f17986i, "check asset, %s %s", asset.b(), asset.h());
                            }
                            if (c(asset.h())) {
                                lw.b(f17986i, "is optional");
                            } else if (asset.d() != null) {
                                if (!a(contentRecord.g(), contentRecord, asset, asset.d().a(), (SourceParam) null)) {
                                    this.f17989m.b(contentRecord, "media not valid");
                                    if (lw.a()) {
                                        lw.a(f17986i, "img is valid: %s", asset.d().a());
                                    }
                                }
                            } else if (asset.e() != null && !a(contentRecord.g(), contentRecord, asset, asset.e().a(), (SourceParam) null)) {
                                this.f17989m.b(contentRecord, "media not valid");
                                if (lw.a()) {
                                    lw.a(f17986i, "video is valid: %s", asset.e().a());
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public void a(long j10) {
        List<ContentRecord> listA = this.f17989m.a(j10);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            return;
        }
        Iterator<ContentRecord> it = listA.iterator();
        while (it.hasNext()) {
            a(it.next(), "deleteExpireContents");
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.te
    public void a(ContentRecord contentRecord, String str) {
        if (contentRecord == null) {
            lw.d(f17986i, "fail to delete content, content is null");
        } else {
            this.f17989m.a(contentRecord, str);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.te, com.huawei.openalliance.ad.ppskit.vd
    public void a(String str, String str2) {
        List<ContentRecord> listA = this.f17989m.a(str);
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(listA)) {
            lw.a(f17986i, "delete content records is empty");
            return;
        }
        Iterator<ContentRecord> it = listA.iterator();
        while (it.hasNext()) {
            a(it.next(), str2);
        }
    }
}
