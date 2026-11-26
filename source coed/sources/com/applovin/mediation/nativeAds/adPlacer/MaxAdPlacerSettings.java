package com.applovin.mediation.nativeAds.adPlacer;

import androidx.appcompat.widget.y;
import com.applovin.impl.sdk.p;
import java.util.Set;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public class MaxAdPlacerSettings {
    public static final int MIN_REPEATING_INTERVAL = 2;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f9309a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f9310b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Set f9311c = new TreeSet();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f9312d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f9313e = 256;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f9314f = 4;

    public MaxAdPlacerSettings(String str) {
        this.f9309a = str;
    }

    public void addFixedPosition(int i10) {
        this.f9311c.add(Integer.valueOf(i10));
    }

    public String getAdUnitId() {
        return this.f9309a;
    }

    public Set<Integer> getFixedPositions() {
        return this.f9311c;
    }

    public int getMaxAdCount() {
        return this.f9313e;
    }

    public int getMaxPreloadedAdCount() {
        return this.f9314f;
    }

    public String getPlacement() {
        return this.f9310b;
    }

    public int getRepeatingInterval() {
        return this.f9312d;
    }

    public boolean hasValidPositioning() {
        return !this.f9311c.isEmpty() || isRepeatingEnabled();
    }

    public boolean isRepeatingEnabled() {
        return this.f9312d >= 2;
    }

    public void resetFixedPositions() {
        this.f9311c.clear();
    }

    public void setMaxAdCount(int i10) {
        this.f9313e = i10;
    }

    public void setMaxPreloadedAdCount(int i10) {
        this.f9314f = i10;
    }

    public void setPlacement(String str) {
        this.f9310b = str;
    }

    public void setRepeatingInterval(int i10) {
        if (i10 >= 2) {
            this.f9312d = i10;
            p.g("MaxAdPlacerSettings", "Repeating interval set to " + i10);
            return;
        }
        this.f9312d = 0;
        p.j("MaxAdPlacerSettings", "Repeating interval has been disabled, since it has been set to " + i10 + ", which is less than minimum value of 2");
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("MaxAdPlacerSettings{adUnitId='");
        sb2.append(this.f9309a);
        sb2.append("', fixedPositions=");
        sb2.append(this.f9311c);
        sb2.append(", repeatingInterval=");
        sb2.append(this.f9312d);
        sb2.append(", maxAdCount=");
        sb2.append(this.f9313e);
        sb2.append(", maxPreloadedAdCount=");
        return y.f(sb2, this.f9314f, '}');
    }
}
