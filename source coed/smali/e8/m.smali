###### Class e8.m (e8.m)
.class public final synthetic Le8/m;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/tasks/Continuation;
.implements Lr6/d;
.implements Lz3/b$a;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_12

    invoke-static {v0}, Lp0/e;->a(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v0

    goto :goto_6a

    :cond_12
    :try_start_12
    const-class v1, Landroid/os/Handler;

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/os/Looper;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Landroid/os/Handler$Callback;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const/4 v3, 0x0

    aput-object v3, v2, v6

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v2, v7

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;
    :try_end_3b
    .catch Ljava/lang/IllegalAccessException; {:try_start_12 .. :try_end_3b} :catch_43
    .catch Ljava/lang/InstantiationException; {:try_start_12 .. :try_end_3b} :catch_41
    .catch Ljava/lang/NoSuchMethodException; {:try_start_12 .. :try_end_3b} :catch_3f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_12 .. :try_end_3b} :catch_3d

    :goto_3b
    move-object v0, v1

    goto :goto_6a

    :catch_3d
    move-exception v0

    goto :goto_45

    :catch_3f
    move-exception v1

    goto :goto_5d

    :catch_41
    move-exception v1

    goto :goto_5d

    :catch_43
    move-exception v1

    goto :goto_5d

    :goto_45
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/RuntimeException;

    if-nez v1, :cond_5a

    instance-of v1, v0, Ljava/lang/Error;

    if-eqz v1, :cond_54

    check-cast v0, Ljava/lang/Error;

    throw v0

    :cond_54
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_5a
    check-cast v0, Ljava/lang/RuntimeException;

    throw v0

    :goto_5d
    const-string v2, "HandlerCompat"

    const-string v3, "Unable to invoke Handler(Looper, Callback, boolean) constructor"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    goto :goto_3b

    :goto_6a
    iput-object v0, p0, Le8/m;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Le8/m;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)I
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const/4 p1, -0x1

    return p1
.end method

.method public b(J)Ljava/util/List;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_b

    iget-object p1, p0, Le8/m;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_b
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public d(I)J
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    invoke-static {p1}, Ld7/a;->b(Z)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public execute()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Le8/m;->a:Ljava/lang/Object;

    check-cast v0, Lx3/l;

    iget-object v1, v0, Lx3/l;->b:Ly3/c;

    invoke-interface {v1}, Ly3/c;->g()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls3/i;

    iget-object v3, v0, Lx3/l;->c:Lx3/m;

    const/4 v4, 0x1

    invoke-interface {v3, v2, v4}, Lx3/m;->a(Ls3/i;I)V

    goto :goto_e

    :cond_21
    const/4 v0, 0x0

    return-object v0
.end method

.method public then(Lcom/google/android/gms/tasks/Task;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Le8/m;->a:Ljava/lang/Object;

    check-cast v0, Le8/n;

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isSuccessful()Z

    move-result v1

    if-nez v1, :cond_5b

    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->isCanceled()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_5b

    :cond_11
    invoke-virtual {p1}, Lcom/google/android/gms/tasks/Task;->getException()Ljava/lang/Exception;

    move-result-object v1

    instance-of v2, v1, Lr7/b;

    if-eqz v2, :cond_5b

    check-cast v1, Lr7/b;

    iget-object v1, v1, Lr7/b;->a:Lcom/google/android/gms/common/api/Status;

    iget v1, v1, Lcom/google/android/gms/common/api/Status;->b:I

    const v2, 0xa7f9

    if-eq v1, v2, :cond_55

    const v2, 0xa7fa

    if-eq v1, v2, :cond_55

    const v2, 0xa7fb

    if-eq v1, v2, :cond_55

    const/16 v2, 0x11

    if-ne v1, v2, :cond_33

    goto :goto_55

    :cond_33
    const v0, 0xa7f8

    if-ne v1, v0, :cond_44

    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Failed to get app set ID due to an internal error. Please try again later."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1

    :cond_44
    const/16 v0, 0xf

    if-eq v1, v0, :cond_49

    goto :goto_5b

    :cond_49
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "The operation to get app set ID timed out. Please try again later."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/google/android/gms/tasks/Tasks;->forException(Ljava/lang/Exception;)Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1

    :cond_55
    :goto_55
    iget-object p1, v0, Le8/n;->b:Le8/i;

    invoke-virtual {p1}, Le8/i;->getAppSetIdInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    :cond_5b
    :goto_5b
    return-object p1
.end method
