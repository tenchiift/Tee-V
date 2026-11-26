package org.videolan.libvlc;

import android.os.Handler;
import android.util.SparseArray;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.ILibVLC;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IMediaList;

/* JADX INFO: loaded from: classes.dex */
public class MediaList extends VLCObject implements IMediaList {
    private static final String TAG = "LibVLC/MediaList";
    private int mCount;
    private boolean mLocked;
    private final SparseArray<IMedia> mMediaArray;

    public MediaList(MediaDiscoverer mediaDiscoverer) {
        super(mediaDiscoverer);
        this.mCount = 0;
        this.mMediaArray = new SparseArray<>();
        this.mLocked = false;
        nativeNewFromMediaDiscoverer(mediaDiscoverer);
        init();
    }

    public MediaList(ILibVLC iLibVLC) {
        super(iLibVLC);
        this.mCount = 0;
        this.mMediaArray = new SparseArray<>();
        this.mLocked = false;
        nativeNewFromLibVlc(iLibVLC);
        init();
    }

    public MediaList(IMedia iMedia) {
        super(iMedia);
        this.mCount = 0;
        this.mMediaArray = new SparseArray<>();
        this.mLocked = false;
        nativeNewFromMedia(iMedia);
        init();
    }

    private void init() {
        lock();
        this.mCount = nativeGetCount();
        for (int i10 = 0; i10 < this.mCount; i10++) {
            this.mMediaArray.put(i10, new Media(this, i10));
        }
        unlock();
    }

    private synchronized IMedia insertMediaFromEvent(int i10) {
        Media media;
        try {
            for (int i11 = this.mCount - 1; i11 >= i10; i11--) {
                SparseArray<IMedia> sparseArray = this.mMediaArray;
                sparseArray.put(i11 + 1, sparseArray.valueAt(i11));
            }
            this.mCount++;
            media = new Media(this, i10);
            this.mMediaArray.put(i10, media);
        } catch (Throwable th2) {
            throw th2;
        }
        return media;
    }

    private synchronized void lock() {
        if (this.mLocked) {
            throw new IllegalStateException("already locked");
        }
        this.mLocked = true;
        nativeLock();
    }

    private native int nativeGetCount();

    private native void nativeLock();

    private native void nativeNewFromLibVlc(ILibVLC iLibVLC);

    private native void nativeNewFromMedia(IMedia iMedia);

    private native void nativeNewFromMediaDiscoverer(MediaDiscoverer mediaDiscoverer);

    private native void nativeRelease();

    private native void nativeUnlock();

    private synchronized IMedia removeMediaFromEvent(int i10) {
        IMedia iMedia;
        try {
            this.mCount--;
            iMedia = this.mMediaArray.get(i10);
            if (iMedia != null) {
                iMedia.release();
            }
            while (i10 < this.mCount) {
                SparseArray<IMedia> sparseArray = this.mMediaArray;
                int i11 = i10 + 1;
                sparseArray.put(i10, sparseArray.valueAt(i11));
                i10 = i11;
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return iMedia;
    }

    private synchronized void unlock() {
        if (!this.mLocked) {
            throw new IllegalStateException("not locked");
        }
        this.mLocked = false;
        nativeUnlock();
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public synchronized int getCount() {
        return this.mCount;
    }

    @Override // org.videolan.libvlc.VLCObject
    public /* bridge */ /* synthetic */ long getInstance() {
        return super.getInstance();
    }

    @Override // org.videolan.libvlc.VLCObject, org.videolan.libvlc.interfaces.IVLCObject
    public /* bridge */ /* synthetic */ ILibVLC getLibVLC() {
        return super.getLibVLC();
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public synchronized IMedia getMediaAt(int i10) {
        IMedia iMedia;
        if (i10 >= 0) {
            if (i10 < getCount()) {
                iMedia = this.mMediaArray.get(i10);
                iMedia.retain();
            }
        }
        throw new IndexOutOfBoundsException();
        return iMedia;
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public synchronized boolean isLocked() {
        return this.mLocked;
    }

    @Override // org.videolan.libvlc.VLCObject, org.videolan.libvlc.interfaces.IVLCObject
    public /* bridge */ /* synthetic */ boolean isReleased() {
        return super.isReleased();
    }

    @Override // org.videolan.libvlc.VLCObject
    public synchronized IMediaList.Event onEventNative(int i10, long j, long j10, float f10, String str) {
        IMediaList.Event event;
        try {
            if (this.mLocked) {
                throw new IllegalStateException("already locked from event callback");
            }
            this.mLocked = true;
            event = null;
            if (i10 == 512) {
                int i11 = (int) j;
                if (i11 != -1) {
                    event = new IMediaList.Event(i10, insertMediaFromEvent(i11), true, i11);
                }
            } else if (i10 == 514) {
                int i12 = (int) j;
                if (i12 != -1) {
                    event = new IMediaList.Event(i10, removeMediaFromEvent(i12), false, i12);
                }
            } else if (i10 == 516) {
                event = new IMediaList.Event(i10, null, false, -1);
            }
            this.mLocked = false;
        } catch (Throwable th2) {
            throw th2;
        }
        return event;
    }

    @Override // org.videolan.libvlc.VLCObject
    public void onReleaseNative() {
        for (int i10 = 0; i10 < this.mMediaArray.size(); i10++) {
            IMedia iMedia = this.mMediaArray.get(i10);
            if (iMedia != null) {
                iMedia.release();
            }
        }
        nativeRelease();
    }

    @Override // org.videolan.libvlc.interfaces.IMediaList
    public void setEventListener(IMediaList.EventListener eventListener, Handler handler) {
        super.setEventListener((AbstractVLCEvent.Listener) eventListener, handler);
    }
}
