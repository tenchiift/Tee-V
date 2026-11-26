package com.google.android.exoplayer2.ui;

import android.text.Html;
import java.util.ArrayList;
import java.util.Map;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f10225a = Pattern.compile("(&#13;)?&#10;");

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f10226a;

        public a(String str, Map map) {
            this.f10226a = str;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final g f10227e = new g();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final h f10228f = new h();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f10229a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f10230b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f10231c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f10232d;

        public b(int i10, String str, int i11, String str2) {
            this.f10229a = i10;
            this.f10230b = i11;
            this.f10231c = str;
            this.f10232d = str2;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f10233a = new ArrayList();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f10234b = new ArrayList();
    }

    public static String a(CharSequence charSequence) {
        return f10225a.matcher(Html.escapeHtml(charSequence)).replaceAll("<br>");
    }
}
