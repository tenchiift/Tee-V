###### Class z7.c (z7.c)
.class public abstract Lz7/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public a:Lt7/s;


# virtual methods
.method public abstract a(Landroid/os/IBinder;)Lt7/s;
.end method

.method public final b(Landroid/content/Context;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lz7/c$a;
        }
    .end annotation

    iget-object v0, p0, Lz7/c;->a:Lt7/s;

    if-nez v0, :cond_51

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    sget-object v0, Lq7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    :try_start_9
    const-string v0, "com.google.android.gms"

    const/4 v1, 0x3

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1
    :try_end_10
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    const/4 p1, 0x0

    :goto_12
    if-eqz p1, :cond_49

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    :try_start_18
    const-string v0, "com.google.android.gms.common.ui.SignInButtonCreatorImpl"

    invoke-virtual {p1, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/IBinder;

    invoke-virtual {p0, p1}, Lz7/c;->a(Landroid/os/IBinder;)Lt7/s;

    move-result-object p1

    iput-object p1, p0, Lz7/c;->a:Lt7/s;
    :try_end_2a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_18 .. :try_end_2a} :catch_2f
    .catch Ljava/lang/InstantiationException; {:try_start_18 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/IllegalAccessException; {:try_start_18 .. :try_end_2a} :catch_2b

    goto :goto_51

    :catch_2b
    move-exception p1

    goto :goto_31

    :catch_2d
    move-exception p1

    goto :goto_39

    :catch_2f
    move-exception p1

    goto :goto_41

    :goto_31
    new-instance v0, Lz7/c$a;

    const-string v1, "Could not access creator."

    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :goto_39
    new-instance v0, Lz7/c$a;

    const-string v1, "Could not instantiate creator."

    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :goto_41
    new-instance v0, Lz7/c$a;

    const-string v1, "Could not load creator class."

    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_49
    new-instance p1, Lz7/c$a;

    const-string v0, "Could not get remote context."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_51
    :goto_51
    iget-object p1, p0, Lz7/c;->a:Lt7/s;

    return-object p1
.end method

###### Class z7.c.a (z7.c$a)
.class public final Lz7/c$a;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
