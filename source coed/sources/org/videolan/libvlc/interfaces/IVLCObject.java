package org.videolan.libvlc.interfaces;

/* JADX INFO: loaded from: classes.dex */
public interface IVLCObject {
    ILibVLC getLibVLC();

    boolean isReleased();

    void release();

    boolean retain();
}
