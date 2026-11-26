package com.unity3d.ads.core.data.model;

import a3.c;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AdDataRefreshToken {
    private final String data;

    private /* synthetic */ AdDataRefreshToken(String str) {
        this.data = str;
    }

    /* JADX INFO: renamed from: box-impl, reason: not valid java name */
    public static final /* synthetic */ AdDataRefreshToken m198boximpl(String str) {
        return new AdDataRefreshToken(str);
    }

    /* JADX INFO: renamed from: constructor-impl, reason: not valid java name */
    public static String m199constructorimpl(String str) {
        return str;
    }

    /* JADX INFO: renamed from: equals-impl, reason: not valid java name */
    public static boolean m200equalsimpl(String str, Object obj) {
        return (obj instanceof AdDataRefreshToken) && l.a(str, ((AdDataRefreshToken) obj).m204unboximpl());
    }

    /* JADX INFO: renamed from: equals-impl0, reason: not valid java name */
    public static final boolean m201equalsimpl0(String str, String str2) {
        return l.a(str, str2);
    }

    /* JADX INFO: renamed from: hashCode-impl, reason: not valid java name */
    public static int m202hashCodeimpl(String str) {
        return str.hashCode();
    }

    /* JADX INFO: renamed from: toString-impl, reason: not valid java name */
    public static String m203toStringimpl(String str) {
        return c.d(')', "AdDataRefreshToken(data=", str);
    }

    public boolean equals(Object obj) {
        return m200equalsimpl(this.data, obj);
    }

    public final String getData() {
        return this.data;
    }

    public int hashCode() {
        return m202hashCodeimpl(this.data);
    }

    public String toString() {
        return m203toStringimpl(this.data);
    }

    /* JADX INFO: renamed from: unbox-impl, reason: not valid java name */
    public final /* synthetic */ String m204unboximpl() {
        return this.data;
    }
}
