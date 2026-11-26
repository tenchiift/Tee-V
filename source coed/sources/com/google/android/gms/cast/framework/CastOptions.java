package com.google.android.gms.cast.framework;

import a1.h;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.cast.LaunchOptions;
import com.google.android.gms.cast.framework.media.CastMediaOptions;
import com.google.android.gms.cast.framework.media.NotificationOptions;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.google.android.gms.internal.cast.l0;
import j$.util.DesugarCollections;
import j7.c0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class CastOptions extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<CastOptions> CREATOR = new c0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10514a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f10515b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f10516c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LaunchOptions f10517d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f10518e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final CastMediaOptions f10519f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f10520g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final double f10521h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f10522i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f10523k;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f10524a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f10526c;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f10525b = new ArrayList();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final LaunchOptions f10527d = new LaunchOptions();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f10528e = true;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public l0 f10529f = null;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f10530g = true;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final double f10531h = 0.05000000074505806d;

        @RecentlyNonNull
        public final CastOptions a() {
            l0 l0Var = this.f10529f;
            return new CastOptions(this.f10524a, this.f10525b, this.f10526c, this.f10527d, this.f10528e, l0Var != null ? l0Var.f11059a : new CastMediaOptions("com.google.android.gms.cast.framework.media.MediaIntentReceiver", null, null, new NotificationOptions(NotificationOptions.G, NotificationOptions.H, 10000L, null, NotificationOptions.a.a("smallIconDrawableResId"), NotificationOptions.a.a("stopLiveStreamDrawableResId"), NotificationOptions.a.a("pauseDrawableResId"), NotificationOptions.a.a("playDrawableResId"), NotificationOptions.a.a("skipNextDrawableResId"), NotificationOptions.a.a("skipPrevDrawableResId"), NotificationOptions.a.a("forwardDrawableResId"), NotificationOptions.a.a("forward10DrawableResId"), NotificationOptions.a.a("forward30DrawableResId"), NotificationOptions.a.a("rewindDrawableResId"), NotificationOptions.a.a("rewind10DrawableResId"), NotificationOptions.a.a("rewind30DrawableResId"), NotificationOptions.a.a("disconnectDrawableResId"), NotificationOptions.a.a("notificationImageSizeDimenResId"), NotificationOptions.a.a("castingToDeviceStringResId"), NotificationOptions.a.a("stopLiveStreamStringResId"), NotificationOptions.a.a("pauseStringResId"), NotificationOptions.a.a("playStringResId"), NotificationOptions.a.a("skipNextStringResId"), NotificationOptions.a.a("skipPrevStringResId"), NotificationOptions.a.a("forwardStringResId"), NotificationOptions.a.a("forward10StringResId"), NotificationOptions.a.a("forward30StringResId"), NotificationOptions.a.a("rewindStringResId"), NotificationOptions.a.a("rewind10StringResId"), NotificationOptions.a.a("rewind30StringResId"), NotificationOptions.a.a("disconnectStringResId"), null), false, true), this.f10530g, this.f10531h, false, false, false);
        }
    }

    public CastOptions(String str, ArrayList arrayList, boolean z10, LaunchOptions launchOptions, boolean z11, CastMediaOptions castMediaOptions, boolean z12, double d10, boolean z13, boolean z14, boolean z15) {
        this.f10514a = true == TextUtils.isEmpty(str) ? "" : str;
        int size = arrayList == null ? 0 : arrayList.size();
        ArrayList arrayList2 = new ArrayList(size);
        this.f10515b = arrayList2;
        if (size > 0) {
            arrayList2.addAll(arrayList);
        }
        this.f10516c = z10;
        this.f10517d = launchOptions == null ? new LaunchOptions() : launchOptions;
        this.f10518e = z11;
        this.f10519f = castMediaOptions;
        this.f10520g = z12;
        this.f10521h = d10;
        this.f10522i = z13;
        this.j = z14;
        this.f10523k = z15;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10514a);
        h.x(parcel, 3, DesugarCollections.unmodifiableList(this.f10515b));
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10516c ? 1 : 0);
        h.v(parcel, 5, this.f10517d, i10);
        h.C(parcel, 6, 4);
        parcel.writeInt(this.f10518e ? 1 : 0);
        h.v(parcel, 7, this.f10519f, i10);
        h.C(parcel, 8, 4);
        parcel.writeInt(this.f10520g ? 1 : 0);
        h.C(parcel, 9, 8);
        parcel.writeDouble(this.f10521h);
        h.C(parcel, 10, 4);
        parcel.writeInt(this.f10522i ? 1 : 0);
        h.C(parcel, 11, 4);
        parcel.writeInt(this.j ? 1 : 0);
        h.C(parcel, 12, 4);
        parcel.writeInt(this.f10523k ? 1 : 0);
        h.B(parcel, iA);
    }
}
