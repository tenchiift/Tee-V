###### Class com.google.android.gms.cast.framework.media.MediaIntentReceiver (com.google.android.gms.cast.framework.media.MediaIntentReceiver)
.class public Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;
.super Landroid/content/BroadcastReceiver;


# static fields
.field public static final ACTION_DISCONNECT:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.DISCONNECT"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final ACTION_FORWARD:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.FORWARD"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final ACTION_REWIND:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.REWIND"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final ACTION_SKIP_NEXT:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.SKIP_NEXT"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final ACTION_SKIP_PREV:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.SKIP_PREV"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final ACTION_STOP_CASTING:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.STOP_CASTING"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final ACTION_TOGGLE_PLAYBACK:Ljava/lang/String; = "com.google.android.gms.cast.framework.action.TOGGLE_PLAYBACK"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field

.field public static final EXTRA_SKIP_STEP_MS:Ljava/lang/String; = "googlecast-extra_skip_step_ms"
    .annotation build Landroidx/annotation/RecentlyNonNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private static getRemoteMediaClient(Lj7/c;)Lk7/d;
    .registers 2

    if-eqz p0, :cond_e

    invoke-virtual {p0}, Lj7/f;->c()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_e

    :cond_9
    invoke-virtual {p0}, Lj7/c;->i()Lk7/d;

    move-result-object p0

    return-object p0

    :cond_e
    :goto_e
    const/4 p0, 0x0

    return-object p0
.end method

.method private seek(Lj7/c;J)V
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_7

    goto :goto_22

    :cond_7
    invoke-static {p1}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->getRemoteMediaClient(Lj7/c;)Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_22

    invoke-virtual {p1}, Lk7/d;->l()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {p1}, Lk7/d;->p()Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_22

    :cond_1a
    invoke-virtual {p1}, Lk7/d;->d()J

    move-result-wide v0

    add-long/2addr v0, p2

    invoke-virtual {p1, v0, v1}, Lk7/d;->r(J)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_22
    :goto_22
    return-void
.end method

