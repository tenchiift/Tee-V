###### Class q0.g (q0.g)
.class public final Lq0/g;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/g;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Lq0/h$a;

    sget-object v0, Lq0/h;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_5
    sget-object v1, Lq0/h;->d:Lv/g;

    iget-object v2, p0, Lq0/g;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    if-nez v2, :cond_15

    monitor-exit v0

    return-void

    :catchall_13
    move-exception p1

    goto :goto_2f

    :cond_15
    iget-object v3, p0, Lq0/g;->a:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_13

    const/4 v0, 0x0

    :goto_1c
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls0/b;

    invoke-interface {v1, p1}, Ls0/b;->accept(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    :cond_2e
    return-void

    :goto_2f
    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_13

    throw p1
.end method
