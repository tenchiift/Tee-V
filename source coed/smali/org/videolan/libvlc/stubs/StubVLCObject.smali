###### Class org.videolan.libvlc.stubs.StubVLCObject (org.videolan.libvlc.stubs.StubVLCObject)
.class public Lorg/videolan/libvlc/stubs/StubVLCObject;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IVLCObject;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public isReleased()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public release()V
    .registers 1

    return-void
.end method

.method public retain()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
