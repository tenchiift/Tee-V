package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.beans.vast.Tracking;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes3.dex */
public class vv extends vr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Set<String> f20007a = new HashSet(Arrays.asList(com.huawei.openalliance.ad.ppskit.constant.fv.f15048r, "start", "firstQuartile", "midpoint", "thirdQuartile", "complete", "mute", "unmute", com.huawei.openalliance.ad.ppskit.constant.fv.f15055z, "resume", "close"));

    @Override // com.huawei.openalliance.ad.ppskit.vr
    public Set<String> a() {
        return this.f20007a;
    }

    @Override // com.huawei.openalliance.ad.ppskit.vr
    public void a(XmlPullParser xmlPullParser, List<Tracking> list, Map<String, vx.a> map) {
    }
}
