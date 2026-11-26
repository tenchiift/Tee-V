###### Class org.videolan.libvlc.interfaces.ILibVLC (org.videolan.libvlc.interfaces.ILibVLC)
.class public interface abstract Lorg/videolan/libvlc/interfaces/ILibVLC;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IVLCObject;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/videolan/libvlc/interfaces/IVLCObject<",
        "Lorg/videolan/libvlc/interfaces/ILibVLC$Event;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract getAppContext()Landroid/content/Context;
.end method

###### Class org.videolan.libvlc.interfaces.ILibVLC.Event (org.videolan.libvlc.interfaces.ILibVLC$Event)
.class public Lorg/videolan/libvlc/interfaces/ILibVLC$Event;
.super Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Event"
.end annotation


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;-><init>(I)V

    return-void
.end method
