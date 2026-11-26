###### Class ld.p (ld.p)
.class public final Lld/p;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lld/m;

.field public final synthetic b:Lld/v$a;


# direct methods
.method public constructor <init>(Lld/m;Lld/v$a;)V
    .registers 3

    iput-object p1, p0, Lld/p;->a:Lld/m;

    iput-object p2, p0, Lld/p;->b:Lld/v$a;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Lld/p;->a:Lld/m;

    iget-object v1, p0, Lld/p;->b:Lld/v$a;

    new-instance v2, Lkd/h;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lkd/h;-><init>(Z)V

    iget-object v3, v1, Lld/v$a;->n:Lkd/q;

    invoke-interface {v3}, Lkd/q;->g()Ljava/lang/String;

    move-result-object v3

    :try_start_10
    invoke-static {v2, v1}, Lod/a;->a(Lkd/h;Lld/v$a;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lld/v$a;->a(Lld/v;)Lld/v;

    move-result-object v4

    sget-object v5, Lld/m;->n:Landroidx/appcompat/app/m;

    invoke-virtual {v4, v2}, Lld/v;->m(Lkd/h;)V

    iget-object v5, v0, Lld/m;->j:Lmd/a;

    monitor-enter v5
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_20} :catch_37
    .catchall {:try_start_10 .. :try_end_20} :catchall_35

    :try_start_20
    iget-object v6, v0, Lld/m;->g:Ljava/util/LinkedHashMap;

    invoke-interface {v6, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_2e

    invoke-virtual {v0, v4}, Lld/m;->a(Lld/v;)V

    goto :goto_2e

    :catchall_2c
    move-exception v4

    goto :goto_39

    :cond_2e
    :goto_2e
    sget-object v4, Lcc/r;->a:Lcc/r;
    :try_end_30
    .catchall {:try_start_20 .. :try_end_30} :catchall_2c

    :try_start_30
    monitor-exit v5
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_31} :catch_37
    .catchall {:try_start_30 .. :try_end_31} :catchall_35

    :goto_31
    invoke-virtual {v2}, Lkd/h;->a()V

    goto :goto_53

    :catchall_35
    move-exception v0

    goto :goto_59

    :catch_37
    move-exception v4

    goto :goto_3b

    :goto_39
    :try_start_39
    monitor-exit v5

    throw v4
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_3b} :catch_37
    .catchall {:try_start_39 .. :try_end_3b} :catchall_35

    :goto_3b
    :try_start_3b
    new-instance v5, Lld/q;

    invoke-direct {v5, v4}, Lld/q;-><init>(Ljava/lang/Exception;)V

    new-instance v4, Lld/r;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Lld/r;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v0, Lld/m;->j:Lmd/a;

    monitor-enter v1
    :try_end_49
    .catchall {:try_start_3b .. :try_end_49} :catchall_35

    :try_start_49
    iget-object v0, v0, Lld/m;->g:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lld/v$a;
    :try_end_51
    .catchall {:try_start_49 .. :try_end_51} :catchall_56

    :try_start_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_35

    goto :goto_31

    :goto_53
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_56
    move-exception v0

    :try_start_57
    monitor-exit v1

    throw v0
    :try_end_59
    .catchall {:try_start_57 .. :try_end_59} :catchall_35

    :goto_59
    invoke-virtual {v2}, Lkd/h;->a()V

    throw v0
.end method
