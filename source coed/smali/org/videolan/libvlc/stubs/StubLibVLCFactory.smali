###### Class org.videolan.libvlc.stubs.StubLibVLCFactory (org.videolan.libvlc.stubs.StubLibVLCFactory)
.class public Lorg/videolan/libvlc/stubs/StubLibVLCFactory;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/ILibVLCFactory;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFromContext(Landroid/content/Context;)Lorg/videolan/libvlc/interfaces/ILibVLC;
    .registers 3

    new-instance v0, Lorg/videolan/libvlc/stubs/StubLibVLC;

    invoke-direct {v0, p1}, Lorg/videolan/libvlc/stubs/StubLibVLC;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public getFromOptions(Landroid/content/Context;Ljava/util/List;)Lorg/videolan/libvlc/interfaces/ILibVLC;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/videolan/libvlc/interfaces/ILibVLC;"
        }
    .end annotation

    new-instance v0, Lorg/videolan/libvlc/stubs/StubLibVLC;

    invoke-direct {v0, p1, p2}, Lorg/videolan/libvlc/stubs/StubLibVLC;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-object v0
.end method
