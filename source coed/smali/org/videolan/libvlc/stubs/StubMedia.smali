###### Class org.videolan.libvlc.stubs.StubMedia (org.videolan.libvlc.stubs.StubMedia)
.class public Lorg/videolan/libvlc/stubs/StubMedia;
.super Lorg/videolan/libvlc/stubs/StubVLCObject;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IMedia;


# instance fields
.field private mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

.field private mType:I

.field private mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/content/res/AssetFileDescriptor;)V
    .registers 3

    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    const/4 p2, 0x0

    iput p2, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V
    .registers 4

    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    iput-object p2, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/io/FileDescriptor;)V
    .registers 3

    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubVLCObject;-><init>()V

    const/4 p2, 0x0

    iput p2, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    iput-object p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    return-void
.end method

.method public constructor <init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Ljava/lang/String;)V
    .registers 3

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lorg/videolan/libvlc/stubs/StubMedia;-><init>(Lorg/videolan/libvlc/interfaces/ILibVLC;Landroid/net/Uri;)V

    return-void
.end method

.method private getTitle()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addOption(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public addSlave(Lorg/videolan/libvlc/interfaces/IMedia$Slave;)V
    .registers 2

    return-void
.end method

.method public clearSlaves()V
    .registers 1

    return-void
.end method

.method public getDuration()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getLibVLC()Lorg/videolan/libvlc/interfaces/ILibVLC;
    .registers 2

    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mILibVLC:Lorg/videolan/libvlc/interfaces/ILibVLC;

    return-object v0
.end method

.method public getMeta(I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    if-eqz p1, :cond_12

    const/16 v2, 0xa

    if-eq p1, v2, :cond_d

    return-object v1

    :cond_d
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_12
    invoke-direct {p0}, Lorg/videolan/libvlc/stubs/StubMedia;->getTitle()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMeta(IZ)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1}, Lorg/videolan/libvlc/stubs/StubMedia;->getMeta(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSlaves()[Lorg/videolan/libvlc/interfaces/IMedia$Slave;
    .registers 2

    const/4 v0, 0x0

    new-array v0, v0, [Lorg/videolan/libvlc/interfaces/IMedia$Slave;

    return-object v0
.end method

.method public getState()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getStats()Lorg/videolan/libvlc/interfaces/IMedia$Stats;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTrack(I)Lorg/videolan/libvlc/interfaces/IMedia$Track;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getTrackCount()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getType()I
    .registers 2

    iget v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    return v0
.end method

.method public getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method public isParsed()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isReleased()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public parse()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public parse(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public parseAsync()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public parseAsync(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public parseAsync(II)Z
    .registers 3

    const/4 p1, 0x0

    return p1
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

.method public setDefaultMediaPlayerOptions()V
    .registers 1

    return-void
.end method

.method public setEventListener(Lorg/videolan/libvlc/interfaces/IMedia$EventListener;)V
    .registers 2

    return-void
.end method

.method public setHWDecoderEnabled(ZZ)V
    .registers 3

    return-void
.end method

.method public setType(I)V
    .registers 2

    iput p1, p0, Lorg/videolan/libvlc/stubs/StubMedia;->mType:I

    return-void
.end method

.method public subItems()Lorg/videolan/libvlc/interfaces/IMediaList;
    .registers 2

    new-instance v0, Lorg/videolan/libvlc/stubs/StubMediaList;

    invoke-direct {v0}, Lorg/videolan/libvlc/stubs/StubMediaList;-><init>()V

    return-object v0
.end method
