package org.videolan.libvlc;

import android.os.Handler;
import android.os.Looper;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IVLCObject;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: loaded from: classes.dex */
public abstract class VLCObject implements IVLCObject {
    private AbstractVLCEvent.Listener<T> mEventListener;
    private Handler mHandler;
    final ILibVLC mILibVLC;
    private long mInstance;
    private int mNativeRefCount;

    /* JADX INFO: renamed from: org.videolan.libvlc.VLCObject$1EventRunnable, reason: invalid class name */
    public class C1EventRunnable implements Runnable {

        /* JADX INFO: Incorrect field signature: TT; */
        private final AbstractVLCEvent event;
        private final AbstractVLCEvent.Listener<T> listener;

        /* JADX WARN: Multi-variable type inference failed */
        private C1EventRunnable(AbstractVLCEvent.Listener<T> listener, T t10) {
            this.listener = listener;
            this.event = t10;
        }

        public /* synthetic */ C1EventRunnable(VLCObject vLCObject, AbstractVLCEvent.Listener listener, AbstractVLCEvent abstractVLCEvent, int i10) {
            this(listener, abstractVLCEvent);
        }

        @Override // java.lang.Runnable
        public void run() {
            this.listener.onEvent(this.event);
            this.event.release();
        }
    }

    public VLCObject() {
        this.mEventListener = null;
        this.mHandler = null;
        this.mNativeRefCount = 1;
        this.mInstance = 0L;
        this.mILibVLC = null;
    }

    public VLCObject(ILibVLC iLibVLC) {
        this.mEventListener = null;
        this.mHandler = null;
        this.mNativeRefCount = 1;
        this.mInstance = 0L;
        this.mILibVLC = iLibVLC;
    }

    public VLCObject(IVLCObject iVLCObject) {
        this.mEventListener = null;
        this.mHandler = null;
        this.mNativeRefCount = 1;
        this.mInstance = 0L;
        this.mILibVLC = iVLCObject.getLibVLC();
    }

    private synchronized void dispatchEventFromNative(int i10, long j, long j10, float f10, String str) throws Throwable {
        AbstractVLCEvent.Listener<T> listener;
        Handler handler;
        try {
            try {
                if (isReleased()) {
                    return;
                }
                AbstractVLCEvent abstractVLCEventOnEventNative = onEventNative(i10, j, j10, f10, str);
                if (abstractVLCEventOnEventNative != null && (listener = this.mEventListener) != 0 && (handler = this.mHandler) != null) {
                    handler.post(new C1EventRunnable(this, listener, abstractVLCEventOnEventNative, 0));
                }
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            throw th;
        }
    }

    private native void nativeDetachEvents();

    public synchronized void finalize() {
    }

    public native long getInstance();

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public ILibVLC getLibVLC() {
        return this.mILibVLC;
    }

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public synchronized boolean isReleased() {
        return this.mNativeRefCount == 0;
    }

    /* JADX WARN: Incorrect return type in method signature: (IJJFLjava/lang/String;)TT; */
    public abstract AbstractVLCEvent onEventNative(int i10, long j, long j10, float f10, String str);

    public abstract void onReleaseNative();

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public void release() {
        int i10;
        synchronized (this) {
            try {
                int i11 = this.mNativeRefCount;
                if (i11 == 0) {
                    return;
                }
                if (i11 > 0) {
                    i10 = i11 - 1;
                    this.mNativeRefCount = i10;
                } else {
                    i10 = -1;
                }
                if (i10 == 0) {
                    setEventListener(null);
                }
                if (i10 == 0) {
                    nativeDetachEvents();
                    synchronized (this) {
                        onReleaseNative();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCObject
    public final synchronized boolean retain() {
        int i10 = this.mNativeRefCount;
        if (i10 <= 0) {
            return false;
        }
        this.mNativeRefCount = i10 + 1;
        return true;
    }

    public synchronized void setEventListener(AbstractVLCEvent.Listener<T> listener) {
        setEventListener(listener, null);
    }

    public synchronized void setEventListener(AbstractVLCEvent.Listener<T> listener, Handler handler) {
        try {
            Handler handler2 = this.mHandler;
            if (handler2 != null) {
                handler2.removeCallbacksAndMessages(null);
            }
            this.mEventListener = listener;
            if (listener == 0) {
                this.mHandler = null;
            } else if (this.mHandler == null) {
                if (handler == null) {
                    handler = new Handler(Looper.getMainLooper());
                }
                this.mHandler = handler;
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
