###### Class org.videolan.libvlc.interfaces.IMediaList (org.videolan.libvlc.interfaces.IMediaList)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IMediaList;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IVLCObject;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/videolan/libvlc/interfaces/IVLCObject<",
        "Lorg/videolan/libvlc/interfaces/IMediaList$Event;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract getCount()I
.end method

.method public abstract getMediaAt(I)Lorg/videolan/libvlc/interfaces/IMedia;
.end method

.method public abstract isLocked()Z
.end method

.method public abstract setEventListener(Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;Landroid/os/Handler;)V
.end method

###### Class org.videolan.libvlc.interfaces.IMediaList.Event (org.videolan.libvlc.interfaces.IMediaList$Event)
.class public Lorg/videolan/libvlc/interfaces/IMediaList$Event;
.super Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Event"
.end annotation


# static fields
.field public static final EndReached:I = 0x204

.field public static final ItemAdded:I = 0x200

.field public static final ItemDeleted:I = 0x202


# instance fields
.field public final index:I

.field public final media:Lorg/videolan/libvlc/interfaces/IMedia;

.field private final retain:Z


# direct methods
.method public constructor <init>(ILorg/videolan/libvlc/interfaces/IMedia;ZI)V
    .registers 5

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;-><init>(I)V

    if-eqz p3, :cond_16

    if-eqz p2, :cond_e

    invoke-interface {p2}, Lorg/videolan/libvlc/interfaces/IVLCObject;->retain()Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_16

    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "invalid media reference"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_16
    :goto_16
    iput-object p2, p0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    iput-boolean p3, p0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->retain:Z

    iput p4, p0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->index:I

    return-void
.end method


# virtual methods
.method public release()V
    .registers 2

    iget-boolean v0, p0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->retain:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    :cond_9
    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMediaList.EventListener (org.videolan.libvlc.interfaces.IMediaList$EventListener)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EventListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
        "Lorg/videolan/libvlc/interfaces/IMediaList$Event;",
        ">;"
    }
.end annotation
