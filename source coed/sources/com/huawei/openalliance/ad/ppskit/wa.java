package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import java.util.ArrayList;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes3.dex */
public class wa extends vs {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20020a = "Vast30Parser";

    @Override // com.huawei.openalliance.ad.ppskit.vs
    public List<VastContent> a(XmlPullParser xmlPullParser) {
        ArrayList arrayList = new ArrayList();
        try {
            return vs.b(xmlPullParser).a();
        } catch (Throwable th2) {
            lw.c(f20020a, "read vast content error: %s", th2.getClass().getSimpleName());
            return arrayList;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.vs
    public void a(XmlPullParser xmlPullParser, VastContent vastContent) {
    }
}
