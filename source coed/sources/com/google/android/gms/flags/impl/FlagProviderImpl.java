package com.google.android.gms.flags.impl;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.util.Log;
import b8.b;
import c8.a;
import c8.d;
import c8.e;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import h8.c;

/* JADX INFO: loaded from: classes.dex */
public class FlagProviderImpl extends b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f10878a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public SharedPreferences f10879b;

    @Override // b8.a
    public boolean getBooleanFlagValue(String str, boolean z10, int i10) {
        if (!this.f10878a) {
            return z10;
        }
        SharedPreferences sharedPreferences = this.f10879b;
        Boolean boolValueOf = Boolean.valueOf(z10);
        try {
            boolValueOf = (Boolean) c.a(new a(sharedPreferences, str, boolValueOf));
        } catch (Exception e10) {
            String strValueOf = String.valueOf(e10.getMessage());
            Log.w("FlagDataUtils", strValueOf.length() != 0 ? "Flag value not available, returning default: ".concat(strValueOf) : new String("Flag value not available, returning default: "));
        }
        return boolValueOf.booleanValue();
    }

    @Override // b8.a
    public int getIntFlagValue(String str, int i10, int i11) {
        if (!this.f10878a) {
            return i10;
        }
        SharedPreferences sharedPreferences = this.f10879b;
        Integer numValueOf = Integer.valueOf(i10);
        try {
            numValueOf = (Integer) c.a(new c8.b(sharedPreferences, str, numValueOf));
        } catch (Exception e10) {
            String strValueOf = String.valueOf(e10.getMessage());
            Log.w("FlagDataUtils", strValueOf.length() != 0 ? "Flag value not available, returning default: ".concat(strValueOf) : new String("Flag value not available, returning default: "));
        }
        return numValueOf.intValue();
    }

    @Override // b8.a
    public long getLongFlagValue(String str, long j, int i10) {
        if (!this.f10878a) {
            return j;
        }
        SharedPreferences sharedPreferences = this.f10879b;
        Long lValueOf = Long.valueOf(j);
        try {
            lValueOf = (Long) c.a(new c8.c(sharedPreferences, str, lValueOf));
        } catch (Exception e10) {
            String strValueOf = String.valueOf(e10.getMessage());
            Log.w("FlagDataUtils", strValueOf.length() != 0 ? "Flag value not available, returning default: ".concat(strValueOf) : new String("Flag value not available, returning default: "));
        }
        return lValueOf.longValue();
    }

    @Override // b8.a
    public String getStringFlagValue(String str, String str2, int i10) {
        if (!this.f10878a) {
            return str2;
        }
        try {
            return (String) c.a(new d(this.f10879b, str, str2));
        } catch (Exception e10) {
            String strValueOf = String.valueOf(e10.getMessage());
            Log.w("FlagDataUtils", strValueOf.length() != 0 ? "Flag value not available, returning default: ".concat(strValueOf) : new String("Flag value not available, returning default: "));
            return str2;
        }
    }

    @Override // b8.a
    public void init(z7.a aVar) {
        Context context = (Context) z7.b.t1(aVar);
        if (this.f10878a) {
            return;
        }
        try {
            this.f10879b = e.a(context.createPackageContext(aw.gJ, 0));
            this.f10878a = true;
        } catch (PackageManager.NameNotFoundException unused) {
        } catch (Exception e10) {
            String strValueOf = String.valueOf(e10.getMessage());
            Log.w("FlagProviderImpl", strValueOf.length() != 0 ? "Could not retrieve sdk flags, continuing with defaults: ".concat(strValueOf) : new String("Could not retrieve sdk flags, continuing with defaults: "));
        }
    }
}
