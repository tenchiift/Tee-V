###### Class org.videolan.libvlc.stubs.StubLibVLC (org.videolan.libvlc.stubs.StubLibVLC)
.class public Lorg/videolan/libvlc/stubs/StubLibVLC;
.super Lorg/videolan/libvlc/stubs/StubVLCObject;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/ILibVLC;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/videolan/libvlc/stubs/StubLibVLC;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubLibVLC;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getAppContext()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubLibVLC;->mContext:Landroid/content/Context;

    return-object v0
.end method
