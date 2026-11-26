package org.videolan.libvlc;

import android.content.Context;
import android.util.Log;
import java.util.ArrayList;
import java.util.List;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.util.HWDecoderUtil;

/* JADX INFO: loaded from: classes.dex */
public class LibVLC extends VLCObject<ILibVLC.Event> implements ILibVLC {
    private static final String TAG = "VLC/LibVLC";
    private static boolean sLoaded;
    public boolean loaded;
    final Context mAppContext;

    public static class Event extends AbstractVLCEvent {
        public Event(int i10) {
            super(i10);
        }
    }

    public LibVLC(Context context) {
        this(context, null);
    }

    public LibVLC(Context context, List<String> list) {
        this.loaded = false;
        this.mAppContext = context.getApplicationContext();
        if (loadLibraries()) {
            boolean z10 = true;
            this.loaded = true;
            list = list == null ? new ArrayList<>() : list;
            boolean z11 = true;
            for (String str : list) {
                z10 = str.startsWith("--aout=") ? false : z10;
                z11 = str.startsWith("--android-display-chroma") ? false : z11;
                if (!z10 && !z11) {
                    break;
                }
            }
            if (z10 || z11) {
                if (z10) {
                    if (HWDecoderUtil.getAudioOutputFromDevice() == HWDecoderUtil.AudioOutput.OPENSLES) {
                        list.add("--aout=opensles");
                    } else {
                        list.add("--aout=android_audiotrack");
                    }
                }
                if (z11) {
                    list.add("--android-display-chroma");
                    list.add("RV16");
                }
            }
            nativeNew((String[]) list.toArray(new String[list.size()]), context.getDir("vlc", 0).getAbsolutePath());
        }
    }

    public static native String changeset();

    public static native String compiler();

    public static synchronized boolean loadLibraries() {
        if (sLoaded) {
            return true;
        }
        sLoaded = true;
        try {
            System.loadLibrary("c++_shared");
            System.loadLibrary("vlc");
            System.loadLibrary("vlcjni");
            return true;
        } catch (Throwable th2) {
            Log.e(TAG, "Can't load vlcjni library: " + th2);
            sLoaded = false;
            return false;
        }
    }

    public static native int majorVersion();

    private native void nativeNew(String[] strArr, String str);

    private native void nativeRelease();

    private native void nativeSetUserAgent(String str, String str2);

    public static native String version();

    @Override // org.videolan.libvlc.interfaces.ILibVLC
    public Context getAppContext() {
        return this.mAppContext;
    }

    @Override // org.videolan.libvlc.VLCObject
    public /* bridge */ /* synthetic */ long getInstance() {
        return super.getInstance();
    }

    @Override // org.videolan.libvlc.VLCObject, org.videolan.libvlc.interfaces.IVLCObject
    public /* bridge */ /* synthetic */ ILibVLC getLibVLC() {
        return super.getLibVLC();
    }

    @Override // org.videolan.libvlc.VLCObject, org.videolan.libvlc.interfaces.IVLCObject
    public /* bridge */ /* synthetic */ boolean isReleased() {
        return super.isReleased();
    }

    @Override // org.videolan.libvlc.VLCObject
    public ILibVLC.Event onEventNative(int i10, long j, long j10, float f10, String str) {
        return null;
    }

    @Override // org.videolan.libvlc.VLCObject
    public void onReleaseNative() {
        nativeRelease();
    }

    public void setUserAgent(String str, String str2) {
        nativeSetUserAgent(str, str2);
    }
}
