package com.applovin.impl.mediation;

import com.applovin.mediation.MaxReward;

/* JADX INFO: loaded from: classes.dex */
public class MaxRewardImpl implements MaxReward {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f7196a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7197b;

    private MaxRewardImpl(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalArgumentException("Reward amount must be greater than or equal to 0");
        }
        this.f7196a = str;
        this.f7197b = i10;
    }

    public static MaxReward create(int i10, String str) {
        return new MaxRewardImpl(i10, str);
    }

    public static MaxReward createDefault() {
        return create(0, "");
    }

    @Override // com.applovin.mediation.MaxReward
    public final int getAmount() {
        return this.f7197b;
    }

    @Override // com.applovin.mediation.MaxReward
    public final String getLabel() {
        return this.f7196a;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("MaxReward{amount=");
        sb2.append(this.f7197b);
        sb2.append(", label=");
        return a0.a.c(sb2, this.f7196a, "}");
    }
}
