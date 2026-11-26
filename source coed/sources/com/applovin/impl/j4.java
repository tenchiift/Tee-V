package com.applovin.impl;

import android.view.View;
import com.iab.omid.library.applovin.adsession.FriendlyObstructionPurpose;

/* JADX INFO: loaded from: classes.dex */
public class j4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final View f6943a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final FriendlyObstructionPurpose f6944b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f6945c;

    public j4(View view, FriendlyObstructionPurpose friendlyObstructionPurpose, String str) {
        this.f6943a = view;
        this.f6944b = friendlyObstructionPurpose;
        this.f6945c = str;
    }

    public String a() {
        return this.f6945c;
    }

    public FriendlyObstructionPurpose b() {
        return this.f6944b;
    }

    public View c() {
        return this.f6943a;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            j4 j4Var = (j4) obj;
            View view = this.f6943a;
            if (view == null ? j4Var.f6943a != null : !view.equals(j4Var.f6943a)) {
                return false;
            }
            if (this.f6944b != j4Var.f6944b) {
                return false;
            }
            String str = this.f6945c;
            String str2 = j4Var.f6945c;
            if (str != null) {
                return str.equals(str2);
            }
            if (str2 == null) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        View view = this.f6943a;
        int iHashCode = (view != null ? view.hashCode() : 0) * 31;
        FriendlyObstructionPurpose friendlyObstructionPurpose = this.f6944b;
        int iHashCode2 = (iHashCode + (friendlyObstructionPurpose != null ? friendlyObstructionPurpose.hashCode() : 0)) * 31;
        String str = this.f6945c;
        return iHashCode2 + (str != null ? str.hashCode() : 0);
    }
}
