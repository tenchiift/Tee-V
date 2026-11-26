package com.google.android.gms.cast.framework.media;

import a1.h;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.cast.framework.media.internal.ResourceProvider;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import k7.g;
import k7.o0;
import k7.p0;

/* JADX INFO: loaded from: classes.dex */
public class NotificationOptions extends AbstractSafeParcelable {
    public final int A;
    public final int B;
    public final int C;
    public final int D;
    public final int E;
    public final p0 F;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f10569a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f10570b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f10571c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10572d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f10573e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f10574f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10575g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f10576h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f10577i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f10578k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f10579l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f10580m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f10581n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f10582o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f10583p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f10584q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f10585r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f10586s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f10587t;
    public final int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f10588v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final int f10589w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f10590x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f10591y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f10592z;
    public static final List<String> G = Arrays.asList(MediaIntentReceiver.ACTION_TOGGLE_PLAYBACK, MediaIntentReceiver.ACTION_STOP_CASTING);
    public static final int[] H = {0, 1};

    @RecentlyNonNull
    public static final Parcelable.Creator<NotificationOptions> CREATOR = new g();

    public static final class a {
        public static int a(String str) {
            try {
                Map<String, Integer> map = ResourceProvider.f10593a;
                Integer num = (Integer) ResourceProvider.class.getMethod("findResourceByName", String.class).invoke(null, str);
                if (num != null) {
                    return num.intValue();
                }
            } catch (ClassNotFoundException | IllegalAccessException | NoSuchMethodException | InvocationTargetException unused) {
            }
            return 0;
        }
    }

    public NotificationOptions(@RecentlyNonNull List<String> list, @RecentlyNonNull int[] iArr, long j, @RecentlyNonNull String str, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18, int i19, int i20, int i21, int i22, int i23, int i24, int i25, int i26, int i27, int i28, int i29, int i30, int i31, int i32, int i33, int i34, int i35, int i36, IBinder iBinder) {
        this.f10569a = new ArrayList(list);
        this.f10570b = Arrays.copyOf(iArr, iArr.length);
        this.f10571c = j;
        this.f10572d = str;
        this.f10573e = i10;
        this.f10574f = i11;
        this.f10575g = i12;
        this.f10576h = i13;
        this.f10577i = i14;
        this.j = i15;
        this.f10578k = i16;
        this.f10579l = i17;
        this.f10580m = i18;
        this.f10581n = i19;
        this.f10582o = i20;
        this.f10583p = i21;
        this.f10584q = i22;
        this.f10585r = i23;
        this.f10586s = i24;
        this.f10587t = i25;
        this.u = i26;
        this.f10588v = i27;
        this.f10589w = i28;
        this.f10590x = i29;
        this.f10591y = i30;
        this.f10592z = i31;
        this.A = i32;
        this.B = i33;
        this.C = i34;
        this.D = i35;
        this.E = i36;
        if (iBinder == null) {
            this.F = null;
        } else {
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface("com.google.android.gms.cast.framework.media.INotificationActionsProvider");
            this.F = iInterfaceQueryLocalInterface instanceof p0 ? (p0) iInterfaceQueryLocalInterface : new o0(iBinder, "com.google.android.gms.cast.framework.media.INotificationActionsProvider");
        }
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.x(parcel, 2, this.f10569a);
        int[] iArr = this.f10570b;
        h.t(parcel, 3, Arrays.copyOf(iArr, iArr.length));
        h.C(parcel, 4, 8);
        parcel.writeLong(this.f10571c);
        h.w(parcel, 5, this.f10572d);
        h.C(parcel, 6, 4);
        parcel.writeInt(this.f10573e);
        h.C(parcel, 7, 4);
        parcel.writeInt(this.f10574f);
        h.C(parcel, 8, 4);
        parcel.writeInt(this.f10575g);
        h.C(parcel, 9, 4);
        parcel.writeInt(this.f10576h);
        h.C(parcel, 10, 4);
        parcel.writeInt(this.f10577i);
        h.C(parcel, 11, 4);
        parcel.writeInt(this.j);
        h.C(parcel, 12, 4);
        parcel.writeInt(this.f10578k);
        h.C(parcel, 13, 4);
        parcel.writeInt(this.f10579l);
        h.C(parcel, 14, 4);
        parcel.writeInt(this.f10580m);
        h.C(parcel, 15, 4);
        parcel.writeInt(this.f10581n);
        h.C(parcel, 16, 4);
        parcel.writeInt(this.f10582o);
        h.C(parcel, 17, 4);
        parcel.writeInt(this.f10583p);
        h.C(parcel, 18, 4);
        parcel.writeInt(this.f10584q);
        h.C(parcel, 19, 4);
        parcel.writeInt(this.f10585r);
        h.C(parcel, 20, 4);
        parcel.writeInt(this.f10586s);
        h.C(parcel, 21, 4);
        parcel.writeInt(this.f10587t);
        h.C(parcel, 22, 4);
        parcel.writeInt(this.u);
        h.C(parcel, 23, 4);
        parcel.writeInt(this.f10588v);
        h.C(parcel, 24, 4);
        parcel.writeInt(this.f10589w);
        h.C(parcel, 25, 4);
        parcel.writeInt(this.f10590x);
        h.C(parcel, 26, 4);
        parcel.writeInt(this.f10591y);
        h.C(parcel, 27, 4);
        parcel.writeInt(this.f10592z);
        h.C(parcel, 28, 4);
        parcel.writeInt(this.A);
        h.C(parcel, 29, 4);
        parcel.writeInt(this.B);
        h.C(parcel, 30, 4);
        parcel.writeInt(this.C);
        h.C(parcel, 31, 4);
        parcel.writeInt(this.D);
        h.C(parcel, 32, 4);
        parcel.writeInt(this.E);
        p0 p0Var = this.F;
        h.s(parcel, 33, p0Var == null ? null : p0Var.asBinder());
        h.B(parcel, iA);
    }
}
