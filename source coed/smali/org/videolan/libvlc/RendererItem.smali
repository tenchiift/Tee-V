###### Class org.videolan.libvlc.RendererItem (org.videolan.libvlc.RendererItem)
.class public Lorg/videolan/libvlc/RendererItem;
.super Lorg/videolan/libvlc/VLCObject;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/videolan/libvlc/VLCObject<",
        "Lorg/videolan/libvlc/RendererItem$Event;",
        ">;"
    }
.end annotation


# static fields
.field public static final LIBVLC_RENDERER_CAN_AUDIO:I = 0x1

.field public static final LIBVLC_RENDERER_CAN_VIDEO:I = 0x2


# instance fields
.field public final displayName:Ljava/lang/String;

.field final flags:I

.field final iconUrl:Ljava/lang/String;

.field public final name:Ljava/lang/String;

.field private final ref:J

.field public final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)V
    .registers 10

    invoke-direct {p0}, Lorg/videolan/libvlc/VLCObject;-><init>()V

    const/16 v0, 0x2d

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    iput-object p1, p0, Lorg/videolan/libvlc/RendererItem;->name:Ljava/lang/String;

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    goto :goto_15

    :cond_f
    const/16 v1, 0x20

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    :goto_15
    iput-object p1, p0, Lorg/videolan/libvlc/RendererItem;->displayName:Ljava/lang/String;

    iput-object p2, p0, Lorg/videolan/libvlc/RendererItem;->type:Ljava/lang/String;

    iput-object p3, p0, Lorg/videolan/libvlc/RendererItem;->iconUrl:Ljava/lang/String;

    iput p4, p0, Lorg/videolan/libvlc/RendererItem;->flags:I

    iput-wide p5, p0, Lorg/videolan/libvlc/RendererItem;->ref:J

    return-void
.end method

.method private native nativeReleaseItem()V
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lorg/videolan/libvlc/RendererItem;

    if-eqz v0, :cond_10

    iget-wide v0, p0, Lorg/videolan/libvlc/RendererItem;->ref:J

    check-cast p1, Lorg/videolan/libvlc/RendererItem;

    iget-wide v2, p1, Lorg/videolan/libvlc/RendererItem;->ref:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic getInstance()J
    .registers 3

    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->getInstance()J

    move-result-wide v0

    return-wide v0
.end method

.method public bridge synthetic getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .registers 2

    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic isReleased()Z
    .registers 2

    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->isReleased()Z

    move-result v0

    return v0
.end method

.method public onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/RendererItem$Event;
    .registers 8

    new-instance p2, Lorg/videolan/libvlc/RendererItem$Event;

    invoke-direct {p2, p1}, Lorg/videolan/libvlc/RendererItem$Event;-><init>(I)V

    return-object p2
.end method

.method public bridge synthetic onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
    .registers 8

    invoke-virtual/range {p0 .. p7}, Lorg/videolan/libvlc/RendererItem;->onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/RendererItem$Event;

    move-result-object p1

    return-object p1
.end method

.method public onReleaseNative()V
    .registers 1

    invoke-direct {p0}, Lorg/videolan/libvlc/RendererItem;->nativeReleaseItem()V

    return-void
.end method

###### Class org.videolan.libvlc.RendererItem.Event (org.videolan.libvlc.RendererItem$Event)
.class public Lorg/videolan/libvlc/RendererItem$Event;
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
