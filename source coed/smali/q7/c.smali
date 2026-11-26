###### Class q7.c (q7.c)
.class public final Lq7/c;
.super Lq7/d;


# static fields
.field public static final c:Ljava/lang/Object;

.field public static final d:Lq7/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq7/c;->c:Ljava/lang/Object;

    new-instance v0, Lq7/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq7/c;->d:Lq7/c;

    return-void
.end method

.method public static e(Landroid/app/Activity;ILt7/o;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog;
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x1010309

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Theme.Dialog.Alert"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    :cond_2c
    if-nez v0, :cond_33

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    :cond_33
    invoke-static {p1, p0}, Lt7/l;->b(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    if-eqz p3, :cond_3f

    invoke-virtual {v0, p3}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    :cond_3f
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    if-eq p1, v4, :cond_63

    const/4 v1, 0x2

    if-eq p1, v1, :cond_5b

    const/4 v1, 0x3

    if-eq p1, v1, :cond_53

    const v1, 0x104000a

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_6a

    :cond_53
    const v1, 0x7f130158

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_6a

    :cond_5b
    const v1, 0x7f130162

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    goto :goto_6a

    :cond_63
    const v1, 0x7f13015b

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    :goto_6a
    if-eqz p3, :cond_6f

    invoke-virtual {v0, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_6f
    invoke-static {p1, p0}, Lt7/l;->c(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_78

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :cond_78
    const-string p0, "Creating dialog for Google Play services availability issue. ConnectionResult="

    invoke-static {p1, p0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    const-string p2, "GoogleApiAvailability"

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method public static f(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V
    .registers 7

    const-string v0, "Cannot display null dialog"

    const/4 v1, 0x0

    :try_start_3
    instance-of v2, p0, Landroidx/fragment/app/FragmentActivity;
    :try_end_5
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_3 .. :try_end_5} :catch_38

    if-eqz v2, :cond_39

    check-cast p0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object p0

    new-instance v2, Lq7/j;

    invoke-direct {v2}, Lq7/j;-><init>()V

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-object p1, v2, Lq7/j;->l0:Landroid/app/Dialog;

    if-eqz p3, :cond_21

    iput-object p3, v2, Lq7/j;->m0:Landroid/content/DialogInterface$OnCancelListener;

    :cond_21
    const/4 p1, 0x0

    iput-boolean p1, v2, Lj1/a;->i0:Z

    const/4 p3, 0x1

    iput-boolean p3, v2, Lj1/a;->j0:Z

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/fragment/app/a;

    invoke-direct {v0, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-boolean p3, v0, Landroidx/fragment/app/g;->o:Z

    invoke-virtual {v0, p1, v2, p2, p3}, Landroidx/fragment/app/a;->c(ILandroidx/fragment/app/c;Ljava/lang/String;I)V

    invoke-virtual {v0, p1}, Landroidx/fragment/app/a;->f(Z)I

    return-void

    :catch_38
    nop

    :cond_39
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    new-instance v2, Lq7/b;

    invoke-direct {v2}, Landroid/app/DialogFragment;-><init>()V

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-object p1, v2, Lq7/b;->a:Landroid/app/Dialog;

    if-eqz p3, :cond_51

    iput-object p3, v2, Lq7/b;->b:Landroid/content/DialogInterface$OnCancelListener;

    :cond_51
    invoke-virtual {v2, p0, p2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final d(Lcom/google/android/gms/common/api/GoogleApiActivity;ILcom/google/android/gms/common/api/GoogleApiActivity;)V
    .registers 6

    const-string v0, "d"

    invoke-super {p0, p1, p2, v0}, Lq7/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Lt7/m;

    invoke-direct {v1, v0, p1}, Lt7/m;-><init>(Landroid/content/Intent;Lcom/google/android/gms/common/api/GoogleApiActivity;)V

    invoke-static {p1, p2, v1, p3}, Lq7/c;->e(Landroid/app/Activity;ILt7/o;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog;

    move-result-object p2

    if-nez p2, :cond_12

    return-void

    :cond_12
    const-string v0, "GooglePlayServicesErrorDialog"

    invoke-static {p1, p2, v0, p3}, Lq7/c;->f(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method

.method public final g(Landroid/content/Context;ILandroid/app/PendingIntent;)V
    .registers 13
    .annotation build Landroid/annotation/TargetApi;
        value = 0x14
    .end annotation

    const-string v0, "GMS core API Availability. ConnectionResult="

    const-string v1, ", tag=null"

    invoke-static {p2, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    const-string v2, "GoogleApiAvailability"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v0, 0x12

    const/4 v1, 0x1

    if-ne p2, v0, :cond_23

    new-instance p2, Lq7/k;

    invoke-direct {p2, p0, p1}, Lq7/k;-><init>(Lq7/c;Landroid/content/Context;)V

    const-wide/32 v2, 0x1d4c0

    invoke-virtual {p2, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    :cond_23
    const/4 v0, 0x6

    if-nez p3, :cond_30

    if-ne p2, v0, :cond_2f

    const-string p1, "GoogleApiAvailability"

    const-string p2, "Missing resolution for ConnectionResult.RESOLUTION_REQUIRED. Call GoogleApiAvailability#showErrorNotification(Context, ConnectionResult) instead."

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    return-void

    :cond_30
    if-ne p2, v0, :cond_39

    const-string v2, "common_google_play_services_resolution_required_title"

    invoke-static {p1, v2}, Lt7/l;->e(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3d

    :cond_39
    invoke-static {p2, p1}, Lt7/l;->c(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    :goto_3d
    const v3, 0x7f13015f

    if-nez v2, :cond_4a

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_4a
    if-eq p2, v0, :cond_56

    const/16 v0, 0x13

    if-ne p2, v0, :cond_51

    goto :goto_56

    :cond_51
    invoke-static {p2, p1}, Lt7/l;->b(ILandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_60

    :cond_56
    :goto_56
    const-string v0, "common_google_play_services_resolution_required_text"

    invoke-static {p1}, Lt7/l;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v0, v4}, Lt7/l;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_60
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "notification"

    invoke-virtual {p1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lt7/g;->f(Ljava/lang/Object;)V

    check-cast v5, Landroid/app/NotificationManager;

    new-instance v6, Lh0/m;

    const/4 v7, 0x0

    invoke-direct {v6, p1, v7}, Lh0/m;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-boolean v1, v6, Lh0/m;->n:Z

    const/16 v7, 0x10

    invoke-virtual {v6, v7, v1}, Lh0/m;->c(IZ)V

    invoke-static {v2}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v6, Lh0/m;->e:Ljava/lang/CharSequence;

    new-instance v2, Lh0/l;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    iput-object v7, v2, Lh0/l;->b:Ljava/lang/CharSequence;

    invoke-virtual {v6, v2}, Lh0/m;->e(Lh0/o;)V

    invoke-static {p1}, Lx7/a;->a(Landroid/content/Context;)Z

    move-result v2

    const/4 v7, 0x2

    if-eqz v2, :cond_c1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    iget-object v2, v6, Lh0/m;->v:Landroid/app/Notification;

    iput v0, v2, Landroid/app/Notification;->icon:I

    iput v7, v6, Lh0/m;->i:I

    invoke-static {p1}, Lx7/a;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_be

    const v0, 0x7f130167

    invoke-virtual {v4, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, v6, Lh0/m;->b:Ljava/util/ArrayList;

    new-instance v3, Lh0/k;

    const v4, 0x7f0800fc

    invoke-direct {v3, v4, v0, p3}, Lh0/k;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e4

    :cond_be
    iput-object p3, v6, Lh0/m;->g:Landroid/app/PendingIntent;

    goto :goto_e4

    :cond_c1
    const v2, 0x108008a

    iget-object v8, v6, Lh0/m;->v:Landroid/app/Notification;

    iput v2, v8, Landroid/app/Notification;->icon:I

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v6, Lh0/m;->v:Landroid/app/Notification;

    invoke-static {v2}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    iput-object v2, v3, Landroid/app/Notification;->tickerText:Ljava/lang/CharSequence;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v6, Lh0/m;->v:Landroid/app/Notification;

    iput-wide v2, v4, Landroid/app/Notification;->when:J

    iput-object p3, v6, Lh0/m;->g:Landroid/app/PendingIntent;

    invoke-static {v0}, Lh0/m;->b(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    iput-object p3, v6, Lh0/m;->f:Ljava/lang/CharSequence;

    :goto_e4
    invoke-static {}, Lx7/c;->a()Z

    move-result p3

    if-nez p3, :cond_eb

    goto :goto_126

    :cond_eb
    invoke-static {}, Lx7/c;->a()Z

    move-result p3

    if-eqz p3, :cond_144

    sget-object p3, Lq7/c;->c:Ljava/lang/Object;

    monitor-enter p3

    :try_start_f4
    monitor-exit p3
    :try_end_f5
    .catchall {:try_start_f4 .. :try_end_f5} :catchall_141

    const-string p3, "com.google.android.gms.availability"

    invoke-virtual {v5, p3}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f13015e

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-nez v0, :cond_114

    const-string v0, "com.google.android.gms.availability"

    new-instance v2, Landroid/app/NotificationChannel;

    const/4 v3, 0x4

    invoke-direct {v2, v0, p1, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    goto :goto_124

    :cond_114
    invoke-virtual {v0}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_124

    invoke-virtual {v0, p1}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_124
    :goto_124
    iput-object p3, v6, Lh0/m;->s:Ljava/lang/String;

    :goto_126
    invoke-virtual {v6}, Lh0/m;->a()Landroid/app/Notification;

    move-result-object p1

    if-eq p2, v1, :cond_135

    if-eq p2, v7, :cond_135

    const/4 p3, 0x3

    if-eq p2, p3, :cond_135

    const p2, 0x9b6d

    goto :goto_13d

    :cond_135
    sget-object p2, Lq7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/16 p2, 0x28c4

    :goto_13d
    invoke-virtual {v5, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void

    :catchall_141
    move-exception p1

    :try_start_142
    monitor-exit p3
    :try_end_143
    .catchall {:try_start_142 .. :try_end_143} :catchall_141

    throw p1

    :cond_144
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final h(Landroid/app/Activity;Lcom/google/android/gms/common/api/internal/g;ILandroid/content/DialogInterface$OnCancelListener;)V
    .registers 7

    const-string v0, "d"

    invoke-super {p0, p1, p3, v0}, Lq7/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Lt7/n;

    invoke-direct {v1, v0, p2}, Lt7/n;-><init>(Landroid/content/Intent;Lcom/google/android/gms/common/api/internal/g;)V

    invoke-static {p1, p3, v1, p4}, Lq7/c;->e(Landroid/app/Activity;ILt7/o;Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog;

    move-result-object p2

    if-nez p2, :cond_12

    return-void

    :cond_12
    const-string p3, "GooglePlayServicesErrorDialog"

    invoke-static {p1, p2, p3, p4}, Lq7/c;->f(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/content/DialogInterface$OnCancelListener;)V

    return-void
.end method
