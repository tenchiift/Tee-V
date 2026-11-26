###### Class a1.s (a1.s)
.class public final La1/s;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, La1/s;->a:I

    iput-object p1, p0, La1/s;->b:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, La1/s;->a:I

    packed-switch v0, :pswitch_data_4e

    check-cast p1, Lkd/q;

    iget-object v0, p0, La1/s;->b:Ljava/lang/Object;

    check-cast v0, Lld/m;

    iget-object v0, v0, Lld/m;->m:Lqd/d;

    iget-object v0, v0, Lqd/d;->b:Ljava/lang/Object;

    check-cast v0, Lag/l;

    new-instance v1, Lld/i;

    invoke-direct {v1, p0, p1}, Lld/i;-><init>(La1/s;Lkd/q;)V

    invoke-virtual {v0, v1}, Lag/l;->b(Lpc/a;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1c
    check-cast p1, Ljava/lang/Throwable;

    if-nez p1, :cond_21

    goto :goto_33

    :cond_21
    iget-object v0, p0, La1/s;->b:Ljava/lang/Object;

    check-cast v0, La1/r;

    iget-object v0, v0, La1/r;->g:Lcd/s0;

    new-instance v1, La1/k;

    invoke-direct {v1, p1}, La1/k;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Lcd/s0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    :goto_33
    sget-object p1, La1/r;->k:Ljava/lang/Object;

    iget-object v0, p0, La1/s;->b:Ljava/lang/Object;

    check-cast v0, La1/r;

    monitor-enter p1

    :try_start_3a
    sget-object v1, La1/r;->j:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, La1/r;->c()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_47
    .catchall {:try_start_3a .. :try_end_47} :catchall_4b

    monitor-exit p1

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_4b
    move-exception v0

    monitor-exit p1

    throw v0

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch
.end method
