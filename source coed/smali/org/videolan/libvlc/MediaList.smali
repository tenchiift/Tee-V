###### Class org.videolan.libvlc.MediaList (org.videolan.libvlc.MediaList)
.class public Lorg/videolan/libvlc/MediaList;
.super Lorg/videolan/libvlc/VLCObject;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMediaList;


# static fields
.field private static final TAG:Ljava/lang/String; = "LibVLC/MediaList"


# instance fields
.field private mCount:I

.field private mLocked:Z

.field private final mMediaArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/videolan/libvlc/interfaces/IMedia;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/MediaDiscoverer;)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/IVLCObject;)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    iput-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/MediaList;->nativeNewFromMediaDiscoverer(Lorg/videolan/libvlc/MediaDiscoverer;)V

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->init()V

    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    iput-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/MediaList;->nativeNewFromLibVlc(Lorg/videolan/libvlc/interfaces/ILibVLC;)V

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->init()V

    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/IMedia;)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/VLCObject;-><init>(Lorg/videolan/libvlc/interfaces/IVLCObject;)V

    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    iput-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/MediaList;->nativeNewFromMedia(Lorg/videolan/libvlc/interfaces/IMedia;)V

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->init()V

    return-void
.end method

.method private init()V
    .registers 4

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->lock()V

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->nativeGetCount()I

    move-result v0

    iput v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    const/4 v0, 0x0

    :goto_a
    iget v1, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    if-ge v0, v1, :cond_1b

    iget-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    new-instance v2, Lorg/videolan/libvlc/Media;

    invoke-direct {v2, p0, v0}, Lorg/videolan/libvlc/Media;-><init>(Lorg/videolan/libvlc/interfaces/IMediaList;I)V

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_1b
    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->unlock()V

    return-void
.end method

.method private declared-synchronized insertMediaFromEvent(I)Lorg/videolan/libvlc/interfaces/IMedia;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    add-int/lit8 v0, v0, -0x1

    :goto_5
    if-lt v0, p1, :cond_19

    iget-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    :catchall_17
    move-exception p1

    goto :goto_2b

    :cond_19
    iget v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    new-instance v0, Lorg/videolan/libvlc/Media;

    invoke-direct {v0, p0, p1}, Lorg/videolan/libvlc/Media;-><init>(Lorg/videolan/libvlc/interfaces/IMediaList;I)V

    iget-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_17

    monitor-exit p0

    return-object v0

    :goto_2b
    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_17

    throw p1
.end method

.method private declared-synchronized lock()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    if-nez v0, :cond_f

    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->nativeLock()V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    goto :goto_17

    :cond_f
    :try_start_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "already locked"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_d

    throw v0
.end method

.method private native nativeGetCount()I
.end method

.method private native nativeLock()V
.end method

.method private native nativeNewFromLibVlc(Lorg/videolan/libvlc/interfaces/ILibVLC;)V
.end method

.method private native nativeNewFromMedia(Lorg/videolan/libvlc/interfaces/IMedia;)V
.end method

.method private native nativeNewFromMediaDiscoverer(Lorg/videolan/libvlc/MediaDiscoverer;)V
.end method

.method private native nativeRelease()V
.end method

.method private native nativeUnlock()V
.end method

