package j5;

import android.content.Intent;
import android.graphics.Bitmap;
import android.media.Rating;
import android.media.session.MediaSession;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcelable;
import android.os.ResultReceiver;
import android.os.SystemClock;
import android.support.v4.media.MediaDescriptionCompat;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.RatingCompat;
import android.support.v4.media.session.MediaControllerCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import b7.g;
import c5.d1;
import c5.f1;
import c5.g1;
import c5.h;
import c5.n0;
import c5.q1;
import c5.t0;
import c5.u0;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.i;
import d7.j0;
import e7.q;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final MediaMetadataCompat f25538l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MediaSessionCompat f25539a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Looper f25540b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b f25541c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList<InterfaceC0255a> f25542d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList<InterfaceC0255a> f25543e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h f25544f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final c[] f25545g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Map<String, c> f25546h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public e f25547i;
    public g1 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f25548k;

    /* JADX INFO: renamed from: j5.a$a, reason: collision with other inner class name */
    public interface InterfaceC0255a {
        boolean a();
    }

    public class b extends MediaSessionCompat.a implements g1.d {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f25549f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f25550g;

        public b() {
        }

        @Override // e7.j
        public final /* synthetic */ void A(int i10, int i11) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void B() {
            a aVar = a.this;
            h hVar = aVar.f25544f;
            if (a.a(aVar, 4L)) {
                if (aVar.j.k() == 1) {
                    g1 g1Var = aVar.j;
                    hVar.getClass();
                    g1Var.j();
                } else if (aVar.j.k() == 4) {
                    g1 g1Var2 = aVar.j;
                    int iH = g1Var2.h();
                    hVar.getClass();
                    g1Var2.z(iH, -9223372036854775807L);
                }
                g1 g1Var3 = aVar.j;
                g1Var3.getClass();
                hVar.getClass();
                g1Var3.m(true);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void C(TrackGroupArray trackGroupArray, g gVar) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void D() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void E(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void F(g5.a aVar) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void G() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void H(d1 d1Var) {
        }

        @Override // e7.j
        public final /* synthetic */ void I(q qVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void J(boolean z10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void K() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void L(int i10, boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void M(float f10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void N() {
            a.this.getClass();
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void O() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void Q() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void R(t0 t0Var, int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void S(int i10, boolean z10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void T() {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void U() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void V(d1 d1Var) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void W() {
            a aVar = a.this;
            if (a.a(aVar, 8L)) {
                aVar.f25544f.i(aVar.j);
            }
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void X(long j) {
            a aVar = a.this;
            if (a.a(aVar, 256L)) {
                g1 g1Var = aVar.j;
                int iH = g1Var.h();
                aVar.f25544f.getClass();
                g1Var.z(iH, j);
            }
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void Y() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void Z(boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void a(boolean z10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void a0(float f10) {
            a aVar = a.this;
            if (!a.a(aVar, 4194304L) || f10 <= 0.0f) {
                return;
            }
            h hVar = aVar.f25544f;
            g1 g1Var = aVar.j;
            f1 f1Var = new f1(f10, g1Var.getPlaybackParameters().f4994b);
            hVar.getClass();
            g1Var.setPlaybackParameters(f1Var);
        }

        @Override // e7.j
        public final /* synthetic */ void b(int i10, float f10, int i11, int i12) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void b0() {
        }

        @Override // e7.j
        public final /* synthetic */ void c() {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void c0() {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void d0(int i10) {
            a aVar = a.this;
            if (a.a(aVar, 262144L)) {
                int i11 = 1;
                if (i10 != 1) {
                    i11 = 2;
                    if (i10 != 2 && i10 != 3) {
                        i11 = 0;
                    }
                }
                h hVar = aVar.f25544f;
                g1 g1Var = aVar.j;
                hVar.getClass();
                g1Var.u(i11);
            }
        }

        @Override // r6.j
        public final /* synthetic */ void e(List list) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void e0(int i10) {
            a aVar = a.this;
            if (a.a(aVar, 2097152L)) {
                boolean z10 = true;
                if (i10 != 1 && i10 != 2) {
                    z10 = false;
                }
                h hVar = aVar.f25544f;
                g1 g1Var = aVar.j;
                hVar.getClass();
                g1Var.C(z10);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void f() {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void f0() {
            a.this.getClass();
        }

        @Override // c5.g1.b
        public final /* synthetic */ void g(int i10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void g0() {
            a.this.getClass();
        }

        @Override // c5.g1.b
        public final /* synthetic */ void h(boolean z10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void h0() {
        }

        @Override // c5.g1.b
        public final void i(g1 g1Var, g1.c cVar) {
            boolean z10;
            boolean z11;
            i iVar = cVar.f5001a;
            if (iVar.f21505a.get(12)) {
                z10 = this.f25549f != g1Var.h();
                z11 = true;
            } else {
                z10 = false;
                z11 = false;
            }
            if (iVar.f21505a.get(0)) {
                int iO = g1Var.t().o();
                int iH = g1Var.h();
                if (this.f25550g != iO || this.f25549f != iH) {
                    z11 = true;
                }
                this.f25550g = iO;
                z10 = true;
            }
            this.f25549f = g1Var.h();
            if (cVar.a(5, 6, 8, 9, 13)) {
                z11 = true;
            }
            boolean z12 = cVar.a(10) ? true : z11;
            a aVar = a.this;
            if (z12) {
                aVar.c();
            }
            if (z10) {
                aVar.b();
            }
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void i0() {
            a aVar = a.this;
            if (a.a(aVar, 1L)) {
                h hVar = aVar.f25544f;
                g1 g1Var = aVar.j;
                hVar.getClass();
                g1Var.D(true);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void j(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void k(u0 u0Var) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void l() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void m(f1 f1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void n(int i10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void o() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void p(boolean z10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void q(String str, Bundle bundle, ResultReceiver resultReceiver) {
            a aVar = a.this;
            ArrayList<InterfaceC0255a> arrayList = aVar.f25543e;
            ArrayList<InterfaceC0255a> arrayList2 = aVar.f25542d;
            if (aVar.j != null) {
                for (int i10 = 0; i10 < arrayList2.size(); i10++) {
                    if (arrayList2.get(i10).a()) {
                        return;
                    }
                }
                for (int i11 = 0; i11 < arrayList.size() && !arrayList.get(i11).a(); i11++) {
                }
            }
        }

        @Override // y5.c
        public final /* synthetic */ void r(Metadata metadata) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void s(String str, Bundle bundle) {
            a aVar = a.this;
            if (aVar.j == null || !aVar.f25546h.containsKey(str)) {
                return;
            }
            aVar.f25546h.get(str).b();
            aVar.c();
        }

        @Override // c5.g1.b
        public final /* synthetic */ void t(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void u(int i10, boolean z10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void v() {
            a aVar = a.this;
            if (a.a(aVar, 64L)) {
                aVar.f25544f.d(aVar.j);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void w(g1.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void x(q1 q1Var, int i10) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final boolean y(Intent intent) {
            a.this.getClass();
            return super.y(intent);
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.a
        public final void z() {
            a aVar = a.this;
            if (a.a(aVar, 2L)) {
                h hVar = aVar.f25544f;
                g1 g1Var = aVar.j;
                hVar.getClass();
                g1Var.m(false);
            }
        }
    }

    public interface c {
        PlaybackStateCompat.CustomAction a();

        void b();
    }

    public static final class d implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaControllerCompat f25552a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f25553b = "";

        public d(MediaControllerCompat mediaControllerCompat) {
            this.f25552a = mediaControllerCompat;
        }

        @Override // j5.a.e
        public final MediaMetadataCompat b(g1 g1Var) {
            Object obj;
            if (g1Var.t().p()) {
                return a.f25538l;
            }
            MediaMetadataCompat.b bVar = new MediaMetadataCompat.b();
            if (g1Var.a()) {
                bVar.c("android.media.metadata.ADVERTISEMENT", 1L);
            }
            bVar.c("android.media.metadata.DURATION", (g1Var.g() || g1Var.getDuration() == -9223372036854775807L) ? -1L : g1Var.getDuration());
            MediaControllerCompat mediaControllerCompat = this.f25552a;
            long j = mediaControllerCompat.a().j;
            if (j != -1) {
                List<MediaSession.QueueItem> queue = mediaControllerCompat.f1162a.f1164a.getQueue();
                ArrayList arrayListA = queue != null ? MediaSessionCompat.QueueItem.a(queue) : null;
                for (int i10 = 0; arrayListA != null && i10 < arrayListA.size(); i10++) {
                    MediaSessionCompat.QueueItem queueItem = (MediaSessionCompat.QueueItem) arrayListA.get(i10);
                    if (queueItem.f1184b == j) {
                        MediaDescriptionCompat mediaDescriptionCompat = queueItem.f1183a;
                        Bundle bundle = mediaDescriptionCompat.f1148g;
                        if (bundle != null) {
                            for (String str : bundle.keySet()) {
                                Object obj2 = bundle.get(str);
                                boolean z10 = obj2 instanceof String;
                                String str2 = this.f25553b;
                                if (z10) {
                                    bVar.d(a9.a.d(str2, str), (String) obj2);
                                } else {
                                    boolean z11 = obj2 instanceof CharSequence;
                                    Bundle bundle2 = bVar.f1158a;
                                    if (z11) {
                                        String strD = a9.a.d(str2, str);
                                        CharSequence charSequence = (CharSequence) obj2;
                                        v.a<String, Integer> aVar = MediaMetadataCompat.f1151d;
                                        if (aVar.containsKey(strD) && aVar.get(strD).intValue() != 1) {
                                            throw new IllegalArgumentException(a0.a.b("The ", strD, " key cannot be used to put a CharSequence"));
                                        }
                                        bundle2.putCharSequence(strD, charSequence);
                                    } else if (obj2 instanceof Long) {
                                        bVar.c(a9.a.d(str2, str), ((Long) obj2).longValue());
                                    } else if (obj2 instanceof Integer) {
                                        bVar.c(a9.a.d(str2, str), ((Integer) obj2).intValue());
                                    } else if (obj2 instanceof Bitmap) {
                                        bVar.b(a9.a.d(str2, str), (Bitmap) obj2);
                                    } else if (obj2 instanceof RatingCompat) {
                                        String strD2 = a9.a.d(str2, str);
                                        RatingCompat ratingCompat = (RatingCompat) obj2;
                                        float f10 = ratingCompat.f1160b;
                                        int i11 = ratingCompat.f1159a;
                                        v.a<String, Integer> aVar2 = MediaMetadataCompat.f1151d;
                                        if (aVar2.containsKey(strD2) && aVar2.get(strD2).intValue() != 3) {
                                            throw new IllegalArgumentException(a0.a.b("The ", strD2, " key cannot be used to put a Rating"));
                                        }
                                        if (ratingCompat.f1161c != null) {
                                            obj = ratingCompat.f1161c;
                                        } else {
                                            if (ratingCompat.a()) {
                                                switch (i11) {
                                                    case 1:
                                                        ratingCompat.f1161c = Rating.newHeartRating(i11 == 1 && f10 == 1.0f);
                                                        break;
                                                    case 2:
                                                        ratingCompat.f1161c = Rating.newThumbRating(i11 == 2 && f10 == 1.0f);
                                                        break;
                                                    case 3:
                                                    case 4:
                                                    case 5:
                                                        if ((i11 != 3 && i11 != 4 && i11 != 5) || !ratingCompat.a()) {
                                                            f10 = -1.0f;
                                                        }
                                                        ratingCompat.f1161c = Rating.newStarRating(i11, f10);
                                                        break;
                                                    case 6:
                                                        if (i11 != 6 || !ratingCompat.a()) {
                                                            f10 = -1.0f;
                                                        }
                                                        ratingCompat.f1161c = Rating.newPercentageRating(f10);
                                                        break;
                                                    default:
                                                        obj = null;
                                                        break;
                                                }
                                            } else {
                                                ratingCompat.f1161c = Rating.newUnratedRating(i11);
                                            }
                                            obj = ratingCompat.f1161c;
                                        }
                                        bundle2.putParcelable(strD2, (Parcelable) obj);
                                    } else {
                                        continue;
                                    }
                                }
                            }
                        }
                        CharSequence charSequence2 = mediaDescriptionCompat.f1143b;
                        if (charSequence2 != null) {
                            String strValueOf = String.valueOf(charSequence2);
                            bVar.d("android.media.metadata.TITLE", strValueOf);
                            bVar.d("android.media.metadata.DISPLAY_TITLE", strValueOf);
                        }
                        CharSequence charSequence3 = mediaDescriptionCompat.f1144c;
                        if (charSequence3 != null) {
                            bVar.d("android.media.metadata.DISPLAY_SUBTITLE", String.valueOf(charSequence3));
                        }
                        CharSequence charSequence4 = mediaDescriptionCompat.f1145d;
                        if (charSequence4 != null) {
                            bVar.d("android.media.metadata.DISPLAY_DESCRIPTION", String.valueOf(charSequence4));
                        }
                        Bitmap bitmap = mediaDescriptionCompat.f1146e;
                        if (bitmap != null) {
                            bVar.b("android.media.metadata.DISPLAY_ICON", bitmap);
                        }
                        Uri uri = mediaDescriptionCompat.f1147f;
                        if (uri != null) {
                            bVar.d("android.media.metadata.DISPLAY_ICON_URI", String.valueOf(uri));
                        }
                        String str3 = mediaDescriptionCompat.f1142a;
                        if (str3 != null) {
                            bVar.d("android.media.metadata.MEDIA_ID", str3);
                        }
                        Uri uri2 = mediaDescriptionCompat.f1149h;
                        if (uri2 != null) {
                            bVar.d("android.media.metadata.MEDIA_URI", String.valueOf(uri2));
                        }
                    }
                }
            }
            return bVar.a();
        }
    }

    public interface e {
        MediaMetadataCompat b(g1 g1Var);
    }

    static {
        n0.a("goog.exo.mediasession");
        f25538l = new MediaMetadataCompat(new Bundle());
    }

    public a(MediaSessionCompat mediaSessionCompat) {
        this.f25539a = mediaSessionCompat;
        int i10 = j0.f21513a;
        Looper looperMyLooper = Looper.myLooper();
        looperMyLooper = looperMyLooper == null ? Looper.getMainLooper() : looperMyLooper;
        this.f25540b = looperMyLooper;
        b bVar = new b();
        this.f25541c = bVar;
        this.f25542d = new ArrayList<>();
        this.f25543e = new ArrayList<>();
        this.f25544f = new h();
        this.f25545g = new c[0];
        this.f25546h = Collections.EMPTY_MAP;
        this.f25547i = new d(mediaSessionCompat.f1181b);
        this.f25548k = 2360143L;
        mediaSessionCompat.f1180a.f1197a.setFlags(3);
        mediaSessionCompat.e(bVar, new Handler(looperMyLooper));
    }

    public static boolean a(a aVar, long j) {
        return (aVar.j == null || (j & aVar.f25548k) == 0) ? false : true;
    }

    public final void b() {
        g1 g1Var;
        e eVar = this.f25547i;
        this.f25539a.f((eVar == null || (g1Var = this.j) == null) ? f25538l : eVar.b(g1Var));
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0084  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void c() {
        int i10;
        ArrayList arrayList = new ArrayList();
        g1 g1Var = this.j;
        MediaSessionCompat mediaSessionCompat = this.f25539a;
        if (g1Var == null) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            mediaSessionCompat.h(0);
            mediaSessionCompat.i(0);
            mediaSessionCompat.g(new PlaybackStateCompat(0, 0L, 0L, 0.0f, 0L, 0, null, jElapsedRealtime, arrayList, -1L, null));
            return;
        }
        HashMap map = new HashMap();
        for (c cVar : this.f25545g) {
            PlaybackStateCompat.CustomAction customActionA = cVar.a();
            if (customActionA != null) {
                map.put(customActionA.f1224a, cVar);
                arrayList.add(customActionA);
            }
        }
        this.f25546h = DesugarCollections.unmodifiableMap(map);
        Bundle bundle = new Bundle();
        int i11 = 2;
        if (g1Var.l() == null) {
            int iK = g1Var.k();
            boolean zB = g1Var.B();
            if (iK != 2) {
                i10 = 3;
                if (iK != 3) {
                    i10 = iK != 4 ? 0 : 1;
                } else if (!zB) {
                    i10 = 2;
                }
            } else if (zB) {
                i10 = 6;
            } else {
                i10 = 2;
            }
        } else {
            i10 = 7;
        }
        float f10 = g1Var.getPlaybackParameters().f4993a;
        bundle.putFloat("EXO_SPEED", f10);
        if (!g1Var.isPlaying()) {
            f10 = 0.0f;
        }
        t0 t0VarC = g1Var.c();
        if (t0VarC != null) {
            String str = t0VarC.f5243a;
            if (!"".equals(str)) {
                bundle.putString("androidx.media.PlaybackStateCompat.Extras.KEY_MEDIA_ID", str);
            }
        }
        boolean zP = g1Var.p(4);
        boolean zP2 = g1Var.p(10);
        h hVar = this.f25544f;
        boolean z10 = zP2 && hVar.h();
        boolean z11 = g1Var.p(11) && hVar.k();
        if (!g1Var.t().p()) {
            g1Var.a();
        }
        long j = zP ? 6554375L : 6554119L;
        if (z11) {
            j |= 64;
        }
        if (z10) {
            j |= 8;
        }
        long j10 = this.f25548k & j;
        float f11 = f10;
        long jK = g1Var.K();
        long currentPosition = g1Var.getCurrentPosition();
        int i12 = i10;
        long jElapsedRealtime2 = SystemClock.elapsedRealtime();
        int iW = g1Var.w();
        if (iW == 1) {
            i11 = 1;
        } else if (iW != 2) {
            i11 = 0;
        }
        mediaSessionCompat.h(i11);
        mediaSessionCompat.i(g1Var.L() ? 1 : 0);
        mediaSessionCompat.g(new PlaybackStateCompat(i12, currentPosition, jK, f11, j10, 0, null, jElapsedRealtime2, arrayList, -1L, bundle));
    }

    public final void d(g1 g1Var) {
        d7.a.b(g1Var == null || g1Var.v() == this.f25540b);
        g1 g1Var2 = this.j;
        b bVar = this.f25541c;
        if (g1Var2 != null) {
            g1Var2.n(bVar);
        }
        this.j = g1Var;
        if (g1Var != null) {
            g1Var.d(bVar);
        }
        c();
        b();
    }
}
