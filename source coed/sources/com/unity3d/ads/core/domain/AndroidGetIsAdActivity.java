package com.unity3d.ads.core.domain;

import cc.e;
import cc.n;
import com.unity3d.ads.core.data.repository.SessionRepository;
import com.unity3d.ads.core.extensions.StringExtensionsKt;
import java.util.List;
import vd.h;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidGetIsAdActivity {
    private final e activities$delegate = new n(new AndroidGetIsAdActivity$activities$2(this));
    private final SessionRepository sessionRepository;

    public AndroidGetIsAdActivity(SessionRepository sessionRepository) {
        this.sessionRepository = sessionRepository;
    }

    private final List<h> getActivities() {
        return (List) this.activities$delegate.getValue();
    }

    public final boolean invoke(String str) {
        return getActivities().contains(h.a.b(StringExtensionsKt.getSHA256Hash(str)));
    }
}
