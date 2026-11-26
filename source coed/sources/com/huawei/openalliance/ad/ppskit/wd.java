package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.vast.NonLinear;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes3.dex */
public class wd implements vx.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20034a = "NonLinearTagHandle";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f20035b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private XmlPullParser f20036c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private NonLinear f20037d;

    public wd(String str, NonLinear nonLinear, XmlPullParser xmlPullParser) {
        this.f20035b = str;
        this.f20037d = nonLinear;
        this.f20036c = xmlPullParser;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vx.a
    public void a() {
        if (this.f20037d == null || this.f20036c == null || TextUtils.isEmpty(this.f20035b)) {
            return;
        }
        lw.b(f20034a, "handle: %s", this.f20035b);
        String str = this.f20035b;
        str.getClass();
        switch (str) {
            case "IFrameResource":
                this.f20037d.b(vx.a(this.f20036c));
                break;
            case "NonLinearClickThrough":
                this.f20037d.d(vx.a(this.f20036c));
                break;
            case "StaticResource":
                this.f20037d.a(vx.b(this.f20036c));
                break;
            case "HTMLResource":
                this.f20037d.c(vx.a(this.f20036c));
                break;
            default:
                lw.b(f20034a, "unsupported tag: %s", this.f20035b);
                break;
        }
    }
}
