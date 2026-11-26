package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.vast.LinearCreative;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes3.dex */
public class vt extends vq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Set<String> f19994a = new HashSet(Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fv.f15048r, "start", "firstQuartile", "midpoint", "thirdQuartile", "complete", "mute", "unmute", com.huawei.openalliance.ad.ppskit.constant.fv.f15055z, "resume", com.huawei.openalliance.ad.ppskit.constant.fv.D, "skip", com.huawei.openalliance.ad.ppskit.constant.fv.f15046p));

    @Override // com.huawei.openalliance.ad.ppskit.vq
    public Set<String> a() {
        return this.f19994a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vq
    public void a(LinearCreative linearCreative, XmlPullParser xmlPullParser, Map<String, vx.a> map) {
    }
}
