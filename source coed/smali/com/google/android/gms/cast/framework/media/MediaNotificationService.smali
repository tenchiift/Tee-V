###### Class com.google.android.gms.cast.framework.media.MediaNotificationService (com.google.android.gms.cast.framework.media.MediaNotificationService)
.class public Lcom/google/android/gms/cast/framework/media/MediaNotificationService;
.super Landroid/app/Service;


# static fields
.field public static final q:Lo7/b;

.field public static r:Lk7/s0;


# instance fields
.field public a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

.field public b:Lk7/a;

.field public c:Landroid/content/ComponentName;

.field public d:Landroid/content/ComponentName;

.field public e:Ljava/util/ArrayList;

.field public f:[I

.field public g:J

.field public h:Ll7/b;

.field public i:Lcom/google/android/gms/cast/framework/media/ImageHints;

.field public j:Landroid/content/res/Resources;

.field public k:Lk7/v0;

.field public l:Lg4/k;

.field public m:Landroid/app/NotificationManager;

.field public n:Landroid/app/Notification;

.field public o:Lj7/b;

.field public final p:Lk7/t0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "MediaNotificationService"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->e:Ljava/util/ArrayList;

    new-instance v0, Lk7/t0;

    invoke-direct {v0, p0}, Lk7/t0;-><init>(Lcom/google/android/gms/cast/framework/media/MediaNotificationService;)V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->p:Lk7/t0;

    return-void
.end method

.method public static b(Lk7/p0;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lk7/p0;",
            ")",
            "Ljava/util/List<",
            "Lcom/google/android/gms/cast/framework/media/NotificationAction;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-interface {p0}, Lk7/p0;->i()Ljava/util/ArrayList;

    move-result-object p0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    const-class v0, Lk7/p0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getNotificationActions"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    sget-object v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    iget-object v2, v0, Lo7/b;->a:Ljava/lang/String;

    const-string v3, "Unable to call %s on %s."

    invoke-virtual {v0, v3, v1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static d(Lk7/p0;)[I
    .registers 5

    :try_start_0
    invoke-interface {p0}, Lk7/p0;->g()[I

    move-result-object p0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p0

    const-class v0, Lk7/p0;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "getCompactViewActionIndices"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    sget-object v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    iget-object v2, v0, Lo7/b;->a:Ljava/lang/String;

    const-string v3, "Unable to call %s on %s."

    invoke-virtual {v0, v3, v1}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lh0/k;
    .registers 14

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const-wide/16 v2, 0x7530

    const-wide/16 v4, 0x2710

    const/high16 v6, 0x8000000

    const-string v7, "googlecast-extra_skip_step_ms"

    const/4 v8, 0x0

    const/4 v9, 0x0

    sparse-switch v0, :sswitch_data_1c4

    goto/16 :goto_1b2

    :sswitch_14
    const-string v0, "com.google.android.gms.cast.framework.action.FORWARD"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1b2

    iget-wide v10, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->g:J

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1, v7, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    or-int/2addr v0, v6

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->k:I

    iget v6, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->y:I

    cmp-long v7, v10, v4

    if-nez v7, :cond_41

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->l:I

    iget v6, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->z:I

    goto :goto_49

    :cond_41
    cmp-long v4, v10, v2

    if-nez v4, :cond_49

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->m:I

    iget v6, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->A:I

    :cond_49
    :goto_49
    new-instance v0, Lh0/k$a;

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :sswitch_59
    const-string v0, "com.google.android.gms.cast.framework.action.TOGGLE_PLAYBACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    iget v1, p1, Lk7/v0;->c:I

    iget-boolean p1, p1, Lk7/v0;->b:Z

    const/4 v2, 0x2

    if-ne v1, v2, :cond_71

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v2, v1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->f:I

    iget v1, v1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->t:I

    goto :goto_77

    :cond_71
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v2, v1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->g:I

    iget v1, v1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->u:I

    :goto_77
    if-nez p1, :cond_7d

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v2, v2, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->h:I

    :cond_7d
    if-nez p1, :cond_83

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v1, p1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->v:I

    :cond_83
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    new-instance v0, Lh0/k$a;

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1, p1}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :sswitch_a3
    const-string v0, "com.google.android.gms.cast.framework.action.DISCONNECT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    new-instance v0, Lh0/k$a;

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v3, v2, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->q:I

    iget-object v4, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    iget v2, v2, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->E:I

    new-array v1, v1, [Ljava/lang/Object;

    const-string v5, ""

    aput-object v5, v1, v9

    invoke-virtual {v4, v2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, p1}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :sswitch_d7
    const-string v0, "com.google.android.gms.cast.framework.action.STOP_CASTING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    new-instance v0, Lh0/k$a;

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v2, v1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->q:I

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    iget v1, v1, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->E:I

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1, p1}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :sswitch_105
    const-string v0, "com.google.android.gms.cast.framework.action.SKIP_PREV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    iget-boolean p1, p1, Lk7/v0;->g:Z

    if-eqz p1, :cond_123

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v8

    :cond_123
    new-instance p1, Lh0/k$a;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->j:I

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    iget v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->x:I

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0, v8}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p1}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :sswitch_139
    const-string v0, "com.google.android.gms.cast.framework.action.SKIP_NEXT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    iget-boolean p1, p1, Lk7/v0;->f:Z

    if-eqz p1, :cond_157

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v8

    :cond_157
    new-instance p1, Lh0/k$a;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->i:I

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    iget v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->w:I

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0, v8}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {p1}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :sswitch_16d
    const-string v0, "com.google.android.gms.cast.framework.action.REWIND"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1b2

    iget-wide v10, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->g:J

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1, v7, v10, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    or-int/2addr v0, v6

    invoke-static {p0, v9, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->n:I

    iget v6, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->B:I

    cmp-long v7, v10, v4

    if-nez v7, :cond_19a

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->o:I

    iget v6, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->C:I

    goto :goto_1a2

    :cond_19a
    cmp-long v4, v10, v2

    if-nez v4, :cond_1a2

    iget v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->p:I

    iget v6, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->D:I

    :cond_1a2
    :goto_1a2
    new-instance v0, Lh0/k$a;

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v0}, Lh0/k$a;->a()Lh0/k;

    move-result-object p1

    return-object p1

    :cond_1b2
    :goto_1b2
    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v9

    sget-object p1, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    iget-object v1, p1, Lo7/b;->a:Ljava/lang/String;

    const-string v2, "Action: %s is not a pre-defined action."

    invoke-virtual {p1, v2, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v8

    :sswitch_data_1c4
    .sparse-switch
        -0x655132e4 -> :sswitch_16d
        -0x3855de4e -> :sswitch_139
        -0x3854c70e -> :sswitch_105
        -0x27d32f79 -> :sswitch_d7
        -0x76b6783 -> :sswitch_a3
        0xe0a3765 -> :sswitch_59
        0x51303e64 -> :sswitch_14
    .end sparse-switch
.end method

.method public final c()V
    .registers 10

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->l:Lg4/k;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v0, v1

    goto :goto_10

    :cond_c
    iget-object v0, v0, Lg4/k;->c:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    :goto_10
    new-instance v2, Lh0/m;

    const-string v3, "cast_media_notification"

    invoke-direct {v2, p0, v3}, Lh0/m;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Lh0/m;->d(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->e:I

    iget-object v3, v2, Lh0/m;->v:Landroid/app/Notification;

    iput v0, v3, Landroid/app/Notification;->icon:I

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    iget-object v0, v0, Lk7/v0;->d:Ljava/lang/String;

    invoke-static {v0}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v2, Lh0/m;->e:Ljava/lang/CharSequence;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget v3, v3, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->s:I

    iget-object v4, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    iget-object v4, v4, Lk7/v0;->e:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    invoke-virtual {v0, v3, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v2, Lh0/m;->f:Ljava/lang/CharSequence;

    const/4 v0, 0x2

    invoke-virtual {v2, v0, v5}, Lh0/m;->c(IZ)V

    iput-boolean v7, v2, Lh0/m;->j:Z

    iput v5, v2, Lh0/m;->r:I

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d:Landroid/content/ComponentName;

    if-nez v0, :cond_54

    move-object v0, v1

    goto :goto_6e

    :cond_54
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v4, "targetActivity"

    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    sget v0, Lcom/google/android/gms/internal/cast/h0;->a:I

    const/high16 v4, 0x8000000

    or-int/2addr v0, v4

    invoke-static {p0, v5, v3, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    :goto_6e
    if-eqz v0, :cond_72

    iput-object v0, v2, Lh0/m;->g:Landroid/app/PendingIntent;

    :cond_72
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->F:Lk7/p0;

    sget-object v3, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    if-eqz v0, :cond_11a

    new-array v4, v7, [Ljava/lang/Object;

    iget-object v6, v3, Lo7/b;->a:Ljava/lang/String;

    const-string v8, "actionsProvider != null"

    invoke-virtual {v3, v8, v4}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v0}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d(Lk7/p0;)[I

    move-result-object v3

    if-nez v3, :cond_8e

    goto :goto_94

    :cond_8e
    invoke-virtual {v3}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    :goto_94
    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->f:[I

    invoke-static {v0}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->b(Lk7/p0;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->e:Ljava/util/ArrayList;

    if-nez v0, :cond_a5

    goto/16 :goto_15e

    :cond_a5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a9
    :goto_a9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_15e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/cast/framework/media/NotificationAction;

    iget-object v3, v1, Lcom/google/android/gms/cast/framework/media/NotificationAction;->a:Ljava/lang/String;

    const-string v4, "com.google.android.gms.cast.framework.action.TOGGLE_PLAYBACK"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    const-string v4, "com.google.android.gms.cast.framework.action.SKIP_NEXT"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    const-string v4, "com.google.android.gms.cast.framework.action.SKIP_PREV"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    const-string v4, "com.google.android.gms.cast.framework.action.FORWARD"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    const-string v4, "com.google.android.gms.cast.framework.action.REWIND"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    const-string v4, "com.google.android.gms.cast.framework.action.STOP_CASTING"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10e

    const-string v4, "com.google.android.gms.cast.framework.action.DISCONNECT"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f0

    goto :goto_10e

    :cond_f0
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    invoke-virtual {v4, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    sget v3, Lcom/google/android/gms/internal/cast/h0;->a:I

    invoke-static {p0, v7, v4, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    new-instance v4, Lh0/k$a;

    iget v6, v1, Lcom/google/android/gms/cast/framework/media/NotificationAction;->b:I

    iget-object v1, v1, Lcom/google/android/gms/cast/framework/media/NotificationAction;->c:Ljava/lang/String;

    invoke-direct {v4, v6, v1, v3}, Lh0/k$a;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v4}, Lh0/k$a;->a()Lh0/k;

    move-result-object v1

    goto :goto_112

    :cond_10e
    :goto_10e
    invoke-virtual {p0, v3}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a(Ljava/lang/String;)Lh0/k;

    move-result-object v1

    :goto_112
    if-eqz v1, :cond_a9

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->e:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a9

    :cond_11a
    new-array v0, v7, [Ljava/lang/Object;

    iget-object v1, v3, Lo7/b;->a:Ljava/lang/String;

    const-string v4, "actionsProvider == null"

    invoke-virtual {v3, v4, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->e:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :cond_137
    :goto_137
    if-ge v3, v1, :cond_14d

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a(Ljava/lang/String;)Lh0/k;

    move-result-object v4

    if-eqz v4, :cond_137

    iget-object v6, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->e:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_137

    :cond_14d
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->b:[I

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->f:[I

    :cond_15e
    :goto_15e
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_164
    :goto_164
    if-ge v7, v1, :cond_176

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v7, v7, 0x1

    check-cast v3, Lh0/k;

    if-eqz v3, :cond_164

    iget-object v4, v2, Lh0/m;->b:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_164

    :cond_176
    new-instance v0, Lo1/a;

    invoke-direct {v0}, Lo1/a;-><init>()V

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->f:[I

    if-eqz v1, :cond_181

    iput-object v1, v0, Lo1/a;->b:[I

    :cond_181
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    iget-object v1, v1, Lk7/v0;->a:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    if-eqz v1, :cond_189

    iput-object v1, v0, Lo1/a;->c:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    :cond_189
    invoke-virtual {v2, v0}, Lh0/m;->e(Lh0/o;)V

    invoke-virtual {v2}, Lh0/m;->a()Landroid/app/Notification;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->n:Landroid/app/Notification;

    invoke-virtual {p0, v5, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2
    .param p1    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCreate()V
    .registers 5

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->m:Landroid/app/NotificationManager;

    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->o:Lj7/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v0, Lj7/b;->e:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->f:Lcom/google/android/gms/cast/framework/media/CastMediaOptions;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->d:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->f()Lk7/a;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->b:Lk7/a;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    new-instance v1, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/media/CastMediaOptions;->a:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c:Landroid/content/ComponentName;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_59

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget-object v2, v2, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->d:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d:Landroid/content/ComponentName;

    goto :goto_5c

    :cond_59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d:Landroid/content/ComponentName;

    :goto_5c
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->a:Lcom/google/android/gms/cast/framework/media/NotificationOptions;

    iget-wide v1, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->c:J

    iput-wide v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->g:J

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->j:Landroid/content/res/Resources;

    iget v0, v0, Lcom/google/android/gms/cast/framework/media/NotificationOptions;->r:I

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    new-instance v1, Lcom/google/android/gms/cast/framework/media/ImageHints;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0, v0}, Lcom/google/android/gms/cast/framework/media/ImageHints;-><init>(III)V

    iput-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->i:Lcom/google/android/gms/cast/framework/media/ImageHints;

    new-instance v0, Ll7/b;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->i:Lcom/google/android/gms/cast/framework/media/ImageHints;

    invoke-direct {v0, v1, v2}, Ll7/b;-><init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/media/ImageHints;)V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->h:Ll7/b;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d:Landroid/content/ComponentName;

    if-eqz v0, :cond_91

    new-instance v1, Landroid/content/IntentFilter;

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->p:Lk7/t0;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_91
    invoke-static {}, Lx7/c;->a()Z

    move-result v0

    if-nez v0, :cond_98

    return-void

    :cond_98
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "cast_media_notification"

    const-string v2, "Cast"

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->m:Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method public final onDestroy()V
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->h:Ll7/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ll7/b;->b()V

    iput-object v1, v0, Ll7/b;->e:Ll7/a;

    :cond_a
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->d:Landroid/content/ComponentName;

    if-eqz v0, :cond_25

    :try_start_e
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->p:Lk7/t0;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_13} :catch_14

    goto :goto_25

    :catch_14
    move-exception v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    sget-object v3, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->q:Lo7/b;

    iget-object v4, v3, Lo7/b;->a:Ljava/lang/String;

    const-string v5, "Unregistering trampoline BroadcastReceiver failed"

    invoke-virtual {v3, v5, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_25
    :goto_25
    sput-object v1, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->r:Lk7/s0;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->m:Landroid/app/NotificationManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .registers 22
    .param p1    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "extra_media_info"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/cast/MediaInfo;

    invoke-static {v2}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v3, v2, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    invoke-static {v3}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v4, v3, Lcom/google/android/gms/cast/MediaMetadata;->a:Ljava/util/List;

    const-string v5, "extra_remote_media_client_player_state"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const-string v7, "extra_cast_device"

    invoke-virtual {v1, v7}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v7

    check-cast v7, Lcom/google/android/gms/cast/CastDevice;

    invoke-static {v7}, Lt7/g;->f(Ljava/lang/Object;)V

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-ne v5, v9, :cond_2e

    const/4 v11, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v11, 0x0

    :goto_2f
    new-instance v10, Lk7/v0;

    iget v12, v2, Lcom/google/android/gms/cast/MediaInfo;->b:I

    const-string v2, "com.google.android.gms.cast.metadata.TITLE"

    invoke-virtual {v3, v2}, Lcom/google/android/gms/cast/MediaMetadata;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v14, v7, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    const-string v2, "extra_media_session_token"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/support/v4/media/session/MediaSessionCompat$Token;

    const-string v2, "extra_can_skip_next"

    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v16

    const-string v2, "extra_can_skip_prev"

    invoke-virtual {v1, v2, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v17

    invoke-direct/range {v10 .. v17}, Lk7/v0;-><init>(ZILjava/lang/String;Ljava/lang/String;Landroid/support/v4/media/session/MediaSessionCompat$Token;ZZ)V

    move/from16 v2, v16

    move/from16 v5, v17

    const-string v7, "extra_media_notification_force_update"

    invoke-virtual {v1, v7, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_83

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    if-eqz v1, :cond_83

    iget-boolean v7, v1, Lk7/v0;->b:Z

    if-ne v11, v7, :cond_83

    iget v7, v1, Lk7/v0;->c:I

    if-ne v12, v7, :cond_83

    iget-object v7, v1, Lk7/v0;->d:Ljava/lang/String;

    invoke-static {v13, v7}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_83

    iget-object v7, v1, Lk7/v0;->e:Ljava/lang/String;

    invoke-static {v14, v7}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_83

    iget-boolean v7, v1, Lk7/v0;->f:Z

    if-ne v2, v7, :cond_83

    iget-boolean v1, v1, Lk7/v0;->g:Z

    if-eq v5, v1, :cond_88

    :cond_83
    iput-object v10, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->k:Lk7/v0;

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->c()V

    :cond_88
    new-instance v1, Lg4/k;

    iget-object v2, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->b:Lk7/a;

    if-eqz v2, :cond_97

    iget-object v2, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->i:Lcom/google/android/gms/cast/framework/media/ImageHints;

    iget v2, v2, Lcom/google/android/gms/cast/framework/media/ImageHints;->a:I

    invoke-static {v3}, Lk7/a;->a(Lcom/google/android/gms/cast/MediaMetadata;)Lcom/google/android/gms/common/images/WebImage;

    move-result-object v2

    goto :goto_a7

    :cond_97
    if-eqz v4, :cond_a6

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a6

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/images/WebImage;

    goto :goto_a7

    :cond_a6
    const/4 v2, 0x0

    :goto_a7
    invoke-direct {v1, v2}, Lg4/k;-><init>(Lcom/google/android/gms/common/images/WebImage;)V

    iget-object v2, v1, Lg4/k;->b:Ljava/lang/Comparable;

    check-cast v2, Landroid/net/Uri;

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->l:Lg4/k;

    if-eqz v3, :cond_bc

    iget-object v3, v3, Lg4/k;->b:Ljava/lang/Comparable;

    check-cast v3, Landroid/net/Uri;

    invoke-static {v2, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    :cond_bc
    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->h:Ll7/b;

    new-instance v4, Lk7/u0;

    invoke-direct {v4, v0, v1}, Lk7/u0;-><init>(Lcom/google/android/gms/cast/framework/media/MediaNotificationService;Lg4/k;)V

    iput-object v4, v3, Ll7/b;->e:Ll7/a;

    invoke-virtual {v3, v2}, Ll7/b;->a(Landroid/net/Uri;)V

    :cond_c8
    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->n:Landroid/app/Notification;

    invoke-virtual {v0, v8, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    new-instance v1, Lk7/s0;

    move/from16 v2, p3

    invoke-direct {v1, v0, v2}, Lk7/s0;-><init>(Lcom/google/android/gms/cast/framework/media/MediaNotificationService;I)V

    sput-object v1, Lcom/google/android/gms/cast/framework/media/MediaNotificationService;->r:Lk7/s0;

    return v9
.end method
