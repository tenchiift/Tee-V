###### Class org.videolan.libvlc.stubs.StubMediaList (org.videolan.libvlc.stubs.StubMediaList)
.class public Lorg/videolan/libvlc/stubs/StubMediaList;
.super Lorg/videolan/libvlc/stubs/StubVLCObject;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMediaList;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getMediaAt(I)Lorg/videolan/libvlc/interfaces/IMedia;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public isLocked()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public setEventListener(Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;Landroid/os/Handler;)V
    .registers 3

    return-void
.end method
