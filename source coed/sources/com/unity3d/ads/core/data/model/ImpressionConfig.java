package com.unity3d.ads.core.data.model;

import a3.c;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class ImpressionConfig {
    private final String data;

    private /* synthetic */ ImpressionConfig(String str) {
        this.data = str;
    }

    /* JADX INFO: renamed from: box-impl, reason: not valid java name */
    public static final /* synthetic */ ImpressionConfig m205boximpl(String str) {
        return new ImpressionConfig(str);
    }

    /* JADX INFO: renamed from: constructor-impl, reason: not valid java name */
    public static String m206constructorimpl(String str) {
        return str;
    }

    /* JADX INFO: renamed from: equals-impl, reason: not valid java name */
    public static boolean m207equalsimpl(String str, Object obj) {
        return (obj instanceof ImpressionConfig) && l.a(str, ((ImpressionConfig) obj).m211unboximpl());
    }

    /* JADX INFO: renamed from: equals-impl0, reason: not valid java name */
    public static final boolean m208equalsimpl0(String str, String str2) {
        return l.a(str, str2);
    }

    /* JADX INFO: renamed from: hashCode-impl, reason: not valid java name */
    public static int m209hashCodeimpl(String str) {
        return str.hashCode();
    }

    /* JADX INFO: renamed from: toString-impl, reason: not valid java name */
    public static String m210toStringimpl(String str) {
        return c.d(')', "ImpressionConfig(data=", str);
    }

    public boolean equals(Object obj) {
        return m207equalsimpl(this.data, obj);
    }

    public final String getData() {
        return this.data;
    }

    public int hashCode() {
        return m209hashCodeimpl(this.data);
    }

    public String toString() {
        return m210toStringimpl(this.data);
    }

    /* JADX INFO: renamed from: unbox-impl, reason: not valid java name */
    public final /* synthetic */ String m211unboximpl() {
        return this.data;
    }
}
