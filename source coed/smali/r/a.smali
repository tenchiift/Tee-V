###### Class r.a (r.a)
.class public final Lr/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lb/b;

.field public final b:Landroid/app/PendingIntent;


# direct methods
.method public constructor <init>(Lb/b;Landroid/app/PendingIntent;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_10

    if-eqz p2, :cond_8

    goto :goto_10

    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "AuthTabSessionToken must have either a session id or a callback (or both)."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    :goto_10
    iput-object p1, p0, Lr/a;->a:Lb/b;

    iput-object p2, p0, Lr/a;->b:Landroid/app/PendingIntent;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    instance-of v0, p1, Lr/a;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_18

    :cond_6
    check-cast p1, Lr/a;

    iget-object v0, p1, Lr/a;->b:Landroid/app/PendingIntent;

    const/4 v2, 0x1

    iget-object v3, p0, Lr/a;->b:Landroid/app/PendingIntent;

    if-nez v3, :cond_11

    const/4 v4, 0x1

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    :goto_12
    if-nez v0, :cond_15

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    :goto_16
    if-eq v4, v2, :cond_19

    :goto_18
    return v1

    :cond_19
    if-eqz v3, :cond_20

    invoke-virtual {v3, v0}, Landroid/app/PendingIntent;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_20
    const-string v0, "AuthTabSessionToken must have valid binder or pending session"

    iget-object v1, p0, Lr/a;->a:Lb/b;

    if-eqz v1, :cond_3d

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object p1, p1, Lr/a;->a:Lb/b;

    if-eqz p1, :cond_37

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_37
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lr/a;->b:Landroid/app/PendingIntent;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/app/PendingIntent;->hashCode()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Lr/a;->a:Lb/b;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0

    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "AuthTabSessionToken must have valid binder or pending session"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
