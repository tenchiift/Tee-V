package android.support.v4.media.session;

import android.annotation.SuppressLint;
import android.content.Context;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Message;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.os.ResultReceiver;
import android.support.v4.media.MediaMetadataCompat;
import android.util.Log;
import androidx.versionedparcelable.ParcelImpl;
import j$.util.concurrent.ConcurrentHashMap;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class MediaControllerCompat {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final MediaControllerImplApi21 f1162a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @SuppressLint({"BanConcurrentHashMap"})
    public final ConcurrentHashMap<a, Boolean> f1163b = new ConcurrentHashMap();

    public static class MediaControllerImplApi21 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaController f1164a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f1165b = new Object();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f1166c = new ArrayList();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final HashMap<a, a> f1167d = new HashMap<>();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final MediaSessionCompat.Token f1168e;

        public static class ExtraBinderRequestResultReceiver extends ResultReceiver {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public WeakReference<MediaControllerImplApi21> f1169a;

            /* JADX WARN: Type inference fix 'apply assigned field type' failed
            java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
            	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
            	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
            	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
            	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
             */
            @Override // android.os.ResultReceiver
            public final void onReceiveResult(int i10, Bundle bundle) {
                android.support.v4.media.session.b bVar;
                MediaControllerImplApi21 mediaControllerImplApi21 = this.f1169a.get();
                if (mediaControllerImplApi21 == null || bundle == null) {
                    return;
                }
                synchronized (mediaControllerImplApi21.f1165b) {
                    MediaSessionCompat.Token token = mediaControllerImplApi21.f1168e;
                    IBinder binder = bundle.getBinder("android.support.v4.media.session.EXTRA_BINDER");
                    int i11 = android.support.v4.media.session.b.a.f1231a;
                    f2.d dVar = null;
                    if (binder == null) {
                        bVar = null;
                    } else {
                        IInterface iInterfaceQueryLocalInterface = binder.queryLocalInterface("android.support.v4.media.session.IMediaSession");
                        if (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof android.support.v4.media.session.b)) {
                            android.support.v4.media.session.b.a.C0010a c0010a = new android.support.v4.media.session.b.a.C0010a();
                            c0010a.f1232a = binder;
                            bVar = c0010a;
                        } else {
                            bVar = (android.support.v4.media.session.b) iInterfaceQueryLocalInterface;
                        }
                    }
                    token.c(bVar);
                    MediaSessionCompat.Token token2 = mediaControllerImplApi21.f1168e;
                    try {
                        Bundle bundle2 = (Bundle) bundle.getParcelable("android.support.v4.media.session.SESSION_TOKEN2");
                        if (bundle2 != null) {
                            bundle2.setClassLoader(f2.a.class.getClassLoader());
                            Parcelable parcelable = bundle2.getParcelable("a");
                            if (!(parcelable instanceof ParcelImpl)) {
                                throw new IllegalArgumentException("Invalid parcel");
                            }
                            dVar = ((ParcelImpl) parcelable).f4196a;
                        }
                    } catch (RuntimeException unused) {
                    }
                    token2.e(dVar);
                    mediaControllerImplApi21.b();
                }
            }
        }

        public static class a extends a.c {
            @Override // android.support.v4.media.session.a
            public final void O() throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.a
            public final void O0(CharSequence charSequence) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.a
            public final void Q(MediaMetadataCompat mediaMetadataCompat) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.a
            public final void m0(ParcelableVolumeInfo parcelableVolumeInfo) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.a
            public final void w0(Bundle bundle) throws RemoteException {
                throw new AssertionError();
            }

            @Override // android.support.v4.media.session.a
            public final void x0(ArrayList arrayList) throws RemoteException {
                throw new AssertionError();
            }
        }

        public MediaControllerImplApi21(Context context, MediaSessionCompat.Token token) {
            this.f1168e = token;
            MediaController mediaController = new MediaController(context, (MediaSession.Token) token.f1187b);
            this.f1164a = mediaController;
            if (token.a() == null) {
                ExtraBinderRequestResultReceiver extraBinderRequestResultReceiver = new ExtraBinderRequestResultReceiver(null);
                extraBinderRequestResultReceiver.f1169a = new WeakReference<>(this);
                mediaController.sendCommand("android.support.v4.media.session.command.GET_EXTRA_BINDER", null, extraBinderRequestResultReceiver);
            }
        }

        public final c a() {
            return new d(this.f1164a.getTransportControls());
        }

        public final void b() {
            MediaSessionCompat.Token token = this.f1168e;
            if (token.a() == null) {
                return;
            }
            ArrayList arrayList = this.f1166c;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                a aVar = (a) obj;
                a aVar2 = new a(aVar);
                this.f1167d.put(aVar, aVar2);
                aVar.f1172c = aVar2;
                try {
                    token.a().o0(aVar2);
                    aVar.d(13, null, null);
                } catch (RemoteException e10) {
                    Log.e("MediaControllerCompat", "Dead object in registerCallback.", e10);
                }
            }
            arrayList.clear();
        }

        public final void c(a aVar) {
            this.f1164a.unregisterCallback(aVar.f1170a);
            synchronized (this.f1165b) {
                if (this.f1168e.a() != null) {
                    try {
                        a aVarRemove = this.f1167d.remove(aVar);
                        if (aVarRemove != null) {
                            aVar.f1172c = null;
                            this.f1168e.a().C0(aVarRemove);
                        }
                    } catch (RemoteException e10) {
                        Log.e("MediaControllerCompat", "Dead object in unregisterCallback.", e10);
                    }
                } else {
                    this.f1166c.remove(aVar);
                }
            }
        }
    }

    public static abstract class a implements IBinder.DeathRecipient {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final C0006a f1170a = new C0006a(this);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public b f1171b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public MediaControllerImplApi21.a f1172c;

        /* JADX INFO: renamed from: android.support.v4.media.session.MediaControllerCompat$a$a, reason: collision with other inner class name */
        public static class C0006a extends MediaController.Callback {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final WeakReference<a> f1173a;

            public C0006a(a aVar) {
                this.f1173a = new WeakReference<>(aVar);
            }

            @Override // android.media.session.MediaController.Callback
            public final void onAudioInfoChanged(MediaController.PlaybackInfo playbackInfo) {
                if (this.f1173a.get() != null) {
                    playbackInfo.getPlaybackType();
                    playbackInfo.getAudioAttributes();
                    if (Build.VERSION.SDK_INT >= 26) {
                    }
                    playbackInfo.getVolumeControl();
                    playbackInfo.getMaxVolume();
                    playbackInfo.getCurrentVolume();
                }
            }

            @Override // android.media.session.MediaController.Callback
            public final void onExtrasChanged(Bundle bundle) {
                MediaSessionCompat.a(bundle);
                this.f1173a.get();
            }

            @Override // android.media.session.MediaController.Callback
            public final void onMetadataChanged(MediaMetadata mediaMetadata) {
                MediaMetadataCompat mediaMetadataCompatCreateFromParcel;
                a aVar = this.f1173a.get();
                if (aVar != null) {
                    v.a<String, Integer> aVar2 = MediaMetadataCompat.f1151d;
                    if (mediaMetadata != null) {
                        Parcel parcelObtain = Parcel.obtain();
                        mediaMetadata.writeToParcel(parcelObtain, 0);
                        parcelObtain.setDataPosition(0);
                        mediaMetadataCompatCreateFromParcel = MediaMetadataCompat.CREATOR.createFromParcel(parcelObtain);
                        parcelObtain.recycle();
                        mediaMetadataCompatCreateFromParcel.f1156b = mediaMetadata;
                    } else {
                        mediaMetadataCompatCreateFromParcel = null;
                    }
                    aVar.a(mediaMetadataCompatCreateFromParcel);
                }
            }

            @Override // android.media.session.MediaController.Callback
            public final void onPlaybackStateChanged(PlaybackState playbackState) {
                a aVar = this.f1173a.get();
                if (aVar == null || aVar.f1172c != null) {
                    return;
                }
                aVar.b(PlaybackStateCompat.a(playbackState));
            }

            @Override // android.media.session.MediaController.Callback
            public final void onQueueChanged(List<MediaSession.QueueItem> list) {
                if (this.f1173a.get() != null) {
                    MediaSessionCompat.QueueItem.a(list);
                }
            }

            @Override // android.media.session.MediaController.Callback
            public final void onQueueTitleChanged(CharSequence charSequence) {
                this.f1173a.get();
            }

            @Override // android.media.session.MediaController.Callback
            public final void onSessionDestroyed() {
                a aVar = this.f1173a.get();
                if (aVar != null) {
                    aVar.c();
                }
            }

            @Override // android.media.session.MediaController.Callback
            public final void onSessionEvent(String str, Bundle bundle) {
                MediaSessionCompat.a(bundle);
                this.f1173a.get();
            }
        }

        public class b extends Handler {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public boolean f1174a;

            public b(Looper looper) {
                super(looper);
                this.f1174a = false;
            }

            @Override // android.os.Handler
            public final void handleMessage(Message message) {
                if (this.f1174a) {
                    int i10 = message.what;
                    a aVar = a.this;
                    switch (i10) {
                        case 1:
                            MediaSessionCompat.a(message.getData());
                            break;
                        case 2:
                            aVar.b((PlaybackStateCompat) message.obj);
                            break;
                        case 3:
                            aVar.a((MediaMetadataCompat) message.obj);
                            break;
                        case 4:
                            break;
                        case 5:
                            break;
                        case 6:
                            break;
                        case 7:
                            MediaSessionCompat.a((Bundle) message.obj);
                            break;
                        case 8:
                            aVar.c();
                            break;
                        case 9:
                            ((Integer) message.obj).getClass();
                            break;
                        case 11:
                            ((Boolean) message.obj).getClass();
                            break;
                        case 12:
                            ((Integer) message.obj).getClass();
                            break;
                    }
                }
            }
        }

        public static class c extends android.support.v4.media.session.a.AbstractBinderC0008a {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final WeakReference<a> f1176b;

            public c(a aVar) {
                attachInterface(this, "android.support.v4.media.session.IMediaControllerCallback");
                this.f1176b = new WeakReference<>(aVar);
            }

            @Override // android.support.v4.media.session.a
            public final void Y(int i10) throws RemoteException {
                a aVar = this.f1176b.get();
                if (aVar != null) {
                    aVar.d(12, Integer.valueOf(i10), null);
                }
            }

            @Override // android.support.v4.media.session.a
            public final void r1(PlaybackStateCompat playbackStateCompat) throws RemoteException {
                a aVar = this.f1176b.get();
                if (aVar != null) {
                    aVar.d(2, playbackStateCompat, null);
                }
            }

            @Override // android.support.v4.media.session.a
            public final void t(int i10) throws RemoteException {
                a aVar = this.f1176b.get();
                if (aVar != null) {
                    aVar.d(9, Integer.valueOf(i10), null);
                }
            }
        }

        public void a(MediaMetadataCompat mediaMetadataCompat) {
        }

        public void b(PlaybackStateCompat playbackStateCompat) {
        }

        @Override // android.os.IBinder.DeathRecipient
        public final void binderDied() {
            d(8, null, null);
        }

        public void c() {
        }

        public final void d(int i10, Object obj, Bundle bundle) {
            b bVar = this.f1171b;
            if (bVar != null) {
                Message messageObtainMessage = bVar.obtainMessage(i10, obj);
                messageObtainMessage.setData(bundle);
                messageObtainMessage.sendToTarget();
            }
        }

        public final void e(Handler handler) {
            if (handler != null) {
                b bVar = new b(handler.getLooper());
                this.f1171b = bVar;
                bVar.f1174a = true;
            } else {
                b bVar2 = this.f1171b;
                if (bVar2 != null) {
                    bVar2.f1174a = false;
                    bVar2.removeCallbacksAndMessages(null);
                    this.f1171b = null;
                }
            }
        }
    }

    public static final class b {
    }

    public static abstract class c {
    }

    public static class d extends c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaController.TransportControls f1177a;

        public d(MediaController.TransportControls transportControls) {
            this.f1177a = transportControls;
        }
    }

    public MediaControllerCompat(Context context, MediaSessionCompat.Token token) {
        if (token == null) {
            throw new IllegalArgumentException("sessionToken must not be null");
        }
        this.f1162a = new MediaControllerImplApi21(context, token);
    }

    public MediaControllerCompat(Context context, MediaSessionCompat mediaSessionCompat) {
        this.f1162a = new MediaControllerImplApi21(context, mediaSessionCompat.f1180a.f1198b);
    }

    public final PlaybackStateCompat a() {
        MediaControllerImplApi21 mediaControllerImplApi21 = this.f1162a;
        MediaSessionCompat.Token token = mediaControllerImplApi21.f1168e;
        if (token.a() != null) {
            try {
                return token.a().k();
            } catch (RemoteException e10) {
                Log.e("MediaControllerCompat", "Dead object in getPlaybackState.", e10);
            }
        }
        PlaybackState playbackState = mediaControllerImplApi21.f1164a.getPlaybackState();
        if (playbackState != null) {
            return PlaybackStateCompat.a(playbackState);
        }
        return null;
    }

    public final void b(a aVar) {
        if (aVar == null) {
            throw new IllegalArgumentException("callback must not be null");
        }
        if (this.f1163b.putIfAbsent(aVar, Boolean.TRUE) != null) {
            Log.w("MediaControllerCompat", "the callback has already been registered");
            return;
        }
        Handler handler = new Handler();
        aVar.e(handler);
        MediaControllerImplApi21 mediaControllerImplApi21 = this.f1162a;
        mediaControllerImplApi21.f1164a.registerCallback(aVar.f1170a, handler);
        synchronized (mediaControllerImplApi21.f1165b) {
            if (mediaControllerImplApi21.f1168e.a() != null) {
                MediaControllerImplApi21.a aVar2 = new MediaControllerImplApi21.a(aVar);
                mediaControllerImplApi21.f1167d.put(aVar, aVar2);
                aVar.f1172c = aVar2;
                try {
                    mediaControllerImplApi21.f1168e.a().o0(aVar2);
                    aVar.d(13, null, null);
                } catch (RemoteException e10) {
                    Log.e("MediaControllerCompat", "Dead object in registerCallback.", e10);
                }
            } else {
                aVar.f1172c = null;
                mediaControllerImplApi21.f1166c.add(aVar);
            }
        }
    }

    public final void c(a aVar) {
        if (aVar == null) {
            throw new IllegalArgumentException("callback must not be null");
        }
        if (this.f1163b.remove(aVar) == null) {
            Log.w("MediaControllerCompat", "the callback has never been registered");
            return;
        }
        try {
            this.f1162a.c(aVar);
        } finally {
            aVar.e(null);
        }
    }
}
