###### Class c5.p1 (c5.p1)
.class public final Lc5/p1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/os/Handler;

.field public final c:Lc5/n1$b;

.field public final d:Landroid/media/AudioManager;

.field public e:Lc5/p1$a;

.field public f:I

.field public g:I

.field public h:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lc5/n1$b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lc5/p1;->a:Landroid/content/Context;

    iput-object p2, p0, Lc5/p1;->b:Landroid/os/Handler;

    iput-object p3, p0, Lc5/p1;->c:Lc5/n1$b;

    const-string p2, "audio"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/AudioManager;

    invoke-static {p2}, Ld7/a;->e(Ljava/lang/Object;)V

    iput-object p2, p0, Lc5/p1;->d:Landroid/media/AudioManager;

    const/4 p3, 0x3

    iput p3, p0, Lc5/p1;->f:I

    invoke-static {p2, p3}, Lc5/p1;->b(Landroid/media/AudioManager;I)I

    move-result p3

    iput p3, p0, Lc5/p1;->g:I

    iget p3, p0, Lc5/p1;->f:I

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_30

    invoke-virtual {p2, p3}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result p2

    goto :goto_39

    :cond_30
    invoke-static {p2, p3}, Lc5/p1;->b(Landroid/media/AudioManager;I)I

    move-result p2

    if-nez p2, :cond_38

    const/4 p2, 0x1

    goto :goto_39

    :cond_38
    const/4 p2, 0x0

    :goto_39
    iput-boolean p2, p0, Lc5/p1;->h:Z

    new-instance p2, Lc5/p1$a;

    invoke-direct {p2, p0}, Lc5/p1$a;-><init>(Lc5/p1;)V

    new-instance p3, Landroid/content/IntentFilter;

    const-string v0, "android.media.VOLUME_CHANGED_ACTION"

    invoke-direct {p3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    :try_start_47
    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    iput-object p2, p0, Lc5/p1;->e:Lc5/p1$a;
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4c} :catch_4d

    return-void

    :catch_4d
    move-exception p1

    const-string p2, "StreamVolumeManager"

    const-string p3, "Error registering stream volume receiver"

    invoke-static {p1, p2, p3}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Landroid/media/AudioManager;I)I
    .registers 5

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not retrieve stream volume for stream type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "StreamVolumeManager"

    invoke-static {v0, v2, v1}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final a()I
    .registers 3

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_f

    iget-object v0, p0, Lc5/p1;->d:Landroid/media/AudioManager;

    iget v1, p0, Lc5/p1;->f:I

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result v0

    return v0

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public final c(I)V
    .registers 6

    iget v0, p0, Lc5/p1;->f:I

    if-ne v0, p1, :cond_5

    goto :goto_41

    :cond_5
    iput p1, p0, Lc5/p1;->f:I

    invoke-virtual {p0}, Lc5/p1;->d()V

    iget-object p1, p0, Lc5/p1;->c:Lc5/n1$b;

    iget-object p1, p1, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, p1, Lc5/n1;->o:Lc5/p1;

    new-instance v1, Lg5/a;

    invoke-virtual {v0}, Lc5/p1;->a()I

    move-result v2

    iget-object v3, v0, Lc5/p1;->d:Landroid/media/AudioManager;

    iget v0, v0, Lc5/p1;->f:I

    invoke-virtual {v3, v0}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    invoke-direct {v1, v2, v0}, Lg5/a;-><init>(II)V

    iget-object v0, p1, Lc5/n1;->I:Lg5/a;

    invoke-virtual {v1, v0}, Lg5/a;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    iput-object v1, p1, Lc5/n1;->I:Lg5/a;

    iget-object p1, p1, Lc5/n1;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_31
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg5/b;

    invoke-interface {v0, v1}, Lg5/b;->F(Lg5/a;)V

    goto :goto_31

    :cond_41
    :goto_41
    return-void
.end method

.method public final d()V
    .registers 6

    iget v0, p0, Lc5/p1;->f:I

    iget-object v1, p0, Lc5/p1;->d:Landroid/media/AudioManager;

    invoke-static {v1, v0}, Lc5/p1;->b(Landroid/media/AudioManager;I)I

    move-result v0

    iget v2, p0, Lc5/p1;->f:I

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_15

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v1

    goto :goto_1e

    :cond_15
    invoke-static {v1, v2}, Lc5/p1;->b(Landroid/media/AudioManager;I)I

    move-result v1

    if-nez v1, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    iget v2, p0, Lc5/p1;->g:I

    if-ne v2, v0, :cond_26

    iget-boolean v2, p0, Lc5/p1;->h:Z

    if-eq v2, v1, :cond_44

    :cond_26
    iput v0, p0, Lc5/p1;->g:I

    iput-boolean v1, p0, Lc5/p1;->h:Z

    iget-object v2, p0, Lc5/p1;->c:Lc5/n1$b;

    iget-object v2, v2, Lc5/n1$b;->a:Lc5/n1;

    iget-object v2, v2, Lc5/n1;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_44

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lg5/b;

    invoke-interface {v3, v0, v1}, Lg5/b;->u(IZ)V

    goto :goto_34

    :cond_44
    return-void
.end method

###### Class c5.p1.a (c5.p1$a)
.class public final Lc5/p1$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lc5/p1;


# direct methods
.method public constructor <init>(Lc5/p1;)V
    .registers 2

    iput-object p1, p0, Lc5/p1$a;->a:Lc5/p1;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    iget-object p1, p0, Lc5/p1$a;->a:Lc5/p1;

    iget-object p2, p1, Lc5/p1;->b:Landroid/os/Handler;

    new-instance v0, Lc5/o1;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lc5/o1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
