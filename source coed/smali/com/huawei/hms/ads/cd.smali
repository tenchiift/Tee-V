###### Class com.huawei.hms.ads.cd (com.huawei.hms.ads.cd)
.class public Lcom/huawei/hms/ads/cd;
.super Lcom/huawei/openalliance/ad/media/b;

# interfaces
.implements Lcom/huawei/hms/ads/fh;
.implements Lcom/huawei/hms/ads/fk;


# static fields
.field private static final Code:Ljava/lang/String; = "MediaPlayerAgentProxy"


# instance fields
.field private I:Lcom/huawei/hms/ads/fk;

.field private V:Lcom/huawei/hms/ads/uiengine/a;

.field private Z:Lcom/huawei/hms/ads/fh;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/uiengine/a;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0}, Lcom/huawei/hms/ads/uiengine/a;->V()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    return-void

    :catchall_6
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgentProxy"

    const-string v2, "stop err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->I:Lcom/huawei/hms/ads/fk;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fk;->Code(II)V

    :cond_7
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fh;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/cd;->Z:Lcom/huawei/hms/ads/fh;

    :try_start_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "listener"

    invoke-static {p0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->V(Landroid/os/Bundle;)V
    :try_end_17
    .catchall {:try_start_2 .. :try_end_17} :catchall_18

    return-void

    :catchall_18
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "addMediaErrorListener err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fk;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/cd;->I:Lcom/huawei/hms/ads/fk;

    :try_start_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "listener"

    invoke-static {p0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->Code(Landroid/os/Bundle;)V
    :try_end_17
    .catchall {:try_start_2 .. :try_end_17} :catchall_18

    return-void

    :catchall_18
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "addMediaStateListener err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/cd;->I:Lcom/huawei/hms/ads/fk;

    if-eqz p1, :cond_7

    invoke-interface {p1, p0, p2}, Lcom/huawei/hms/ads/fk;->Code(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_7
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/hms/ads/cd;->Z:Lcom/huawei/hms/ads/fh;

    if-eqz p1, :cond_7

    invoke-interface {p1, p0, p2, p3, p4}, Lcom/huawei/hms/ads/fh;->Code(Lcom/huawei/openalliance/ad/media/b;III)V

    :cond_7
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->Code(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    return-void

    :catchall_6
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "playWhenUrlMatchs err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/cd;->I:Lcom/huawei/hms/ads/fk;

    if-eqz p1, :cond_7

    invoke-interface {p1, p0, p2}, Lcom/huawei/hms/ads/fk;->I(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_7
    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->I(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    return-void

    :catchall_6
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "pauseWhenUrlMatchs er: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fh;)V
    .registers 4

    :try_start_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "listener"

    invoke-static {p0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->Z(Landroid/os/Bundle;)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "removeMediaErrorListener err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fk;)V
    .registers 4

    :try_start_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "listener"

    invoke-static {p0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->I(Landroid/os/Bundle;)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "removeMediaErrorListener err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/cd;->I:Lcom/huawei/hms/ads/fk;

    if-eqz p1, :cond_7

    invoke-interface {p1, p0, p2}, Lcom/huawei/hms/ads/fk;->V(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_7
    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/cd;->V:Lcom/huawei/hms/ads/uiengine/a;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/uiengine/a;->V(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    return-void

    :catchall_6
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "MediaPlayerAgentProxy"

    const-string v1, "stopWhenUrlMatchs err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/hms/ads/cd;->I:Lcom/huawei/hms/ads/fk;

    if-eqz p1, :cond_7

    invoke-interface {p1, p0, p2}, Lcom/huawei/hms/ads/fk;->Z(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_7
    return-void
.end method
