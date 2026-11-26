package com.unity3d.ads.core.domain.privacy;

import com.unity3d.services.core.misc.JsonFlattenerRules;
import dc.l;
import java.util.Collections;

/* JADX INFO: loaded from: classes3.dex */
public final class LegacyUserConsentFlattenerRulesUseCase implements FlattenerRulesUseCase {
    @Override // com.unity3d.ads.core.domain.privacy.FlattenerRulesUseCase
    public JsonFlattenerRules invoke() {
        return new JsonFlattenerRules(l.J("privacy", "unity", "pipl"), Collections.singletonList("value"), l.J("ts", "exclude", "pii", "nonBehavioral", "nonbehavioral"));
    }
}
