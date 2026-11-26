package android.support.v4.media.session;

import a0.g;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.media.MediaMetadata;
import android.media.Rating;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.net.Uri;
import android.os.BadParcelableException;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteCallbackList;
import android.os.RemoteException;
import android.os.ResultReceiver;
import android.os.SystemClock;
import android.support.v4.media.MediaDescriptionCompat;
import android.support.v4.media.MediaMetadataCompat;
import android.support.v4.media.RatingCompat;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.ViewConfiguration;
import androidx.media.j;
import androidx.media.l;
import androidx.versionedparcelable.ParcelImpl;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class MediaSessionCompat {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f1178d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static int f1179e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f1180a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MediaControllerCompat f1181b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<f> f1182c = new ArrayList<>();

    public static final class QueueItem implements Parcelable {
        public static final Parcelable.Creator<QueueItem> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaDescriptionCompat f1183a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f1184b;

        public class a implements Parcelable.Creator<QueueItem> {
            @Override // android.os.Parcelable.Creator
            public final QueueItem createFromParcel(Parcel parcel) {
                return new QueueItem(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final QueueItem[] newArray(int i10) {
                return new QueueItem[i10];
            }
        }

        public QueueItem(Parcel parcel) {
            this.f1183a = MediaDescriptionCompat.CREATOR.createFromParcel(parcel);
            this.f1184b = parcel.readLong();
        }

        public QueueItem(MediaDescriptionCompat mediaDescriptionCompat, long j) {
            if (mediaDescriptionCompat == null) {
                throw new IllegalArgumentException("Description cannot be null");
            }
            if (j == -1) {
                throw new IllegalArgumentException("Id cannot be QueueItem.UNKNOWN_ID");
            }
            this.f1183a = mediaDescriptionCompat;
            this.f1184b = j;
        }

        public static ArrayList a(List list) {
            QueueItem queueItem;
            if (list == null) {
                return null;
            }
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (obj != null) {
                    MediaSession.QueueItem queueItem2 = (MediaSession.QueueItem) obj;
                    queueItem = new QueueItem(MediaDescriptionCompat.a(queueItem2.getDescription()), queueItem2.getQueueId());
                } else {
                    queueItem = null;
                }
                arrayList.add(queueItem);
            }
            return arrayList;
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("MediaSession.QueueItem {Description=");
            sb2.append(this.f1183a);
            sb2.append(", Id=");
            return g.d(sb2, this.f1184b, " }");
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            this.f1183a.writeToParcel(parcel, i10);
            parcel.writeLong(this.f1184b);
        }
    }

    public static final class ResultReceiverWrapper implements Parcelable {
        public static final Parcelable.Creator<ResultReceiverWrapper> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ResultReceiver f1185a;

        public class a implements Parcelable.Creator<ResultReceiverWrapper> {
            @Override // android.os.Parcelable.Creator
            public final ResultReceiverWrapper createFromParcel(Parcel parcel) {
                ResultReceiverWrapper resultReceiverWrapper = new ResultReceiverWrapper();
                resultReceiverWrapper.f1185a = (ResultReceiver) ResultReceiver.CREATOR.createFromParcel(parcel);
                return resultReceiverWrapper;
            }

            @Override // android.os.Parcelable.Creator
            public final ResultReceiverWrapper[] newArray(int i10) {
                return new ResultReceiverWrapper[i10];
            }
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            this.f1185a.writeToParcel(parcel, i10);
        }
    }

    public static final class Token implements Parcelable {
        public static final Parcelable.Creator<Token> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f1187b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public android.support.v4.media.session.b f1188c;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f1186a = new Object();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public f2.d f1189d = null;

        public class a implements Parcelable.Creator<Token> {
            @Override // android.os.Parcelable.Creator
            public final Token createFromParcel(Parcel parcel) {
                return new Token(parcel.readParcelable(null), null);
            }

            @Override // android.os.Parcelable.Creator
            public final Token[] newArray(int i10) {
                return new Token[i10];
            }
        }

        public Token(Object obj, c.a aVar) {
            this.f1187b = obj;
            this.f1188c = aVar;
        }

        public final android.support.v4.media.session.b a() {
            android.support.v4.media.session.b bVar;
            synchronized (this.f1186a) {
                bVar = this.f1188c;
            }
            return bVar;
        }

        public final void c(android.support.v4.media.session.b bVar) {
            synchronized (this.f1186a) {
                this.f1188c = bVar;
            }
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final void e(f2.d dVar) {
            synchronized (this.f1186a) {
                this.f1189d = dVar;
            }
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Token)) {
                return false;
            }
            Object obj2 = ((Token) obj).f1187b;
            Object obj3 = this.f1187b;
            if (obj3 == null) {
                return obj2 == null;
            }
            if (obj2 == null) {
                return false;
            }
            return obj3.equals(obj2);
        }

        public final int hashCode() {
            Object obj = this.f1187b;
            if (obj == null) {
                return 0;
            }
            return obj.hashCode();
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeParcelable((Parcelable) this.f1187b, i10);
        }
    }

    public static abstract class a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f1192c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public HandlerC0007a f1194e;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f1190a = new Object();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final b f1191b = new b();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public WeakReference<b> f1193d = new WeakReference<>(null);

        /* JADX INFO: renamed from: android.support.v4.media.session.MediaSessionCompat$a$a, reason: collision with other inner class name */
        public class HandlerC0007a extends Handler {
            public HandlerC0007a(Looper looper) {
                super(looper);
            }

            @Override // android.os.Handler
            public final void handleMessage(Message message) {
                b bVar;
                a aVar;
                HandlerC0007a handlerC0007a;
                if (message.what == 1) {
                    synchronized (a.this.f1190a) {
                        bVar = a.this.f1193d.get();
                        aVar = a.this;
                        handlerC0007a = aVar.f1194e;
                    }
                    if (bVar == null || aVar != bVar.a() || handlerC0007a == null) {
                        return;
                    }
                    bVar.b((j) message.obj);
                    a.this.d(bVar, handlerC0007a);
                    bVar.b(null);
                }
            }
        }

        public class b extends MediaSession.Callback {
            public b() {
            }

            public static void b(c cVar) {
                int i10 = Build.VERSION.SDK_INT;
                if (i10 >= 28) {
                    return;
                }
                MediaSession mediaSession = cVar.f1197a;
                String str = null;
                if (i10 >= 24) {
                    try {
                        str = (String) mediaSession.getClass().getMethod("getCallingPackage", null).invoke(mediaSession, null);
                    } catch (Exception e10) {
                        Log.e("MediaSessionCompat", "Cannot execute MediaSession.getCallingPackage()", e10);
                    }
                }
                if (TextUtils.isEmpty(str)) {
                    str = "android.media.session.MediaController";
                }
                cVar.b(new j(str, -1, -1));
            }

            public final c a() {
                c cVar;
                synchronized (a.this.f1190a) {
                    cVar = (c) a.this.f1193d.get();
                }
                if (cVar == null || a.this != cVar.a()) {
                    return null;
                }
                return cVar;
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onCommand(String str, Bundle bundle, ResultReceiver resultReceiver) {
                f2.d dVar;
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                try {
                    if (str.equals("android.support.v4.media.session.command.GET_EXTRA_BINDER")) {
                        Bundle bundle2 = new Bundle();
                        Token token = cVarA.f1198b;
                        android.support.v4.media.session.b bVarA = token.a();
                        bundle2.putBinder("android.support.v4.media.session.EXTRA_BINDER", bVarA == null ? null : bVarA.asBinder());
                        synchronized (token.f1186a) {
                            dVar = token.f1189d;
                        }
                        if (dVar != null) {
                            Bundle bundle3 = new Bundle();
                            bundle3.putParcelable("a", new ParcelImpl(dVar));
                            bundle2.putParcelable("android.support.v4.media.session.SESSION_TOKEN2", bundle3);
                        }
                        resultReceiver.send(0, bundle2);
                    } else if (str.equals("android.support.v4.media.session.command.ADD_QUEUE_ITEM")) {
                        a aVar = a.this;
                        aVar.l();
                    } else if (str.equals("android.support.v4.media.session.command.ADD_QUEUE_ITEM_AT")) {
                        a aVar2 = a.this;
                        bundle.getInt("android.support.v4.media.session.command.ARGUMENT_INDEX");
                        aVar2.o();
                    } else if (str.equals("android.support.v4.media.session.command.REMOVE_QUEUE_ITEM")) {
                        a aVar3 = a.this;
                        aVar3.U();
                    } else if (!str.equals("android.support.v4.media.session.command.REMOVE_QUEUE_ITEM_AT")) {
                        a.this.q(str, bundle, resultReceiver);
                    }
                } catch (BadParcelableException unused) {
                    Log.e("MediaSessionCompat", "Could not unparcel the extra data.");
                }
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onCustomAction(String str, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                try {
                    boolean zEquals = str.equals("android.support.v4.media.session.action.PLAY_FROM_URI");
                    a aVar = a.this;
                    if (zEquals) {
                        MediaSessionCompat.a(bundle.getBundle("android.support.v4.media.session.action.ARGUMENT_EXTRAS"));
                        aVar.K();
                    } else if (str.equals("android.support.v4.media.session.action.PREPARE")) {
                        aVar.N();
                    } else if (str.equals("android.support.v4.media.session.action.PREPARE_FROM_MEDIA_ID")) {
                        bundle.getString("android.support.v4.media.session.action.ARGUMENT_MEDIA_ID");
                        MediaSessionCompat.a(bundle.getBundle("android.support.v4.media.session.action.ARGUMENT_EXTRAS"));
                        aVar.O();
                    } else if (str.equals("android.support.v4.media.session.action.PREPARE_FROM_SEARCH")) {
                        bundle.getString("android.support.v4.media.session.action.ARGUMENT_QUERY");
                        MediaSessionCompat.a(bundle.getBundle("android.support.v4.media.session.action.ARGUMENT_EXTRAS"));
                        aVar.Q();
                    } else if (str.equals("android.support.v4.media.session.action.PREPARE_FROM_URI")) {
                        MediaSessionCompat.a(bundle.getBundle("android.support.v4.media.session.action.ARGUMENT_EXTRAS"));
                        aVar.T();
                    } else if (str.equals("android.support.v4.media.session.action.SET_CAPTIONING_ENABLED")) {
                        bundle.getBoolean("android.support.v4.media.session.action.ARGUMENT_CAPTIONING_ENABLED");
                        aVar.Y();
                    } else if (str.equals("android.support.v4.media.session.action.SET_REPEAT_MODE")) {
                        aVar.d0(bundle.getInt("android.support.v4.media.session.action.ARGUMENT_REPEAT_MODE"));
                    } else if (str.equals("android.support.v4.media.session.action.SET_SHUFFLE_MODE")) {
                        aVar.e0(bundle.getInt("android.support.v4.media.session.action.ARGUMENT_SHUFFLE_MODE"));
                    } else if (str.equals("android.support.v4.media.session.action.SET_RATING")) {
                        MediaSessionCompat.a(bundle.getBundle("android.support.v4.media.session.action.ARGUMENT_EXTRAS"));
                        aVar.c0();
                    } else if (str.equals("android.support.v4.media.session.action.SET_PLAYBACK_SPEED")) {
                        aVar.a0(bundle.getFloat("android.support.v4.media.session.action.ARGUMENT_PLAYBACK_SPEED", 1.0f));
                    } else {
                        aVar.s(str, bundle);
                    }
                } catch (BadParcelableException unused) {
                    Log.e("MediaSessionCompat", "Could not unparcel the data.");
                }
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onFastForward() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.v();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final boolean onMediaButtonEvent(Intent intent) {
                c cVarA = a();
                if (cVarA == null) {
                    return false;
                }
                b(cVarA);
                boolean zY = a.this.y(intent);
                cVarA.b(null);
                return zY || super.onMediaButtonEvent(intent);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPause() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.z();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPlay() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.B();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPlayFromMediaId(String str, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                a.this.D();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPlayFromSearch(String str, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                a.this.G();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPlayFromUri(Uri uri, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                a.this.K();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPrepare() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.N();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPrepareFromMediaId(String str, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                a.this.O();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPrepareFromSearch(String str, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                a.this.Q();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onPrepareFromUri(Uri uri, Bundle bundle) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                MediaSessionCompat.a(bundle);
                b(cVarA);
                a.this.T();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onRewind() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.W();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onSeekTo(long j) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.X(j);
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onSetPlaybackSpeed(float f10) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.a0(f10);
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onSetRating(Rating rating) {
                float f10;
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                if (rating != null) {
                    int ratingStyle = rating.getRatingStyle();
                    RatingCompat ratingCompat = null;
                    if (rating.isRated()) {
                        switch (ratingStyle) {
                            case 1:
                                ratingCompat = new RatingCompat(1, rating.hasHeart() ? 1.0f : 0.0f);
                                break;
                            case 2:
                                ratingCompat = new RatingCompat(2, rating.isThumbUp() ? 1.0f : 0.0f);
                                break;
                            case 3:
                            case 4:
                            case 5:
                                float starRating = rating.getStarRating();
                                if (ratingStyle == 3) {
                                    f10 = 3.0f;
                                } else if (ratingStyle == 4) {
                                    f10 = 4.0f;
                                } else if (ratingStyle != 5) {
                                    Log.e("Rating", "Invalid rating style (" + ratingStyle + ") for a star rating");
                                } else {
                                    f10 = 5.0f;
                                }
                                if (starRating >= 0.0f && starRating <= f10) {
                                    ratingCompat = new RatingCompat(ratingStyle, starRating);
                                } else {
                                    Log.e("Rating", "Trying to set out of range star-based rating");
                                }
                                break;
                            case 6:
                                float percentRating = rating.getPercentRating();
                                if (percentRating >= 0.0f && percentRating <= 100.0f) {
                                    ratingCompat = new RatingCompat(6, percentRating);
                                } else {
                                    Log.e("Rating", "Invalid percentage-based rating value");
                                }
                                break;
                        }
                    } else {
                        switch (ratingStyle) {
                            case 1:
                            case 2:
                            case 3:
                            case 4:
                            case 5:
                            case 6:
                                ratingCompat = new RatingCompat(ratingStyle, -1.0f);
                                break;
                        }
                    }
                    ratingCompat.f1161c = rating;
                }
                a.this.b0();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onSkipToNext() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.f0();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onSkipToPrevious() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.g0();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onSkipToQueueItem(long j) {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.h0();
                cVarA.b(null);
            }

            @Override // android.media.session.MediaSession.Callback
            public final void onStop() {
                c cVarA = a();
                if (cVarA == null) {
                    return;
                }
                b(cVarA);
                a.this.i0();
                cVarA.b(null);
            }
        }

        public void B() {
        }

        public void D() {
        }

        public void G() {
        }

        public void K() {
        }

        public void N() {
        }

        public void O() {
        }

        public void Q() {
        }

        public void T() {
        }

        public void U() {
        }

        public void W() {
        }

        public void X(long j) {
        }

        public void Y() {
        }

        public void a0(float f10) {
        }

        public void b0() {
        }

        public void c0() {
        }

        public final void d(b bVar, Handler handler) {
            if (this.f1192c) {
                this.f1192c = false;
                handler.removeMessages(1);
                PlaybackStateCompat playbackStateCompatK = bVar.k();
                long j = playbackStateCompatK == null ? 0L : playbackStateCompatK.f1217e;
                boolean z10 = playbackStateCompatK != null && playbackStateCompatK.f1213a == 3;
                boolean z11 = (516 & j) != 0;
                boolean z12 = (j & 514) != 0;
                if (z10 && z12) {
                    z();
                } else {
                    if (z10 || !z11) {
                        return;
                    }
                    B();
                }
            }
        }

        public void d0(int i10) {
        }

        public void e0(int i10) {
        }

        public void f0() {
        }

        public void g0() {
        }

        public void h0() {
        }

        public void i0() {
        }

        public final void j0(b bVar, Handler handler) {
            synchronized (this.f1190a) {
                try {
                    this.f1193d = new WeakReference<>(bVar);
                    HandlerC0007a handlerC0007a = this.f1194e;
                    HandlerC0007a handlerC0007a2 = null;
                    if (handlerC0007a != null) {
                        handlerC0007a.removeCallbacksAndMessages(null);
                    }
                    if (bVar != null && handler != null) {
                        handlerC0007a2 = new HandlerC0007a(handler.getLooper());
                    }
                    this.f1194e = handlerC0007a2;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public void l() {
        }

        public void o() {
        }

        public void q(String str, Bundle bundle, ResultReceiver resultReceiver) {
        }

        public void s(String str, Bundle bundle) {
        }

        public void v() {
        }

        public boolean y(Intent intent) {
            b bVar;
            HandlerC0007a handlerC0007a;
            KeyEvent keyEvent;
            if (Build.VERSION.SDK_INT < 27) {
                synchronized (this.f1190a) {
                    bVar = this.f1193d.get();
                    handlerC0007a = this.f1194e;
                }
                if (bVar != null && handlerC0007a != null && (keyEvent = (KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT")) != null && keyEvent.getAction() == 0) {
                    j jVarC = bVar.c();
                    int keyCode = keyEvent.getKeyCode();
                    if (keyCode != 79 && keyCode != 85) {
                        d(bVar, handlerC0007a);
                        return false;
                    }
                    if (keyEvent.getRepeatCount() != 0) {
                        d(bVar, handlerC0007a);
                        return true;
                    }
                    if (!this.f1192c) {
                        this.f1192c = true;
                        handlerC0007a.sendMessageDelayed(handlerC0007a.obtainMessage(1, jVarC), ViewConfiguration.getDoubleTapTimeout());
                        return true;
                    }
                    handlerC0007a.removeMessages(1);
                    this.f1192c = false;
                    PlaybackStateCompat playbackStateCompatK = bVar.k();
                    if (((playbackStateCompatK == null ? 0L : playbackStateCompatK.f1217e) & 32) != 0) {
                        f0();
                    }
                    return true;
                }
            }
            return false;
        }

        public void z() {
        }
    }

    public interface b {
        a a();

        void b(j jVar);

        j c();

        PlaybackStateCompat k();
    }

    public static class c implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaSession f1197a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Token f1198b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object f1199c = new Object();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f1200d = false;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final RemoteCallbackList<android.support.v4.media.session.a> f1201e = new RemoteCallbackList<>();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public PlaybackStateCompat f1202f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public MediaMetadataCompat f1203g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f1204h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f1205i;
        public a j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public j f1206k;

        public class a extends android.support.v4.media.session.b.a {
            public a() {
                attachInterface(this, "android.support.v4.media.session.IMediaSession");
            }

            @Override // android.support.v4.media.session.b
            public final void A() {
            }

            @Override // android.support.v4.media.session.b
            public final CharSequence B0() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void C0(android.support.v4.media.session.a aVar) {
                c.this.f1201e.unregister(aVar);
            }

            @Override // android.support.v4.media.session.b
            public final void D0(int i10, int i11) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void E(Bundle bundle, String str) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final Bundle G() {
                return null;
            }

            @Override // android.support.v4.media.session.b
            public final void G0() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void H(Uri uri, Bundle bundle) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final boolean M(KeyEvent keyEvent) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void M0(float f10) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void N(RatingCompat ratingCompat, Bundle bundle) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void P(MediaDescriptionCompat mediaDescriptionCompat, int i10) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final String R() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void S0(boolean z10) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final int U() {
                return c.this.f1205i;
            }

            @Override // android.support.v4.media.session.b
            public final void V(int i10) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void W() {
            }

            @Override // android.support.v4.media.session.b
            public final void Z(Bundle bundle, String str) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final List<QueueItem> a1() {
                return null;
            }

            @Override // android.support.v4.media.session.b
            public final void b0(String str, Bundle bundle, ResultReceiverWrapper resultReceiverWrapper) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void c0() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void c1(Bundle bundle, String str) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void f0(long j) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final ParcelableVolumeInfo g1() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final Bundle getExtras() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void h0(int i10) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void j() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final String j0() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final PlaybackStateCompat k() {
                c cVar = c.this;
                return MediaSessionCompat.b(cVar.f1202f, cVar.f1203g);
            }

            @Override // android.support.v4.media.session.b
            public final MediaMetadataCompat n() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void next() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void o0(android.support.v4.media.session.a aVar) {
                c cVar = c.this;
                if (cVar.f1200d) {
                    return;
                }
                cVar.f1201e.register(aVar, new j("android.media.session.MediaController", Binder.getCallingPid(), Binder.getCallingUid()));
            }

            @Override // android.support.v4.media.session.b
            public final void pause() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void play() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void previous() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void q0(RatingCompat ratingCompat) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void q1(Bundle bundle, String str) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void r0(MediaDescriptionCompat mediaDescriptionCompat) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void s(long j) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final boolean s0() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void stop() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void u(int i10) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void u0(MediaDescriptionCompat mediaDescriptionCompat) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final long v() {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final int w() {
                return c.this.f1204h;
            }

            @Override // android.support.v4.media.session.b
            public final void x(Bundle bundle, String str) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void y(Uri uri, Bundle bundle) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final void y0(int i10, int i11) {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.b
            public final PendingIntent z() {
                throw new AssertionError();
            }
        }

        public c(MediaSession mediaSession) {
            this.f1197a = mediaSession;
            this.f1198b = new Token(mediaSession.getSessionToken(), new a());
            mediaSession.setFlags(3);
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.b
        public final a a() {
            a aVar;
            synchronized (this.f1199c) {
                aVar = this.j;
            }
            return aVar;
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.b
        public void b(j jVar) {
            synchronized (this.f1199c) {
                this.f1206k = jVar;
            }
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.b
        public j c() {
            j jVar;
            synchronized (this.f1199c) {
                jVar = this.f1206k;
            }
            return jVar;
        }

        public final void d(a aVar, Handler handler) {
            synchronized (this.f1199c) {
                try {
                    this.j = aVar;
                    this.f1197a.setCallback(aVar == null ? null : aVar.f1191b, handler);
                    if (aVar != null) {
                        aVar.j0(this, handler);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.b
        public final PlaybackStateCompat k() {
            return this.f1202f;
        }
    }

    public static class d extends c {
        @Override // android.support.v4.media.session.MediaSessionCompat.c, android.support.v4.media.session.MediaSessionCompat.b
        public final void b(j jVar) {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.c, android.support.v4.media.session.MediaSessionCompat.b
        public final j c() {
            MediaSessionManager.RemoteUserInfo currentControllerInfo = this.f1197a.getCurrentControllerInfo();
            j jVar = new j();
            String packageName = currentControllerInfo.getPackageName();
            if (packageName == null) {
                throw new NullPointerException("package shouldn't be null");
            }
            if (TextUtils.isEmpty(packageName)) {
                throw new IllegalArgumentException("packageName should be nonempty");
            }
            jVar.f3089a = new l(currentControllerInfo.getPackageName(), currentControllerInfo.getPid(), currentControllerInfo.getUid());
            return jVar;
        }
    }

    public static class e extends d {
    }

    public interface f {
        void a();
    }

    static {
        f1178d = Build.VERSION.CODENAME.equals("S") ? 33554432 : 0;
    }

    public MediaSessionCompat(Context context, String str, ComponentName componentName, PendingIntent pendingIntent) {
        if (context == null) {
            throw new IllegalArgumentException("context must not be null");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("tag must not be null or empty");
        }
        if (componentName == null) {
            int i10 = p1.a.f30766a;
            Intent intent = new Intent("android.intent.action.MEDIA_BUTTON");
            intent.setPackage(context.getPackageName());
            List<ResolveInfo> listQueryBroadcastReceivers = context.getPackageManager().queryBroadcastReceivers(intent, 0);
            if (listQueryBroadcastReceivers.size() == 1) {
                ActivityInfo activityInfo = listQueryBroadcastReceivers.get(0).activityInfo;
                componentName = new ComponentName(activityInfo.packageName, activityInfo.name);
            } else {
                if (listQueryBroadcastReceivers.size() > 1) {
                    Log.w("MediaButtonReceiver", "More than one BroadcastReceiver that handles android.intent.action.MEDIA_BUTTON was found, returning null.");
                }
                componentName = null;
            }
            if (componentName == null) {
                Log.w("MediaSessionCompat", "Couldn't find a unique registered media button receiver in the given context.");
            }
        }
        if (componentName != null && pendingIntent == null) {
            Intent intent2 = new Intent("android.intent.action.MEDIA_BUTTON");
            intent2.setComponent(componentName);
            pendingIntent = PendingIntent.getBroadcast(context, 0, intent2, f1178d);
        }
        int i11 = Build.VERSION.SDK_INT;
        MediaSession mediaSessionA = i11 >= 29 ? android.support.v4.media.session.c.a(context, str) : new MediaSession(context, str);
        if (i11 >= 29) {
            this.f1180a = new e(mediaSessionA);
        } else if (i11 >= 28) {
            this.f1180a = new d(mediaSessionA);
        } else {
            this.f1180a = new c(mediaSessionA);
        }
        e(new android.support.v4.media.session.d(), new Handler(Looper.myLooper() != null ? Looper.myLooper() : Looper.getMainLooper()));
        this.f1180a.f1197a.setMediaButtonReceiver(pendingIntent);
        this.f1181b = new MediaControllerCompat(context, this);
        if (f1179e == 0) {
            f1179e = (int) (TypedValue.applyDimension(1, 320.0f, context.getResources().getDisplayMetrics()) + 0.5f);
        }
    }

    public static void a(Bundle bundle) {
        if (bundle != null) {
            bundle.setClassLoader(MediaSessionCompat.class.getClassLoader());
        }
    }

    public static PlaybackStateCompat b(PlaybackStateCompat playbackStateCompat, MediaMetadataCompat mediaMetadataCompat) {
        long j;
        if (playbackStateCompat != null) {
            float f10 = playbackStateCompat.f1216d;
            long j10 = playbackStateCompat.f1220h;
            int i10 = playbackStateCompat.f1213a;
            long j11 = playbackStateCompat.f1214b;
            long j12 = -1;
            if (j11 != -1 && ((i10 == 3 || i10 == 4 || i10 == 5) && j10 > 0)) {
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                long j13 = ((long) (f10 * (jElapsedRealtime - j10))) + j11;
                if (mediaMetadataCompat != null) {
                    Bundle bundle = mediaMetadataCompat.f1155a;
                    if (bundle.containsKey("android.media.metadata.DURATION")) {
                        j12 = bundle.getLong("android.media.metadata.DURATION", 0L);
                    }
                }
                if (j12 < 0 || j13 <= j12) {
                    j = j13 < 0 ? 0L : j13;
                } else {
                    j = j12;
                }
                ArrayList arrayList = new ArrayList();
                long j14 = playbackStateCompat.f1215c;
                long j15 = playbackStateCompat.f1217e;
                int i11 = playbackStateCompat.f1218f;
                CharSequence charSequence = playbackStateCompat.f1219g;
                ArrayList arrayList2 = playbackStateCompat.f1221i;
                if (arrayList2 != null) {
                    arrayList.addAll(arrayList2);
                }
                return new PlaybackStateCompat(playbackStateCompat.f1213a, j, j14, playbackStateCompat.f1216d, j15, i11, charSequence, jElapsedRealtime, arrayList, playbackStateCompat.j, playbackStateCompat.f1222k);
            }
        }
        return playbackStateCompat;
    }

    public static Bundle j(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        a(bundle);
        try {
            bundle.isEmpty();
            return bundle;
        } catch (BadParcelableException unused) {
            Log.e("MediaSessionCompat", "Could not unparcel the data.");
            return null;
        }
    }

    public final void c() {
        c cVar = this.f1180a;
        MediaSession mediaSession = cVar.f1197a;
        cVar.f1200d = true;
        cVar.f1201e.kill();
        if (Build.VERSION.SDK_INT == 27) {
            try {
                Field declaredField = mediaSession.getClass().getDeclaredField("mCallback");
                declaredField.setAccessible(true);
                Handler handler = (Handler) declaredField.get(mediaSession);
                if (handler != null) {
                    handler.removeCallbacksAndMessages(null);
                }
            } catch (Exception e10) {
                Log.w("MediaSessionCompat", "Exception happened while accessing MediaSession.mCallback.", e10);
            }
        }
        mediaSession.setCallback(null);
        mediaSession.release();
    }

    public final void d(boolean z10) {
        this.f1180a.f1197a.setActive(z10);
        ArrayList<f> arrayList = this.f1182c;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            f fVar = arrayList.get(i10);
            i10++;
            fVar.a();
        }
    }

    public final void e(a aVar, Handler handler) {
        c cVar = this.f1180a;
        if (aVar == null) {
            cVar.d(null, null);
            return;
        }
        if (handler == null) {
            handler = new Handler();
        }
        cVar.d(aVar, handler);
    }

    public final void f(MediaMetadataCompat mediaMetadataCompat) {
        MediaMetadata mediaMetadata;
        c cVar = this.f1180a;
        cVar.f1203g = mediaMetadataCompat;
        MediaSession mediaSession = cVar.f1197a;
        if (mediaMetadataCompat == null) {
            mediaMetadata = null;
        } else {
            if (mediaMetadataCompat.f1156b == null) {
                Parcel parcelObtain = Parcel.obtain();
                mediaMetadataCompat.writeToParcel(parcelObtain, 0);
                parcelObtain.setDataPosition(0);
                mediaMetadataCompat.f1156b = (MediaMetadata) MediaMetadata.CREATOR.createFromParcel(parcelObtain);
                parcelObtain.recycle();
            }
            mediaMetadata = mediaMetadataCompat.f1156b;
        }
        mediaSession.setMetadata(mediaMetadata);
    }

    public final void g(PlaybackStateCompat playbackStateCompat) {
        c cVar = this.f1180a;
        cVar.f1202f = playbackStateCompat;
        RemoteCallbackList<android.support.v4.media.session.a> remoteCallbackList = cVar.f1201e;
        for (int iBeginBroadcast = remoteCallbackList.beginBroadcast() - 1; iBeginBroadcast >= 0; iBeginBroadcast--) {
            try {
                ((android.support.v4.media.session.a) remoteCallbackList.getBroadcastItem(iBeginBroadcast)).r1(playbackStateCompat);
            } catch (RemoteException unused) {
            }
        }
        remoteCallbackList.finishBroadcast();
        cVar.f1197a.setPlaybackState(playbackStateCompat.c());
    }

    public final void h(int i10) {
        c cVar = this.f1180a;
        RemoteCallbackList<android.support.v4.media.session.a> remoteCallbackList = cVar.f1201e;
        if (cVar.f1204h != i10) {
            cVar.f1204h = i10;
            for (int iBeginBroadcast = remoteCallbackList.beginBroadcast() - 1; iBeginBroadcast >= 0; iBeginBroadcast--) {
                try {
                    ((android.support.v4.media.session.a) remoteCallbackList.getBroadcastItem(iBeginBroadcast)).t(i10);
                } catch (RemoteException unused) {
                }
            }
            remoteCallbackList.finishBroadcast();
        }
    }

    public final void i(int i10) {
        c cVar = this.f1180a;
        RemoteCallbackList<android.support.v4.media.session.a> remoteCallbackList = cVar.f1201e;
        if (cVar.f1205i != i10) {
            cVar.f1205i = i10;
            for (int iBeginBroadcast = remoteCallbackList.beginBroadcast() - 1; iBeginBroadcast >= 0; iBeginBroadcast--) {
                try {
                    ((android.support.v4.media.session.a) remoteCallbackList.getBroadcastItem(iBeginBroadcast)).Y(i10);
                } catch (RemoteException unused) {
                }
            }
            remoteCallbackList.finishBroadcast();
        }
    }
}
