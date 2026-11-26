###### Class t7.d0 (t7.d0)
.class public final Lt7/d0;
.super Lg8/e;


# instance fields
.field public final synthetic a:Lt7/a;


# direct methods
.method public constructor <init>(Lt7/a;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lt7/d0;->a:Lt7/a;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 11

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    iget-object v0, v0, Lt7/a;->w:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x7

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v0, v1, :cond_24

    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v3, :cond_19

    if-eq v0, v4, :cond_19

    if-ne v0, v2, :cond_18

    goto :goto_19

    :cond_18
    return-void

    :cond_19
    :goto_19
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt7/e0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lt7/e0;->c()V

    return-void

    :cond_24
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    const/4 v5, 0x5

    if-eq v0, v4, :cond_31

    if-eq v0, v2, :cond_31

    if-ne v0, v1, :cond_2f

    goto :goto_31

    :cond_2f
    if-ne v0, v5, :cond_39

    :cond_31
    :goto_31
    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    invoke-virtual {v0}, Lt7/a;->c()Z

    move-result v0

    if-eqz v0, :cond_16f

    :cond_39
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v6, 0x8

    const/4 v7, 0x3

    const/4 v8, 0x0

    if-ne v0, v1, :cond_91

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {v1, p1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    iput-object v1, v0, Lt7/a;->t:Lcom/google/android/gms/common/ConnectionResult;

    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    iget-boolean v0, p1, Lt7/a;->u:Z

    if-eqz v0, :cond_53

    goto :goto_78

    :cond_53
    invoke-virtual {p1}, Lt7/a;->w()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5e

    goto :goto_78

    :cond_5e
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_65

    goto :goto_78

    :cond_65
    :try_start_65
    invoke-virtual {p1}, Lt7/a;->w()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_6c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_65 .. :try_end_6c} :catch_77

    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    iget-boolean v0, p1, Lt7/a;->u:Z

    if-eqz v0, :cond_73

    goto :goto_78

    :cond_73
    invoke-virtual {p1, v7, v8}, Lt7/a;->E(ILandroid/os/IInterface;)V

    return-void

    :catch_77
    nop

    :goto_78
    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    iget-object p1, p1, Lt7/a;->t:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz p1, :cond_7f

    goto :goto_84

    :cond_7f
    new-instance p1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {p1, v6}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    :goto_84
    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    iget-object v0, v0, Lt7/a;->j:Lt7/a$c;

    invoke-interface {v0, p1}, Lt7/a$c;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    invoke-virtual {v0, p1}, Lt7/a;->z(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void

    :cond_91
    if-ne v0, v5, :cond_ac

    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    iget-object p1, p1, Lt7/a;->t:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz p1, :cond_9a

    goto :goto_9f

    :cond_9a
    new-instance p1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {p1, v6}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    :goto_9f
    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    iget-object v0, v0, Lt7/a;->j:Lt7/a$c;

    invoke-interface {v0, p1}, Lt7/a$c;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    invoke-virtual {v0, p1}, Lt7/a;->z(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void

    :cond_ac
    if-ne v0, v7, :cond_cb

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/PendingIntent;

    if-eqz v1, :cond_b7

    move-object v8, v0

    check-cast v8, Landroid/app/PendingIntent;

    :cond_b7
    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {v0, p1, v8}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    iget-object p1, p1, Lt7/a;->j:Lt7/a$c;

    invoke-interface {p1, v0}, Lt7/a$c;->a(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    invoke-virtual {p1, v0}, Lt7/a;->z(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void

    :cond_cb
    const/4 v1, 0x6

    if-ne v0, v1, :cond_eb

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    invoke-virtual {v0, v5, v8}, Lt7/a;->E(ILandroid/os/IInterface;)V

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    iget-object v0, v0, Lt7/a;->o:Lt7/a$a;

    if-eqz v0, :cond_e2

    iget p1, p1, Landroid/os/Message;->arg2:I

    check-cast v0, Lt7/p;

    iget-object v0, v0, Lt7/p;->a:Lcom/google/android/gms/common/api/internal/d;

    invoke-interface {v0, p1}, Lcom/google/android/gms/common/api/internal/d;->U0(I)V

    :cond_e2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-object p1, p0, Lt7/d0;->a:Lt7/a;

    invoke-static {p1, v5, v4, v8}, Lt7/a;->D(Lt7/a;IILandroid/os/IInterface;)Z

    return-void

    :cond_eb
    if-ne v0, v3, :cond_101

    iget-object v0, p0, Lt7/d0;->a:Lt7/a;

    invoke-virtual {v0}, Lt7/a;->m()Z

    move-result v0

    if-eqz v0, :cond_f6

    goto :goto_101

    :cond_f6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt7/e0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lt7/e0;->c()V

    return-void

    :cond_101
    :goto_101
    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v3, :cond_128

    if-eq v0, v4, :cond_128

    if-ne v0, v2, :cond_10a

    goto :goto_128

    :cond_10a
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v1, 0x2d

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Don\'t know how to handle message: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    const-string v1, "GmsClient"

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :cond_128
    :goto_128
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Lt7/e0;

    monitor-enter v0

    :try_start_12e
    iget-object p1, v0, Lt7/e0;->a:Ljava/lang/Boolean;

    iget-boolean v1, v0, Lt7/e0;->b:Z

    if-eqz v1, :cond_15c

    const-string v1, "GmsClient"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x2f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Callback proxy "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " being reused. This is not safe."

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15c

    :catchall_15a
    move-exception p1

    goto :goto_16d

    :cond_15c
    :goto_15c
    monitor-exit v0
    :try_end_15d
    .catchall {:try_start_12e .. :try_end_15d} :catchall_15a

    if-eqz p1, :cond_162

    invoke-virtual {v0}, Lt7/e0;->a()V

    :cond_162
    monitor-enter v0

    :try_start_163
    iput-boolean v4, v0, Lt7/e0;->b:Z

    monitor-exit v0
    :try_end_166
    .catchall {:try_start_163 .. :try_end_166} :catchall_16a

    invoke-virtual {v0}, Lt7/e0;->c()V

    return-void

    :catchall_16a
    move-exception p1

    :try_start_16b
    monitor-exit v0
    :try_end_16c
    .catchall {:try_start_16b .. :try_end_16c} :catchall_16a

    throw p1

    :goto_16d
    :try_start_16d
    monitor-exit v0
    :try_end_16e
    .catchall {:try_start_16d .. :try_end_16e} :catchall_15a

    throw p1

    :cond_16f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lt7/e0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lt7/e0;->c()V

    return-void
.end method
