package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentResource;
import com.huawei.openalliance.ad.ppskit.ij;
import com.huawei.openalliance.ad.ppskit.jy;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.br;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class o extends d implements jy {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f16001c = "ContentResourceDao";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static o f16002d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final byte[] f16003e = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final byte[] f16004f = new byte[0];

    public o(Context context) {
        super(context);
    }

    public static o a(Context context) {
        o oVar;
        synchronized (f16004f) {
            try {
                if (f16002d == null) {
                    f16002d = new o(context);
                }
                oVar = f16002d;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return oVar;
    }

    private ij a(ContentResource contentResource) {
        return new ij("ContentResource", null, null, ah.CONTENT_BY_RESOURCE_NAME_AND_CONTENTID_AND_CACHETYPE_WHERE.a(), new String[]{contentResource.a(), contentResource.c(), contentResource.k()}, contentResource.a(this.f15957b));
    }

    private List<ContentResource> a(String str, String str2, String str3) {
        return (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) ? new ArrayList() : a(ContentResource.class, null, ah.CONTENT_BY_RESOURCE_NAME_AND_CONTENTID_AND_CACHETYPE_WHERE, new String[]{str2, str, str3}, null, null);
    }

    private List<ContentResource> e(String str) {
        return TextUtils.isEmpty(str) ? new ArrayList() : a(ContentResource.class, null, ah.CONTENT_BY_CONTENT_ID_WHERE, new String[]{str}, null, null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public List<ContentResource> a(String str) {
        return a(ContentResource.class, null, ah.CONTENT_BY_CACHETYPE_WHERE, new String[]{str}, "priority ASC, updateTime ASC", null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public void a(ContentResource contentResource, String str) {
        String str2;
        String str3;
        if (contentResource == null) {
            return;
        }
        synchronized (f16003e) {
            try {
                String strC = contentResource.c();
                if (TextUtils.isEmpty(strC)) {
                    str2 = f16001c;
                    str3 = "insertContent - content id is empty";
                } else if (br.a(a(strC, contentResource.a(), str))) {
                    lw.a(f16001c, "insert contentid: %s fileName: %s cacheType: %s", strC, contentResource.a(), str);
                    contentResource.e(str);
                    a(ContentResource.class, contentResource.a(this.f15957b));
                } else {
                    str2 = f16001c;
                    str3 = "resource is exist, contentId:" + strC;
                }
                lw.b(str2, str3);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public void a(String str, int i10, String str2) {
        if (TextUtils.isEmpty(str)) {
            lw.d(f16001c, "contentId is null, can't update prio");
            return;
        }
        synchronized (f16003e) {
            try {
                List<ContentResource> listE = e(str);
                if (br.a(listE)) {
                    lw.b(f16001c, "contentResources is empty");
                } else {
                    ArrayList arrayList = new ArrayList();
                    for (ContentResource contentResource : listE) {
                        if (lw.a()) {
                            lw.a(f16001c, "contentResource fileName: %s contentId: %s oldPrio: %s newPrio: %s cacheType: %s", contentResource.a(), contentResource.c(), Integer.valueOf(contentResource.e()), Integer.valueOf(i10), str2);
                        }
                        List<ContentResource> listB = b(contentResource.a(), str2);
                        if (br.a(listB)) {
                            lw.b(f16001c, "contentResourcesByName is empty");
                        } else {
                            for (ContentResource contentResource2 : listB) {
                                if (i10 != contentResource.e()) {
                                    contentResource2.b(i10);
                                    arrayList.add(contentResource2);
                                }
                            }
                        }
                    }
                    c(arrayList);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public void a(String str, long j, String str2) {
        if (TextUtils.isEmpty(str)) {
            lw.d(f16001c, "contentId is null, can't update updateTime");
            return;
        }
        synchronized (f16003e) {
            try {
                List<ContentResource> listE = e(str);
                if (br.a(listE)) {
                    lw.b(f16001c, "contentResources is empty");
                } else {
                    ArrayList arrayList = new ArrayList();
                    for (ContentResource contentResource : listE) {
                        if (lw.a()) {
                            lw.a(f16001c, "contentResource fileName: %s contentId: %s old update time: %s newUpdate time: %s cacheType: %s", contentResource.a(), contentResource.c(), Long.valueOf(contentResource.f()), Long.valueOf(j), str2);
                        }
                        List<ContentResource> listB = b(contentResource.a(), str2);
                        if (br.a(listB)) {
                            lw.b(f16001c, "contentResourcesByName is empty");
                        } else {
                            for (ContentResource contentResource2 : listB) {
                                if (j != contentResource.f()) {
                                    contentResource2.a(j);
                                    arrayList.add(contentResource2);
                                }
                            }
                        }
                    }
                    c(arrayList);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public void a(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            lw.c(f16001c, "deleteContentResource with empty file name");
        } else {
            lw.a(f16001c, "deleteContentResourceByName: %s cacheType: %s", str, str2);
            a(ContentResource.class, ah.CONTENT_BY_RESOURCE_NAME_AND_CACHETYPE_WHERE, new String[]{str, str2});
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public List<ContentResource> b(String str, String str2) {
        return TextUtils.isEmpty(str) ? new ArrayList() : a(ContentResource.class, null, ah.CONTENT_BY_RESOURCE_NAME_AND_CACHETYPE_WHERE, new String[]{str, str2}, null, null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public List<ContentResource> c(String str) {
        return a(ContentResource.class, null, ah.CONTENT_BY_CACHETYPE_WHERE, new String[]{str}, "priority ASC", null);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public void c(List<ContentResource> list) {
        if (br.a(list)) {
            return;
        }
        ArrayList arrayList = new ArrayList(list.size());
        for (ContentResource contentResource : list) {
            if (contentResource != null) {
                arrayList.add(a(contentResource));
            }
        }
        a(arrayList);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jy
    public void d(String str) {
        if (TextUtils.isEmpty(str)) {
            lw.d(f16001c, "contentId is null, can't update content resource");
            return;
        }
        synchronized (f16003e) {
            try {
                List<ContentResource> listE = e(str);
                if (br.a(listE)) {
                    lw.b(f16001c, "contentResources is empty");
                } else {
                    for (ContentResource contentResource : listE) {
                        contentResource.d(contentResource.h() + 1);
                    }
                    c(listE);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
