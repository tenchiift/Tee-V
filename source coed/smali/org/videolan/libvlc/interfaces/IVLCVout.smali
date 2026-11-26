###### Class org.videolan.libvlc.interfaces.IVLCVout (org.videolan.libvlc.interfaces.IVLCVout)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IVLCVout;
.super Ljava/lang/Object;


# virtual methods
.method public abstract addCallback(Lorg/videolan/libvlc/interfaces/IVLCVout$Callback;)V
.end method

.method public abstract areViewsAttached()Z
.end method

.method public abstract attachViews()V
.end method

.method public abstract attachViews(Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;)V
.end method

.method public abstract detachViews()V
.end method

.method public abstract removeCallback(Lorg/videolan/libvlc/interfaces/IVLCVout$Callback;)V
.end method

.method public abstract sendMouseEvent(IIII)V
.end method

.method public abstract setSubtitlesSurface(Landroid/graphics/SurfaceTexture;)V
.end method

.method public abstract setSubtitlesSurface(Landroid/view/Surface;Landroid/view/SurfaceHolder;)V
.end method

.method public abstract setSubtitlesView(Landroid/view/SurfaceView;)V
.end method

.method public abstract setSubtitlesView(Landroid/view/TextureView;)V
.end method

.method public abstract setVideoSurface(Landroid/graphics/SurfaceTexture;)V
.end method

.method public abstract setVideoSurface(Landroid/view/Surface;Landroid/view/SurfaceHolder;)V
.end method

.method public abstract setVideoView(Landroid/view/SurfaceView;)V
.end method

.method public abstract setVideoView(Landroid/view/TextureView;)V
.end method

.method public abstract setWindowSize(II)V
.end method

###### Class org.videolan.libvlc.interfaces.IVLCVout.Callback (org.videolan.libvlc.interfaces.IVLCVout$Callback)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IVLCVout$Callback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onSurfacesCreated(Lorg/videolan/libvlc/interfaces/IVLCVout;)V
.end method

.method public abstract onSurfacesDestroyed(Lorg/videolan/libvlc/interfaces/IVLCVout;)V
.end method

###### Class org.videolan.libvlc.interfaces.IVLCVout.OnNewVideoLayoutListener (org.videolan.libvlc.interfaces.IVLCVout$OnNewVideoLayoutListener)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnNewVideoLayoutListener"
.end annotation


# virtual methods
.method public abstract onNewVideoLayout(Lorg/videolan/libvlc/interfaces/IVLCVout;IIIIII)V
.end method
