###### Class l7.i (l7.i)
.class public final Ll7/i;
.super Ljava/lang/Object;

# interfaces
.implements Lk7/d$b;


# static fields
.field public static final m:Lo7/b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/google/android/gms/cast/framework/CastOptions;

.field public final c:Lcom/google/android/gms/internal/cast/g;

.field public final d:Landroid/content/ComponentName;

.field public final e:Ll7/b;

.field public final f:Ll7/b;

.field public final g:Lcom/google/android/gms/internal/cast/i0;

.field public final h:Lcom/google/android/gms/common/api/internal/w;

.field public i:Lk7/d;

.field public j:Lcom/google/android/gms/cast/CastDevice;

.field public k:Landroid/support/v4/media/session/MediaSessionCompat;

.field public l:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "MediaSessionManager"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Ll7/i;->m:Lo7/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/CastOptions;Lcom/google/android/gms/internal/cast/g;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll7/i;->a:Landroid/content/Context;

    iput-object p2, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    iput-object p3, p0, Ll7/i;->c:Lcom/google/android/gms/internal/cast/g;

    iget-object p3, p2, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    if-eqz p3, :cond_21

    iget-object p3, p3, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->b:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_21

    new-instance p3, Landroid/content/ComponentName;

    iget-object p2, p2, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    iget-object p2, p2, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->b:Ljava/lang/String;

    invoke-direct {p3, p1, p2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p3, p0, Ll7/i;->d:Landroid/content/ComponentName;

    goto :goto_24

    :cond_21
    const/4 p2, 0x0

    iput-object p2, p0, Ll7/i;->d:Landroid/content/ComponentName;

    :goto_24
    new-instance p2, Ll7/b;

    invoke-direct {p2, p1}, Ll7/b;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ll7/i;->e:Ll7/b;

    new-instance p3, Lea/d;

    invoke-direct {p3, p0}, Lea/d;-><init>(Ljava/lang/Object;)V

    iput-object p3, p2, Ll7/b;->e:Ll7/a;

    new-instance p2, Ll7/b;

    invoke-direct {p2, p1}, Ll7/b;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ll7/i;->f:Ll7/b;

    new-instance p1, Lcom/google/android/gms/common/api/internal/z;

    invoke-direct {p1, p0}, Lcom/google/android/gms/common/api/internal/z;-><init>(Ljava/lang/Object;)V

    iput-object p1, p2, Ll7/b;->e:Ll7/a;

    new-instance p1, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Ll7/i;->g:Lcom/google/android/gms/internal/cast/i0;

    new-instance p1, Lcom/google/android/gms/common/api/internal/w;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lcom/google/android/gms/common/api/internal/w;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Ll7/i;->h:Lcom/google/android/gms/common/api/internal/w;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    invoke-virtual {p0}, Ll7/i;->f()V

    return-void
.end method

.method public final b()V
    .registers 1

    invoke-virtual {p0}, Ll7/i;->f()V

    return-void
.end method

.method public final c(Lk7/d;Lcom/google/android/gms/cast/CastDevice;)V
    .registers 9

    iget-boolean v0, p0, Ll7/i;->l:Z

    if-nez v0, :cond_b7

    iget-object v0, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    if-eqz v0, :cond_b7

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    if-eqz v0, :cond_b7

    if-eqz p1, :cond_b7

    if-nez p2, :cond_12

    goto/16 :goto_b7

    :cond_12
    iput-object p1, p0, Ll7/i;->i:Lk7/d;

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p1, p1, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iput-object p2, p0, Ll7/i;->j:Lcom/google/android/gms/cast/CastDevice;

    new-instance p1, Landroid/content/ComponentName;

    iget-object p2, v0, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->a:Ljava/lang/String;

    iget-object v1, p0, Ll7/i;->a:Landroid/content/Context;

    invoke-direct {p1, v1, p2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p2, Landroid/content/Intent;

    const-string v2, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {p2, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v2, Lcom/google/android/gms/internal/cast/h0;->a:I

    const/4 v3, 0x0

    invoke-static {v1, v3, p2, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    iget-boolean v0, v0, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->f:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_b2

    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat;

    const-string v4, "CastMediaSession"

    invoke-direct {v0, v1, v4, p1, p2}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/ComponentName;Landroid/app/PendingIntent;)V

    iput-object v0, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 p1, 0x0

    invoke-virtual {p0, v3, p1}, Ll7/i;->o(ILcom/google/android/gms/cast/MediaInfo;)V

    iget-object p2, p0, Ll7/i;->j:Lcom/google/android/gms/cast/CastDevice;

    if-eqz p2, :cond_9c

    iget-object p2, p2, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_9c

    iget-object p2, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v4, p0, Ll7/i;->j:Lcom/google/android/gms/cast/CastDevice;

    iget-object v4, v4, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const v3, 0x7f13007f

    invoke-virtual {v1, v3, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Landroid/support/v4/media/MediaMetadataCompat;->d:Lv/a;

    const-string v4, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {v3, v4}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_91

    invoke-virtual {v3, v4}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_89

    goto :goto_91

    :cond_89
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The android.media.metadata.ALBUM_ARTIST key cannot be used to put a String"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_91
    :goto_91
    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-direct {v1, v0}, Landroid/support/v4/media/MediaMetadataCompat;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {p2, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    :cond_9c
    new-instance p2, Ll7/h;

    invoke-direct {p2, p0}, Ll7/h;-><init>(Ll7/i;)V

    iget-object v0, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0, p2, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->e(Landroid/support/v4/media/session/MediaSessionCompat$a;Landroid/os/Handler;)V

    iget-object p1, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p1, v2}, Landroid/support/v4/media/session/MediaSessionCompat;->d(Z)V

    iget-object p1, p0, Ll7/i;->c:Lcom/google/android/gms/internal/cast/g;

    iget-object p2, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/g;->e1(Landroid/support/v4/media/session/MediaSessionCompat;)V

    :cond_b2
    iput-boolean v2, p0, Ll7/i;->l:Z

    invoke-virtual {p0}, Ll7/i;->f()V

    :cond_b7
    :goto_b7
    return-void
.end method

.method public final d()V
    .registers 1

    invoke-virtual {p0}, Ll7/i;->f()V

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f()V
    .registers 12

    iget-object v0, p0, Ll7/i;->i:Lk7/d;

    if-nez v0, :cond_6

    goto/16 :goto_1b1

    :cond_6
    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    iget-object v1, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->k()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x6

    if-eqz v1, :cond_17

    goto :goto_42

    :cond_17
    iget-object v1, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->o()Z

    move-result v1

    if-eqz v1, :cond_21

    const/4 v5, 0x3

    goto :goto_42

    :cond_21
    iget-object v1, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->n()Z

    move-result v1

    if-eqz v1, :cond_2b

    const/4 v5, 0x2

    goto :goto_42

    :cond_2b
    iget-object v1, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->m()Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object v1, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v1}, Lk7/d;->e()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v1

    if-eqz v1, :cond_41

    iget-object v1, v1, Lcom/google/android/gms/cast/MediaQueueItem;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-eqz v1, :cond_41

    move-object v0, v1

    goto :goto_42

    :cond_41
    const/4 v5, 0x0

    :goto_42
    if-eqz v0, :cond_48

    iget-object v1, v0, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    if-nez v1, :cond_49

    :cond_48
    const/4 v5, 0x0

    :cond_49
    invoke-virtual {p0, v5, v0}, Ll7/i;->o(ILcom/google/android/gms/cast/MediaInfo;)V

    iget-object v0, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_5b

    invoke-virtual {p0}, Ll7/i;->k()V

    invoke-virtual {p0}, Ll7/i;->m()V

    return-void

    :cond_5b
    if-eqz v5, :cond_1b1

    iget-object v0, p0, Ll7/i;->j:Lcom/google/android/gms/cast/CastDevice;

    const/4 v1, 0x1

    if-eqz v0, :cond_1a6

    sget-object v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    iget-object v5, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v5, v5, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    if-nez v5, :cond_6c

    goto/16 :goto_1a6

    :cond_6c
    iget-object v5, v5, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->d:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    if-nez v5, :cond_72

    goto/16 :goto_1a6

    :cond_72
    iget-object v5, v5, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->F:Lk7/p0;

    if-nez v5, :cond_77

    goto :goto_dc

    :cond_77
    invoke-static {v5}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->b(Lk7/p0;)Ljava/util/List;

    move-result-object v6

    invoke-static {v5}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d(Lk7/p0;)[I

    move-result-object v5

    if-nez v6, :cond_83

    const/4 v7, 0x0

    goto :goto_87

    :cond_83
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    :goto_87
    const-class v8, Lk7/c;

    if-eqz v6, :cond_191

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_93

    goto/16 :goto_191

    :cond_93
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v9, 0x5

    if-le v6, v9, :cond_b1

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, " provides more than 5 actions."

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, v0, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1a6

    :cond_b1
    if-eqz v5, :cond_17b

    array-length v6, v5

    if-nez v6, :cond_b8

    goto/16 :goto_17b

    :cond_b8
    const/4 v9, 0x0

    :goto_b9
    if-ge v9, v6, :cond_dc

    aget v10, v5, v9

    if-ltz v10, :cond_c5

    if-lt v10, v7, :cond_c2

    goto :goto_c5

    :cond_c2
    add-int/lit8 v9, v9, 0x1

    goto :goto_b9

    :cond_c5
    :goto_c5
    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "provides a compact view action whose index is out of bounds."

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, v0, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1a6

    :cond_dc
    :goto_dc
    new-instance v0, Landroid/content/Intent;

    const-class v5, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;

    iget-object v6, p0, Ll7/i;->a:Landroid/content/Context;

    invoke-direct {v0, v6, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "extra_media_notification_force_update"

    invoke-virtual {v0, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "com.google.android.gms.cast.framework.action.UPDATE_NOTIFICATION"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v5, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v5}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v5

    const-string v7, "extra_media_info"

    invoke-virtual {v0, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v5, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v5}, Lk7/d;->h()I

    move-result v5

    const-string v7, "extra_remote_media_client_player_state"

    invoke-virtual {v0, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v5, "extra_cast_device"

    iget-object v7, p0, Ll7/i;->j:Lcom/google/android/gms/cast/CastDevice;

    invoke-virtual {v0, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v5, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v5, :cond_120

    iget-object v5, v5, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v5, v5, Landroid/support/v4/media/session/MediaSessionCompat$c;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    const-string v7, "extra_media_session_token"

    invoke-virtual {v0, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_120
    iget-object v5, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v5}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v5

    iget v7, v5, Lcom/google/android/gms/cast/MediaStatus;->p:I

    if-eq v7, v1, :cond_158

    if-eq v7, v3, :cond_158

    if-eq v7, v4, :cond_158

    iget v3, v5, Lcom/google/android/gms/cast/MediaStatus;->c:I

    iget-object v4, v5, Lcom/google/android/gms/cast/MediaStatus;->w:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_155

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-lez v4, :cond_142

    const/4 v4, 0x1

    goto :goto_143

    :cond_142
    const/4 v4, 0x0

    :goto_143
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v5, v5, Lcom/google/android/gms/cast/MediaStatus;->q:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v3, v5, :cond_153

    const/4 v3, 0x1

    goto :goto_15a

    :cond_153
    const/4 v3, 0x0

    goto :goto_15a

    :cond_155
    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_15a

    :cond_158
    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_15a
    const-string v5, "extra_can_skip_next"

    invoke-virtual {v0, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v3, "extra_can_skip_prev"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v3, "Starting notification service."

    new-array v2, v2, [Ljava/lang/Object;

    sget-object v4, Ll7/i;->m:Lo7/b;

    invoke-virtual {v4, v3, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_177

    invoke-virtual {v6, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1a6

    :cond_177
    invoke-virtual {v6, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1a6

    :cond_17b
    :goto_17b
    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, " doesn\'t provide any actions for compact view."

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, v0, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a6

    :cond_191
    :goto_191
    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, " doesn\'t provide any action."

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v4, v0, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a6
    :goto_1a6
    iget-object v0, p0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v0}, Lk7/d;->m()Z

    move-result v0

    if-nez v0, :cond_1b1

    invoke-virtual {p0, v1}, Ll7/i;->j(Z)V

    :cond_1b1
    :goto_1b1
    return-void
.end method

.method public final g(Lcom/google/android/gms/cast/MediaMetadata;)Landroid/net/Uri;
    .registers 5

    iget-object v0, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-virtual {v1}, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->f()Lk7/a;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_19

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->f()Lk7/a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lk7/a;->a(Lcom/google/android/gms/cast/MediaMetadata;)Lcom/google/android/gms/common/images/WebImage;

    move-result-object p1

    goto :goto_2e

    :cond_19
    iget-object v0, p1, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    if-eqz v0, :cond_2d

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object p1, p1, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/images/WebImage;

    goto :goto_2e

    :cond_2d
    move-object p1, v2

    :goto_2e
    if-nez p1, :cond_31

    return-object v2

    :cond_31
    iget-object p1, p1, Lcom/google/android/gms/common/images/WebImage;->b:Landroid/net/Uri;

    return-object p1
.end method

.method public final h()Landroid/support/v4/media/MediaMetadataCompat$b;
    .registers 4

    iget-object v0, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_2d

    :cond_6
    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat;->b:Landroid/support/v4/media/session/MediaControllerCompat;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    if-eqz v0, :cond_2d

    sget-object v1, Landroid/support/v4/media/MediaMetadataCompat;->d:Lv/a;

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadata;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    sget-object v2, Landroid/support/v4/media/MediaMetadataCompat;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    iput-object v0, v2, Landroid/support/v4/media/MediaMetadataCompat;->b:Landroid/media/MediaMetadata;

    move-object v1, v2

    :cond_2d
    :goto_2d
    if-nez v1, :cond_35

    new-instance v0, Landroid/support/v4/media/MediaMetadataCompat$b;

    invoke-direct {v0}, Landroid/support/v4/media/MediaMetadataCompat$b;-><init>()V

    return-object v0

    :cond_35
    new-instance v0, Landroid/support/v4/media/MediaMetadataCompat$b;

    invoke-direct {v0, v1}, Landroid/support/v4/media/MediaMetadataCompat$b;-><init>(Landroid/support/v4/media/MediaMetadataCompat;)V

    return-object v0
.end method

.method public final i(Landroid/graphics/Bitmap;I)V
    .registers 5

    iget-object v0, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    if-nez v0, :cond_5

    goto :goto_49

    :cond_5
    if-nez p2, :cond_36

    const-string p2, "android.media.metadata.DISPLAY_ICON"

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Ll7/i;->h()Landroid/support/v4/media/MediaMetadataCompat$b;

    move-result-object v1

    invoke-virtual {v1, p2, p1}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    return-void

    :cond_1a
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v0, 0x1

    invoke-static {v0, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->eraseColor(I)V

    iget-object v0, p0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p0}, Ll7/i;->h()Landroid/support/v4/media/MediaMetadataCompat$b;

    move-result-object v1

    invoke-virtual {v1, p2, p1}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    return-void

    :cond_36
    const/4 v1, 0x3

    if-ne p2, v1, :cond_49

    invoke-virtual {p0}, Ll7/i;->h()Landroid/support/v4/media/MediaMetadataCompat$b;

    move-result-object p2

    const-string v1, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p2, v1, p1}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {p2}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    :cond_49
    :goto_49
    return-void
.end method

.method public final j(Z)V
    .registers 7

    iget-object v0, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-boolean v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->g:Z

    if-nez v0, :cond_7

    goto :goto_29

    :cond_7
    iget-object v0, p0, Ll7/i;->g:Lcom/google/android/gms/internal/cast/i0;

    iget-object v1, p0, Ll7/i;->h:Lcom/google/android/gms/common/api/internal/w;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/google/android/gms/cast/framework/ReconnectionService;

    iget-object v4, p0, Ll7/i;->a:Landroid/content/Context;

    invoke-direct {v2, v4, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_1e
    invoke-virtual {v4, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_21
    .catch Ljava/lang/IllegalStateException; {:try_start_1e .. :try_end_21} :catch_22

    return-void

    :catch_22
    if-eqz p1, :cond_29

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_29
    :goto_29
    return-void
.end method

.method public final k()V
    .registers 4

    iget-object v0, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->d:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    if-nez v0, :cond_9

    goto :goto_20

    :cond_9
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v1, Ll7/i;->m:Lo7/b;

    const-string v2, "Stopping notification service."

    invoke-virtual {v1, v2, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_21

    sget-object v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->r:Lk7/s0;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lk7/s0;->run()V

    :cond_20
    :goto_20
    return-void

    :cond_21
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;

    iget-object v2, p0, Ll7/i;->a:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.google.android.gms.cast.framework.action.UPDATE_NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method public final l()V
    .registers 1

    invoke-virtual {p0}, Ll7/i;->f()V

    return-void
.end method

.method public final m()V
    .registers 4

    iget-object v0, p0, Ll7/i;->b:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-boolean v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->g:Z

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Ll7/i;->g:Lcom/google/android/gms/internal/cast/i0;

    iget-object v1, p0, Ll7/i;->h:Lcom/google/android/gms/common/api/internal/w;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/google/android/gms/cast/framework/ReconnectionService;

    iget-object v2, p0, Ll7/i;->a:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method

.method public final n()V
    .registers 1

    invoke-virtual {p0}, Ll7/i;->f()V

    return-void
.end method

.method public final o(ILcom/google/android/gms/cast/MediaInfo;)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    if-nez v2, :cond_a

    goto/16 :goto_a5

    :cond_a
    const-wide/16 v5, 0x0

    const/4 v4, 0x0

    if-nez p1, :cond_3c

    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    new-instance v3, Landroid/support/v4/media/session/PlaybackStateCompat;

    const/4 v13, 0x0

    const/16 v19, 0x0

    const-wide/16 v7, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const-wide/16 v17, -0x1

    invoke-direct/range {v3 .. v19}, Landroid/support/v4/media/session/PlaybackStateCompat;-><init>(IJJFJILjava/lang/CharSequence;JLjava/util/ArrayList;JLandroid/os/Bundle;)V

    invoke-virtual {v2, v3}, Landroid/support/v4/media/session/MediaSessionCompat;->g(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    iget-object v1, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    new-instance v3, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-direct {v3, v2}, Landroid/support/v4/media/MediaMetadataCompat;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v1, v3}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    return-void

    :cond_3c
    iget-object v2, v0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v2}, Lk7/d;->l()Z

    move-result v2

    const/4 v3, 0x1

    if-eq v3, v2, :cond_49

    const-wide/16 v2, 0x300

    :goto_47
    move-wide v14, v2

    goto :goto_4c

    :cond_49
    const-wide/16 v2, 0x200

    goto :goto_47

    :goto_4c
    iget-object v2, v0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v2}, Lk7/d;->l()Z

    move-result v2

    if-eqz v2, :cond_56

    move-wide v9, v5

    goto :goto_5d

    :cond_56
    iget-object v2, v0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v2}, Lk7/d;->d()J

    move-result-wide v2

    move-wide v9, v2

    :goto_5d
    iget-object v2, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v20, Ljava/util/ArrayList;

    invoke-direct/range {v20 .. v20}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    new-instance v7, Landroid/support/v4/media/session/PlaybackStateCompat;

    const/16 v17, 0x0

    const/16 v23, 0x0

    const-wide/16 v11, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    const/16 v16, 0x0

    const-wide/16 v21, -0x1

    move/from16 v8, p1

    invoke-direct/range {v7 .. v23}, Landroid/support/v4/media/session/PlaybackStateCompat;-><init>(IJJFJILjava/lang/CharSequence;JLjava/util/ArrayList;JLandroid/os/Bundle;)V

    invoke-virtual {v2, v7}, Landroid/support/v4/media/session/MediaSessionCompat;->g(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    iget-object v2, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    iget-object v3, v0, Ll7/i;->d:Landroid/content/ComponentName;

    const/4 v7, 0x0

    if-nez v3, :cond_87

    move-object v3, v7

    goto :goto_9a

    :cond_87
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v8, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v3, Lcom/google/android/gms/internal/cast/h0;->a:I

    const/high16 v9, 0x8000000

    or-int/2addr v3, v9

    iget-object v9, v0, Ll7/i;->a:Landroid/content/Context;

    invoke-static {v9, v4, v8, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    :goto_9a
    iget-object v2, v2, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v2, v2, Landroid/support/v4/media/session/MediaSessionCompat$c;->a:Landroid/media/session/MediaSession;

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    iget-object v2, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    if-nez v2, :cond_a6

    :goto_a5
    return-void

    :cond_a6
    iget-object v2, v1, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    iget-object v3, v0, Ll7/i;->i:Lk7/d;

    invoke-virtual {v3}, Lk7/d;->l()Z

    move-result v3

    if-eqz v3, :cond_b1

    goto :goto_b3

    :cond_b1
    iget-wide v5, v1, Lcom/google/android/gms/cast/MediaInfo;->e:J

    :goto_b3
    invoke-virtual {v0}, Ll7/i;->h()Landroid/support/v4/media/MediaMetadataCompat$b;

    move-result-object v1

    const-string v3, "com.google.android.gms.cast.metadata.TITLE"

    invoke-virtual {v2, v3}, Lcom/google/android/gms/cast/MediaMetadata;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "android.media.metadata.TITLE"

    invoke-virtual {v1, v9, v8}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/google/android/gms/cast/MediaMetadata;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {v1, v8, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "com.google.android.gms.cast.metadata.SUBTITLE"

    invoke-virtual {v2, v3}, Lcom/google/android/gms/cast/MediaMetadata;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {v1, v8, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "android.media.metadata.DURATION"

    invoke-virtual {v1, v3, v5, v6}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;J)V

    iget-object v3, v0, Ll7/i;->k:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    invoke-virtual {v0, v2}, Ll7/i;->g(Lcom/google/android/gms/cast/MediaMetadata;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_f0

    iget-object v3, v0, Ll7/i;->e:Ll7/b;

    invoke-virtual {v3, v1}, Ll7/b;->a(Landroid/net/Uri;)V

    goto :goto_f3

    :cond_f0
    invoke-virtual {v0, v7, v4}, Ll7/i;->i(Landroid/graphics/Bitmap;I)V

    :goto_f3
    invoke-virtual {v0, v2}, Ll7/i;->g(Lcom/google/android/gms/cast/MediaMetadata;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_ff

    iget-object v2, v0, Ll7/i;->f:Ll7/b;

    invoke-virtual {v2, v1}, Ll7/b;->a(Landroid/net/Uri;)V

    return-void

    :cond_ff
    const/4 v1, 0x3

    invoke-virtual {v0, v7, v1}, Ll7/i;->i(Landroid/graphics/Bitmap;I)V

    return-void
.end method
