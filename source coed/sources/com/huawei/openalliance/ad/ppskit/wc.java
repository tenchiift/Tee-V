package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.vast.Impression;
import com.huawei.openalliance.ad.ppskit.beans.vast.VastContent;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes3.dex */
public class wc implements vx.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20030a = "InlineHandle";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f20031b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private VastContent f20032c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private XmlPullParser f20033d;

    public wc(String str, VastContent vastContent, XmlPullParser xmlPullParser) {
        this.f20031b = str;
        this.f20032c = vastContent;
        this.f20033d = xmlPullParser;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vx.a
    public void a() {
        if (this.f20033d == null || this.f20032c == null || TextUtils.isEmpty(this.f20031b)) {
            return;
        }
        if (lw.a()) {
            lw.a(f20030a, "handle: %s", this.f20031b);
        }
        String str = this.f20031b;
        str.getClass();
        switch (str) {
            case "Creatives":
                VastContent vastContent = this.f20032c;
                vastContent.b(vx.c(this.f20033d, vastContent));
                break;
            case "AdSystem":
                String attributeValue = this.f20033d.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, "version");
                this.f20032c.c(vx.a(this.f20033d));
                this.f20032c.d(attributeValue);
                break;
            case "Description":
                this.f20032c.f(vx.a(this.f20033d));
                break;
            case "AdTitle":
                this.f20032c.e(vx.a(this.f20033d));
                break;
            case "Advertiser":
                this.f20032c.g(vx.a(this.f20033d));
                break;
            case "Impression":
                this.f20032c.a(new Impression(this.f20033d.getAttributeValue(com.huawei.openalliance.ad.ppskit.constant.fw.H, "id"), vx.a(this.f20033d)));
                break;
            default:
                lw.b(f20030a, "unsupported tag: %s", this.f20031b);
                break;
        }
    }
}
