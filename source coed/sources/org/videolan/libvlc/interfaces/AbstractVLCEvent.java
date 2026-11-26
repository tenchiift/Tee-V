package org.videolan.libvlc.interfaces;

/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractVLCEvent {
    protected final long arg1;
    protected final long arg2;
    protected final float argf1;
    protected final String args1;
    public final int type;

    public interface Listener<T extends AbstractVLCEvent> {
        void onEvent(T t10);
    }

    public AbstractVLCEvent(int i10) {
        this.type = i10;
        this.arg2 = 0L;
        this.arg1 = 0L;
        this.argf1 = 0.0f;
        this.args1 = null;
    }

    public AbstractVLCEvent(int i10, float f10) {
        this.type = i10;
        this.arg2 = 0L;
        this.arg1 = 0L;
        this.argf1 = f10;
        this.args1 = null;
    }

    public AbstractVLCEvent(int i10, long j) {
        this.type = i10;
        this.arg1 = j;
        this.arg2 = 0L;
        this.argf1 = 0.0f;
        this.args1 = null;
    }

    public AbstractVLCEvent(int i10, long j, long j10) {
        this.type = i10;
        this.arg1 = j;
        this.arg2 = j10;
        this.argf1 = 0.0f;
        this.args1 = null;
    }

    public AbstractVLCEvent(int i10, long j, String str) {
        this.type = i10;
        this.arg1 = j;
        this.arg2 = 0L;
        this.argf1 = 0.0f;
        this.args1 = str;
    }

    public void release() {
    }
}