.method private togglePlayback(Lj7/c;)V
    .registers 2

    invoke-static {p1}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->getRemoteMediaClient(Lj7/c;)Lk7/d;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    :cond_7
    invoke-virtual {p1}, Lk7/d;->t()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_15

    :cond_7
    invoke-static {p1}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v1

    invoke-virtual {v1}, Lj7/b;->b()Lj7/g;

    move-result-object v1

    invoke-virtual {v1}, Lj7/g;->d()Lj7/f;

    move-result-object v2

    if-nez v2, :cond_16

    :goto_15
    return-void

    :cond_16
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const-wide/16 v4, 0x0

    const-string v6, "googlecast-extra_skip_step_ms"

    sparse-switch v3, :sswitch_data_90

    goto :goto_8c

    :sswitch_22
    const-string v1, "android.intent.action.MEDIA_BUTTON"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p0, v2, p2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveActionMediaButton(Lj7/f;Landroid/content/Intent;)V

    return-void

    :sswitch_2e
    const-string v1, "com.google.android.gms.cast.framework.action.FORWARD"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p2, v6, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-virtual {p0, v2, p1, p2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveActionForward(Lj7/f;J)V

    return-void

    :sswitch_3e
    const-string v1, "com.google.android.gms.cast.framework.action.TOGGLE_PLAYBACK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p0, v2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveActionTogglePlayback(Lj7/f;)V

    return-void

    :sswitch_4a
    const-string v2, "com.google.android.gms.cast.framework.action.DISCONNECT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lj7/g;->b(Z)V

    return-void

    :sswitch_57
    const-string v2, "com.google.android.gms.cast.framework.action.STOP_CASTING"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Lj7/g;->b(Z)V

    return-void

    :sswitch_64
    const-string v1, "com.google.android.gms.cast.framework.action.SKIP_PREV"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p0, v2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveActionSkipPrev(Lj7/f;)V

    return-void

    :sswitch_70
    const-string v1, "com.google.android.gms.cast.framework.action.SKIP_NEXT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p0, v2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveActionSkipNext(Lj7/f;)V

    return-void

    :sswitch_7c
    const-string v1, "com.google.android.gms.cast.framework.action.REWIND"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p2, v6, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-virtual {p0, v2, p1, p2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveActionRewind(Lj7/f;J)V

    return-void

    :cond_8c
    :goto_8c
    invoke-virtual {p0, p1, v0, p2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveOtherAction(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V

    return-void

    :sswitch_data_90
    .sparse-switch
        -0x655132e4 -> :sswitch_7c
        -0x3855de4e -> :sswitch_70
        -0x3854c70e -> :sswitch_64
        -0x27d32f79 -> :sswitch_57
        -0x76b6783 -> :sswitch_4a
        0xe0a3765 -> :sswitch_3e
        0x51303e64 -> :sswitch_2e
        0x7708a552 -> :sswitch_22
    .end sparse-switch
.end method

.method public onReceiveActionForward(Lj7/f;J)V
    .registers 5
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    instance-of v0, p1, Lj7/c;

    if-eqz v0, :cond_9

    check-cast p1, Lj7/c;

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->seek(Lj7/c;J)V

    :cond_9
    return-void
.end method

.method public onReceiveActionMediaButton(Lj7/f;Landroid/content/Intent;)V
    .registers 5
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    instance-of v0, p1, Lj7/c;

    if-eqz v0, :cond_30

    const-string v0, "android.intent.extra.KEY_EVENT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_30

    :cond_d
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/KeyEvent;

    if-eqz p2, :cond_30

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_30

    :cond_23
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    const/16 v0, 0x55

    if-ne p2, v0, :cond_30

    check-cast p1, Lj7/c;

    invoke-direct {p0, p1}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->togglePlayback(Lj7/c;)V

    :cond_30
    :goto_30
    return-void
.end method

.method public onReceiveActionRewind(Lj7/f;J)V
    .registers 5
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    instance-of v0, p1, Lj7/c;

    if-eqz v0, :cond_a

    check-cast p1, Lj7/c;

    neg-long p2, p2

    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->seek(Lj7/c;J)V

    :cond_a
    return-void
.end method

.method public onReceiveActionSkipNext(Lj7/f;)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    instance-of v0, p1, Lj7/c;

    if-eqz v0, :cond_2a

    check-cast p1, Lj7/c;

    invoke-static {p1}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->getRemoteMediaClient(Lj7/c;)Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lk7/d;->p()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_2a

    :cond_13
    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_22
    new-instance v0, Lk7/m;

    invoke-direct {v0, p1}, Lk7/m;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public onReceiveActionSkipPrev(Lj7/f;)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    instance-of v0, p1, Lj7/c;

    if-eqz v0, :cond_2a

    check-cast p1, Lj7/c;

    invoke-static {p1}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->getRemoteMediaClient(Lj7/c;)Lk7/d;

    move-result-object p1

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lk7/d;->p()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_2a

    :cond_13
    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lk7/d;->A()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-static {}, Lk7/d;->u()Lk7/a0;

    return-void

    :cond_22
    new-instance v0, Lk7/l;

    invoke-direct {v0, p1}, Lk7/l;-><init>(Lk7/d;)V

    invoke-static {v0}, Lk7/d;->B(Lk7/d0;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public onReceiveActionTogglePlayback(Lj7/f;)V
    .registers 3
    .param p1    # Lj7/f;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    instance-of v0, p1, Lj7/c;

    if-eqz v0, :cond_9

    check-cast p1, Lj7/c;

    invoke-direct {p0, p1}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->togglePlayback(Lj7/c;)V

    :cond_9
    return-void
.end method

.method public onReceiveOtherAction(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p3    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    return-void
.end method

.method public onReceiveOtherAction(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/google/android/gms/cast/framework/media/MediaIntentReceiver;->onReceiveOtherAction(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method
