###### Class org.videolan.libvlc.util.MediaBrowser (org.videolan.libvlc.util.MediaBrowser)
.class public Lorg/videolan/libvlc/util/MediaBrowser;
.super Ljava/lang/Object;


# static fields
.field private static final IGNORE_LIST_OPTION:Ljava/lang/String; = ":ignore-filetypes="

.field private static final TAG:Ljava/lang/String; = "MediaBrowser"


# instance fields
.field private mAlive:Z

.field private mBrowserMediaList:Lorg/videolan/libvlc/interfaces/IMediaList;

.field private final mBrowserMediaListEventListener:Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;

.field private final mDiscovererMediaArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/videolan/libvlc/interfaces/IMedia;",
            ">;"
        }
    .end annotation
.end field

.field private final mDiscovererMediaListEventListener:Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;

.field private mEventListener:Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

.field private mFactory:Lorg/videolan/libvlc/interfaces/IMediaFactory;

.field private mHandler:Landroid/os/Handler;

.field private final mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

.field private mIgnoreList:Ljava/lang/String;

.field private mMedia:Lorg/videolan/libvlc/interfaces/IMedia;

.field private final mMediaDiscoverers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/videolan/libvlc/MediaDiscoverer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Lorg/videolan/libvlc/util/MediaBrowser$EventListener;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMediaDiscoverers:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaArray:Ljava/util/ArrayList;

    const-string v0, "db,nfo,ini,jpg,jpeg,ljpg,gif,png,pgm,pgmyuv,pbm,pam,tga,bmp,pnm,xpm,xcf,pcx,tif,tiff,lbm,sfv,txt,sub,idx,srt,ssa,ass,smi,utf,utf-8,rt,aqt,txt,usf,jss,cdg,psb,mpsub,mpl2,pjs,dks,stl,vtt,ttml"

    iput-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mIgnoreList:Ljava/lang/String;

    new-instance v0, Lorg/videolan/libvlc/util/MediaBrowser$1;

    invoke-direct {v0, p0}, Lorg/videolan/libvlc/util/MediaBrowser$1;-><init>(Lorg/videolan/libvlc/util/MediaBrowser;)V

    iput-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaListEventListener:Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;

    new-instance v0, Lorg/videolan/libvlc/util/MediaBrowser$2;

    invoke-direct {v0, p0}, Lorg/videolan/libvlc/util/MediaBrowser$2;-><init>(Lorg/videolan/libvlc/util/MediaBrowser;)V

    iput-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaListEventListener:Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;

    sget-object v0, Lorg/videolan/libvlc/interfaces/IMediaFactory;->factoryId:Ljava/lang/String;

    invoke-static {v0}, Lorg/videolan/libvlc/FactoryManager;->getFactory(Ljava/lang/String;)Lorg/videolan/libvlc/interfaces/IComponentFactory;

    move-result-object v0

    check-cast v0, Lorg/videolan/libvlc/interfaces/IMediaFactory;

    iput-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mFactory:Lorg/videolan/libvlc/interfaces/IMediaFactory;

    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->retain()Z

    iput-object p2, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mEventListener:Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mAlive:Z

    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Lorg/videolan/libvlc/util/MediaBrowser$EventListener;Landroid/os/Handler;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lorg/videolan/libvlc/util/MediaBrowser;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Lorg/videolan/libvlc/util/MediaBrowser$EventListener;)V

    iput-object p3, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public static bridge synthetic a(Lorg/videolan/libvlc/util/MediaBrowser;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaArray:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static bridge synthetic b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;
    .registers 1

    iget-object p0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mEventListener:Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    return-object p0
.end method

.method private reset()V
    .registers 5

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMediaDiscoverers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_15

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lorg/videolan/libvlc/MediaDiscoverer;

    invoke-virtual {v3}, Lorg/videolan/libvlc/MediaDiscoverer;->release()V

    goto :goto_7

    :cond_15
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMediaDiscoverers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMedia:Lorg/videolan/libvlc/interfaces/IMedia;

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    iput-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMedia:Lorg/videolan/libvlc/interfaces/IMedia;

    :cond_29
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaList:Lorg/videolan/libvlc/interfaces/IMediaList;

    if-eqz v0, :cond_32

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    iput-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaList:Lorg/videolan/libvlc/interfaces/IMediaList;

    :cond_32
    return-void
.end method

.method private startMediaDiscoverer(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Lorg/videolan/libvlc/MediaDiscoverer;

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

    invoke-direct {v0, v1, p1}, Lorg/videolan/libvlc/MediaDiscoverer;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V

    iget-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMediaDiscoverers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaDiscoverer;->getMediaList()Lorg/videolan/libvlc/MediaList;

    move-result-object p1

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaListEventListener:Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;

    iget-object v2, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1, v2}, Lorg/videolan/libvlc/MediaList;->setEventListener(Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;Landroid/os/Handler;)V

    invoke-virtual {p1}, Lorg/videolan/libvlc/MediaList;->release()V

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaDiscoverer;->isReleased()Z

    move-result p1

    if-nez p1, :cond_23

    invoke-virtual {v0}, Lorg/videolan/libvlc/MediaDiscoverer;->start()Z

    :cond_23
    return-void
.end method


# virtual methods
.method public browse(Landroid/net/Uri;I)V
    .registers 5

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mFactory:Lorg/videolan/libvlc/interfaces/IMediaFactory;

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

    invoke-interface {v0, v1, p1}, Lorg/videolan/libvlc/interfaces/IMediaFactory;->getFromUri(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)Lorg/videolan/libvlc/interfaces/IMedia;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/videolan/libvlc/util/MediaBrowser;->browse(Lorg/videolan/libvlc/interfaces/IMedia;I)V

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    return-void
.end method

.method public browse(Ljava/lang/String;I)V
    .registers 5

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mFactory:Lorg/videolan/libvlc/interfaces/IMediaFactory;

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

    invoke-interface {v0, v1, p1}, Lorg/videolan/libvlc/interfaces/IMediaFactory;->getFromLocalPath(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)Lorg/videolan/libvlc/interfaces/IMedia;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lorg/videolan/libvlc/util/MediaBrowser;->browse(Lorg/videolan/libvlc/interfaces/IMedia;I)V

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    return-void
.end method

.method public browse(Lorg/videolan/libvlc/interfaces/IMedia;I)V
    .registers 6

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->retain()Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ":ignore-filetypes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mIgnoreList:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lorg/videolan/libvlc/interfaces/IMedia;->addOption(Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_1f

    const-string v0, ":no-sub-autodetect-file"

    invoke-interface {p1, v0}, Lorg/videolan/libvlc/interfaces/IMedia;->addOption(Ljava/lang/String;)V

    :cond_1f
    and-int/lit8 v0, p2, 0x4

    if-eqz v0, :cond_28

    const-string v0, ":show-hiddenfiles"

    invoke-interface {p1, v0}, Lorg/videolan/libvlc/interfaces/IMedia;->addOption(Ljava/lang/String;)V

    :cond_28
    const/4 v0, 0x1

    and-int/2addr p2, v0

    if-eqz p2, :cond_2e

    const/16 v0, 0x9

    :cond_2e
    invoke-direct {p0}, Lorg/videolan/libvlc/util/MediaBrowser;->reset()V

    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IMedia;->subItems()Lorg/videolan/libvlc/interfaces/IMediaList;

    move-result-object p2

    iput-object p2, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaList:Lorg/videolan/libvlc/interfaces/IMediaList;

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaListEventListener:Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;

    iget-object v2, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mHandler:Landroid/os/Handler;

    invoke-interface {p2, v1, v2}, Lorg/videolan/libvlc/interfaces/IMediaList;->setEventListener(Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;Landroid/os/Handler;)V

    const/4 p2, 0x0

    invoke-interface {p1, v0, p2}, Lorg/videolan/libvlc/interfaces/IMedia;->parseAsync(II)Z

    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mMedia:Lorg/videolan/libvlc/interfaces/IMedia;

    return-void
.end method

.method public changeEventListener(Lorg/videolan/libvlc/util/MediaBrowser$EventListener;)V
    .registers 2

    invoke-direct {p0}, Lorg/videolan/libvlc/util/MediaBrowser;->reset()V

    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mEventListener:Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    return-void
.end method

.method public discoverNetworkShares()V
    .registers 7

    invoke-direct {p0}, Lorg/videolan/libvlc/util/MediaBrowser;->reset()V

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/videolan/libvlc/MediaDiscoverer;->list(Lorg/videolan/libvlc/interfaces/ILibVLC;I)[Lorg/videolan/libvlc/MediaDiscoverer$Description;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_3f

    :cond_d
    array-length v1, v0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_3f

    aget-object v3, v0, v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "starting "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v3, Lorg/videolan/libvlc/MediaDiscoverer$Description;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " discover ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lorg/videolan/libvlc/MediaDiscoverer$Description;->longName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MediaBrowser"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v3, Lorg/videolan/libvlc/MediaDiscoverer$Description;->name:Ljava/lang/String;

    invoke-direct {p0, v3}, Lorg/videolan/libvlc/util/MediaBrowser;->startMediaDiscoverer(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_3f
    :goto_3f
    return-void
.end method

.method public discoverNetworkShares(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lorg/videolan/libvlc/util/MediaBrowser;->reset()V

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/util/MediaBrowser;->startMediaDiscoverer(Ljava/lang/String;)V

    return-void
.end method

.method public getMediaAt(I)Lorg/videolan/libvlc/interfaces/IMedia;
    .registers 3

    if-ltz p1, :cond_1d

    invoke-virtual {p0}, Lorg/videolan/libvlc/util/MediaBrowser;->getMediaCount()I

    move-result v0

    if-ge p1, v0, :cond_1d

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaList:Lorg/videolan/libvlc/interfaces/IMediaList;

    if-eqz v0, :cond_11

    invoke-interface {v0, p1}, Lorg/videolan/libvlc/interfaces/IMediaList;->getMediaAt(I)Lorg/videolan/libvlc/interfaces/IMedia;

    move-result-object p1

    goto :goto_19

    :cond_11
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/videolan/libvlc/interfaces/IMedia;

    :goto_19
    invoke-interface {p1}, Lorg/videolan/libvlc/interfaces/IVLCObject;->retain()Z

    return-object p1

    :cond_1d
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public getMediaCount()I
    .registers 2

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mBrowserMediaList:Lorg/videolan/libvlc/interfaces/IMediaList;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IMediaList;->getCount()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mDiscovererMediaArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public release()V
    .registers 3

    invoke-direct {p0}, Lorg/videolan/libvlc/util/MediaBrowser;->reset()V

    iget-boolean v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mAlive:Z

    if-eqz v0, :cond_10

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mILibVlc:Lorg/videolan/libvlc/interfaces/ILibVLC;

    invoke-interface {v0}, Lorg/videolan/libvlc/interfaces/IVLCObject;->release()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mAlive:Z

    return-void

    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MediaBrowser released more than one time"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setIgnoreFileTypes(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser;->mIgnoreList:Ljava/lang/String;

    return-void
.end method

###### Class org.videolan.libvlc.util.MediaBrowser.AnonymousClass1 (org.videolan.libvlc.util.MediaBrowser$1)
.class Lorg/videolan/libvlc/util/MediaBrowser$1;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/videolan/libvlc/util/MediaBrowser;


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/util/MediaBrowser;)V
    .registers 2

    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .registers 2

    check-cast p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    invoke-virtual {p0, p1}, Lorg/videolan/libvlc/util/MediaBrowser$1;->onEvent(Lorg/videolan/libvlc/interfaces/IMediaList$Event;)V

    return-void
.end method

.method public onEvent(Lorg/videolan/libvlc/interfaces/IMediaList$Event;)V
    .registers 4

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_17

    :cond_9
    iget v0, p1, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    const/16 v1, 0x200

    if-eq v0, v1, :cond_30

    const/16 v1, 0x202

    if-eq v0, v1, :cond_22

    const/16 p1, 0x204

    if-eq v0, p1, :cond_18

    :goto_17
    return-void

    :cond_18
    iget-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {p1}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object p1

    invoke-interface {p1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onBrowseEnd()V

    return-void

    :cond_22
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v0

    iget v1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->index:I

    iget-object p1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v0, v1, p1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onMediaRemoved(ILorg/videolan/libvlc/interfaces/IMedia;)V

    return-void

    :cond_30
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$1;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v0

    iget v1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->index:I

    iget-object p1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v0, v1, p1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onMediaAdded(ILorg/videolan/libvlc/interfaces/IMedia;)V

    return-void
.end method

###### Class org.videolan.libvlc.util.MediaBrowser.AnonymousClass2 (org.videolan.libvlc.util.MediaBrowser$2)
.class Lorg/videolan/libvlc/util/MediaBrowser$2;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMediaList$EventListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/videolan/libvlc/util/MediaBrowser;


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/util/MediaBrowser;)V
    .registers 2

    iput-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .registers 2

    check-cast p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;

    invoke-virtual {p0, p1}, Lorg/videolan/libvlc/util/MediaBrowser$2;->onEvent(Lorg/videolan/libvlc/interfaces/IMediaList$Event;)V

    return-void
.end method

.method public onEvent(Lorg/videolan/libvlc/interfaces/IMediaList$Event;)V
    .registers 5

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_47

    :cond_9
    iget v0, p1, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    const/16 v1, 0x200

    const/4 v2, -0x1

    if-eq v0, v1, :cond_48

    const/16 v1, 0x202

    if-eq v0, v1, :cond_23

    const/16 p1, 0x204

    if-eq v0, p1, :cond_19

    goto :goto_47

    :cond_19
    iget-object p1, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {p1}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object p1

    invoke-interface {p1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onBrowseEnd()V

    return-void

    :cond_23
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->a(Lorg/videolan/libvlc/util/MediaBrowser;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-eq v0, v2, :cond_3a

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v1}, Lorg/videolan/libvlc/util/MediaBrowser;->a(Lorg/videolan/libvlc/util/MediaBrowser;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_3a
    if-eq v0, v2, :cond_47

    iget-object v1, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v1}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v1

    iget-object p1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v1, v0, p1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onMediaRemoved(ILorg/videolan/libvlc/interfaces/IMedia;)V

    :cond_47
    :goto_47
    return-void

    :cond_48
    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->a(Lorg/videolan/libvlc/util/MediaBrowser;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lorg/videolan/libvlc/util/MediaBrowser$2;->this$0:Lorg/videolan/libvlc/util/MediaBrowser;

    invoke-static {v0}, Lorg/videolan/libvlc/util/MediaBrowser;->b(Lorg/videolan/libvlc/util/MediaBrowser;)Lorg/videolan/libvlc/util/MediaBrowser$EventListener;

    move-result-object v0

    iget-object p1, p1, Lorg/videolan/libvlc/interfaces/IMediaList$Event;->media:Lorg/videolan/libvlc/interfaces/IMedia;

    invoke-interface {v0, v2, p1}, Lorg/videolan/libvlc/util/MediaBrowser$EventListener;->onMediaAdded(ILorg/videolan/libvlc/interfaces/IMedia;)V

    return-void
.end method

###### Class org.videolan.libvlc.util.MediaBrowser.EventListener (org.videolan.libvlc.util.MediaBrowser$EventListener)
.class public interface abstract Lorg/videolan/libvlc/util/MediaBrowser$EventListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EventListener"
.end annotation


# virtual methods
.method public abstract onBrowseEnd()V
.end method

.method public abstract onMediaAdded(ILorg/videolan/libvlc/interfaces/IMedia;)V
.end method

.method public abstract onMediaRemoved(ILorg/videolan/libvlc/interfaces/IMedia;)V
.end method

###### Class org.videolan.libvlc.util.MediaBrowser.Flag (org.videolan.libvlc.util.MediaBrowser$Flag)
.class public Lorg/videolan/libvlc/util/MediaBrowser$Flag;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Flag"
.end annotation


# static fields
.field public static final Interact:I = 0x1

.field public static final NoSlavesAutodetect:I = 0x2

.field public static final ShowHiddenFiles:I = 0x4


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
