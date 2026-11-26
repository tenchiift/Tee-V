package com.unity3d.ads.core.domain;

import cc.e;
import cc.n;
import com.unity3d.ads.core.data.repository.SessionRepository;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonTokenNumberProvider implements TokenNumberProvider {
    private final e number$delegate;

    public CommonTokenNumberProvider(SessionRepository sessionRepository) {
        this.number$delegate = new n(new CommonTokenNumberProvider$number$2(sessionRepository));
    }

    private final int getNumber() {
        return ((Number) this.number$delegate.getValue()).intValue();
    }

    @Override // com.unity3d.ads.core.domain.TokenNumberProvider
    public int invoke() {
        return getNumber();
    }
}