.method private declared-synchronized removeMediaFromEvent(I)Lorg/videolan/libvlc/interfaces/IMedia;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    iget-object v0, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/videolan/libvlc/interfaces/IMedia;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    goto :goto_17

    :catchall_15
    move-exception p1

    goto :goto_2c

    :cond_17
    :goto_17
    iget v1, p0, Lorg/videolan/libvlc/MediaList;->mCount:I

    if-ge p1, v1, :cond_2a

    iget-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-virtual {v1, p1, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_15

    move p1, v2

    goto :goto_17

    :cond_2a
    monitor-exit p0

    return-object v0

    :goto_2c
    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_15

    throw p1
.end method

.method private declared-synchronized unlock()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->nativeUnlock()V
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-void

    :catchall_d
    move-exception v0

    goto :goto_17

    :cond_f
    :try_start_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not locked"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_f .. :try_end_18} :catchall_d

    throw v0
.end method


# virtual methods
.method public declared-synchronized getCount()I
    .registers 2

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lorg/videolan/libvlc/MediaList;->mCount:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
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

.method public declared-synchronized getMediaAt(I)Lorg/videolan/libvlc/interfaces/IMedia;
    .registers 3

    monitor-enter p0

    if-ltz p1, :cond_18

    :try_start_3
    invoke-virtual {p0}, Lorg/videolan/libvlc/MediaList;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_18

    iget-object v0, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->retain()Z
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    monitor-exit p0

    return-object p1

    :catchall_16
    move-exception p1

    goto :goto_1e

    :cond_18
    :try_start_18
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    :goto_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_16

    throw p1
.end method

.method public declared-synchronized isLocked()Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public bridge synthetic isReleased()Z
    .registers 2

    invoke-super {p0}, Lorg/videolan/libvlc/VLCObject;->isReleased()Z

    move-result v0

    return v0
.end method

.method public bridge synthetic onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
    .registers 8

    invoke-virtual/range {p0 .. p7}, Lorg/videolan/libvlc/MediaList;->onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    move-result-object p1

    return-object p1
.end method

.method public declared-synchronized onEventNative(IJJFLjava/lang/String;)Lorg/videolan/libvlc/interfaces/IMediaList$Event;
    .registers 9

    monitor-enter p0

    :try_start_1
    iget-boolean p4, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    if-nez p4, :cond_3e

    const/4 p4, 0x1

    iput-boolean p4, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z

    const/16 p5, 0x200

    const/4 p6, 0x0

    const/4 p7, -0x1

    const/4 v0, 0x0

    if-eq p1, p5, :cond_2e

    const/16 p4, 0x202

    if-eq p1, p4, :cond_21

    const/16 p2, 0x204

    if-eq p1, p2, :cond_18

    goto :goto_3a

    :cond_18
    new-instance p2, Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    invoke-direct {p2, p1, p6, v0, p7}, Lorg/videolan/libvlc/interfaces/IMediaList$Event;-><init>(ILorg/videolan/libvlc/interfaces/IMedia;ZI)V

    move-object p6, p2

    goto :goto_3a

    :catchall_1f
    move-exception p1

    goto :goto_46

    :cond_21
    long-to-int p3, p2

    if-eq p3, p7, :cond_3a

    invoke-direct {p0, p3}, Lorg/videolan/libvlc/MediaList;->removeMediaFromEvent(I)Lorg/videolan/libvlc/interfaces/IMedia;

    move-result-object p2

    new-instance p6, Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    invoke-direct {p6, p1, p2, v0, p3}, Lorg/videolan/libvlc/interfaces/IMediaList$Event;-><init>(ILorg/videolan/libvlc/interfaces/IMedia;ZI)V

    goto :goto_3a

    :cond_2e
    long-to-int p3, p2

    if-eq p3, p7, :cond_3a

    invoke-direct {p0, p3}, Lorg/videolan/libvlc/MediaList;->insertMediaFromEvent(I)Lorg/videolan/libvlc/interfaces/IMedia;

    move-result-object p2

    new-instance p6, Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    invoke-direct {p6, p1, p2, p4, p3}, Lorg/videolan/libvlc/interfaces/IMediaList$Event;-><init>(ILorg/videolan/libvlc/interfaces/IMedia;ZI)V

    :cond_3a
    :goto_3a
    iput-boolean v0, p0, Lorg/videolan/libvlc/MediaList;->mLocked:Z
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_1f

    monitor-exit p0

    return-object p6

    :cond_3e
    :try_start_3e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "already locked from event callback"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_3e .. :try_end_47} :catchall_1f

    throw p1
.end method

.method public onReleaseNative()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_19

    iget-object v1, p0, Lorg/videolan/libvlc/MediaList;->mMediaArray:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/videolan/libvlc/interfaces/IMedia;

    if-eqz v1, :cond_16

    invoke-interface {v1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_19
    invoke-direct {p0}, Lorg/videolan/libvlc/MediaList;->nativeRelease()V

    return-void
.end method

.method public setEventListener(Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;Landroid/os/Handler;)V
    .registers 3

    invoke-super {p0, p1, p2}, Lorg/videolan/libvlc/VLCObject;->setEventListener(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;Landroid/os/Handler;)V

    return-void
.end method
