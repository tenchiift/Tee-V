###### Class q7.k (q7.k)
.class public final Lq7/k;
.super Lf8/f;


# instance fields
.field public final a:Landroid/content/Context;

.field public final synthetic b:Lq7/c;


# direct methods
.method public constructor <init>(Lq7/c;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lq7/k;->b:Lq7/c;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_d

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    goto :goto_11

    :cond_d
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    :goto_11
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lq7/k;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 7

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x32

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Don\'t know how to handle this message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "GoogleApiAvailability"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1e
    sget p1, Lq7/d;->a:I

    iget-object v1, p0, Lq7/k;->b:Lq7/c;

    iget-object v2, p0, Lq7/k;->a:Landroid/content/Context;

    invoke-virtual {v1, p1, v2}, Lq7/d;->b(ILandroid/content/Context;)I

    move-result p1

    sget-object v3, Lq7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-eq p1, v0, :cond_37

    const/4 v0, 0x2

    if-eq p1, v0, :cond_37

    const/4 v0, 0x3

    if-eq p1, v0, :cond_37

    const/16 v0, 0x9

    if-eq p1, v0, :cond_37

    return-void

    :cond_37
    const-string v0, "n"

    invoke-virtual {v1, v2, p1, v0}, Lq7/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_41

    const/4 v0, 0x0

    goto :goto_4b

    :cond_41
    sget v3, Lg8/d;->a:I

    const/high16 v4, 0x8000000

    or-int/2addr v3, v4

    const/4 v4, 0x0

    invoke-static {v2, v4, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    :goto_4b
    invoke-virtual {v1, v2, p1, v0}, Lq7/c;->g(Landroid/content/Context;ILandroid/app/PendingIntent;)V

    return-void
.end method
