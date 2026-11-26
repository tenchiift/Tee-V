###### Class xh.b (xh.b)
.class public final Lxh/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lxh/c;",
            ">;"
        }
    .end annotation
.end field

.field public static b:Z

.field public static c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v0, 0x1

    sput-boolean v0, Lxh/b;->c:Z

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;)V
    .registers 4

    sget-boolean v0, Lxh/b;->c:Z

    if-nez v0, :cond_5

    goto :goto_1b

    :cond_5
    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxh/c;

    invoke-interface {v1, p0, p1}, Lxh/c;->c(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_b

    :cond_1b
    :goto_1b
    return-void
.end method

.method public static b(Z)V
    .registers 3

    sget-boolean v0, Lxh/b;->b:Z

    if-eqz v0, :cond_1e

    sget-boolean v0, Lxh/b;->c:Z

    if-eq p0, v0, :cond_1e

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxh/c;

    invoke-interface {v1, p0}, Lxh/c;->setEnabled(Z)V

    goto :goto_e

    :cond_1e
    sput-boolean p0, Lxh/b;->c:Z

    return-void
.end method

.method public static c(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxh/c;

    invoke-interface {v1, p0}, Lxh/c;->a(Ljava/lang/String;)V

    goto :goto_6

    :cond_16
    return-void
.end method
