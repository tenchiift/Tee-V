###### Class zh.e (zh.e)
.class public final Lzh/e;
.super Ljava/lang/Object;

# interfaces
.implements Lxh/c;


# instance fields
.field public a:Z


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public final b(Lstudio/scillarium/ottnavigator/b;)V
    .registers 3

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    sget-object v0, Lzh/d;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    sput-object v0, Lzh/d;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    new-instance v0, Lzh/b;

    invoke-direct {v0, p1}, Lzh/b;-><init>(Lxh/a;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method public final c(Ljava/lang/String;Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public final d(Ljava/lang/Throwable;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-boolean v0, p0, Lzh/e;->a:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x2

    invoke-static {p1, p2, v0}, Lzh/d;->a(Ljava/lang/Throwable;Ljava/util/Map;I)V

    return-void
.end method

.method public final setEnabled(Z)V
    .registers 2

    iput-boolean p1, p0, Lzh/e;->a:Z

    return-void
.end method

###### Class zh.b (zh.b)
.class public final synthetic Lzh/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic a:Lxh/a;


# direct methods
.method public synthetic constructor <init>(Lxh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzh/b;->a:Lxh/a;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 5

    const/4 v0, 0x4

    const/4 v1, 0x0

    invoke-static {p2, v1, v0}, Lzh/d;->a(Ljava/lang/Throwable;Ljava/util/Map;I)V

    sget-object v0, Lzh/d;->a:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_d

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void

    :cond_d
    iget-object p1, p0, Lzh/b;->a:Lxh/a;

    if-eqz p1, :cond_16

    const/4 p2, 0x0

    invoke-interface {p1, v1, p2}, Lxh/a;->c(Landroid/content/Context;Z)V

    return-void

    :cond_16
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    const/16 p1, 0xa

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "System.exit returned normally, while it was supposed to halt JVM."

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
