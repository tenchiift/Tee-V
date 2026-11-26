###### Class jh.z (jh.z)
.class public final synthetic Ljh/z;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Ljh/z;->a:I

    iput-object p1, p0, Ljh/z;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/z;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/z;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p0

    iget v1, v0, Ljh/z;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    packed-switch v1, :pswitch_data_1bc

    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    iget-object v2, v0, Ljh/z;->c:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/y;

    iget-object v3, v0, Ljh/z;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    sget-object v4, Lag/k;->a:Lcc/n;

    new-instance v4, Lah/m3;

    invoke-direct {v4, v1, v2, v3}, Lah/m3;-><init>(Landroid/util/JsonReader;Lkotlin/jvm/internal/y;Ljava/lang/String;)V

    invoke-static {v1, v4}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_24
    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Ljh/z;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v6, v0, Ljh/z;->d:Ljava/lang/Object;

    check-cast v6, Lmg/c;

    sget-object v7, Lwh/a;->a:Lwh/t0;

    if-eqz v7, :cond_95

    iget-object v7, v7, Lwh/t0;->a:Ljava/lang/String;

    if-nez v7, :cond_39

    goto :goto_95

    :cond_39
    sget-object v8, Lxa/j;->a:[Ljava/lang/String;

    const-wide v9, 0x34000000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x34800000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x34f00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Lcc/j;

    invoke-direct {v7, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    new-array v1, v1, [Lcc/j;

    aput-object v10, v1, v4

    aput-object v9, v1, v5

    aput-object v7, v1, v3

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Lzf/a;

    const-wide v3, 0x35400000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v9, 0x35c00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1, v5}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v1, Lah/e4;

    const/4 v3, 0x5

    invoke-direct {v1, v6, v3}, Lah/e4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_97

    :cond_95
    :goto_95
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_97
    return-object v1

    :pswitch_98
    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    check-cast v1, Lah/d5$a;

    iget-object v3, v1, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iget-object v4, v0, Ljh/z;->c:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/y;

    iget-object v5, v0, Ljh/z;->d:Ljava/lang/Object;

    check-cast v5, Loh/k4;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :goto_ab
    iget-object v7, v1, Lah/d5$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c0

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_bc

    goto :goto_c0

    :cond_bc
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ab

    :cond_c0
    :goto_c0
    iget v1, v4, Lkotlin/jvm/internal/y;->a:I

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-eq v1, v3, :cond_dd

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iput v1, v4, Lkotlin/jvm/internal/y;->a:I

    iget-object v1, v5, Loh/k4;->a:Loh/d4;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->h:Lah/d5;

    iget-object v3, v3, Lah/d5;->b:Ljh/j;

    const/4 v4, 0x6

    invoke-static {v1, v3, v2, v4}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    :cond_dd
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e4

    goto :goto_e5

    :cond_e4
    move-object v2, v6

    :goto_e5
    return-object v2

    :pswitch_e6
    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v2, v0, Ljh/z;->c:Ljava/lang/Object;

    check-cast v2, Lng/e;

    iget-object v4, v0, Ljh/z;->d:Ljava/lang/Object;

    check-cast v4, Lpc/a;

    new-instance v5, Lng/a;

    invoke-direct {v5, v4, v3}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v1, v2, v5}, Lph/a;->a(Landroid/app/Activity;Lng/e;Lng/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_fd
    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, Landroid/app/Activity;

    iget-object v1, v0, Ljh/z;->c:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Lng/e;

    iget-object v1, v0, Ljh/z;->d:Ljava/lang/Object;

    move-object v9, v1

    check-cast v9, Lng/h;

    move-object v1, v6

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    instance-of v3, v1, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v3, :cond_133

    iget-object v1, v8, Lng/e;->f:Lng/c;

    new-instance v10, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_11c

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_120

    :cond_11c
    if-eqz v1, :cond_120

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    :cond_120
    :goto_120
    iget-object v1, v8, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v10, v2, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v16, 0x1

    const/16 v17, 0x1e0

    const/4 v7, 0x1

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v6 .. v17}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto :goto_15b

    :cond_133
    instance-of v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_15b

    move-object v7, v6

    check-cast v7, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_13f

    goto :goto_140

    :cond_13f
    move-object v1, v2

    :goto_140
    iget-object v1, v1, Lnh/u;->b:Lng/e;

    invoke-virtual {v1, v8}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_153

    sget-object v1, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v1, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_14f

    move-object v2, v1

    :cond_14f
    invoke-static {v2, v5}, Lvh/h0;->c(Lnh/u;Z)V

    goto :goto_15b

    :cond_153
    const-wide/16 v11, 0x0

    const/16 v13, 0xc

    const/4 v10, 0x0

    invoke-static/range {v7 .. v13}, Lstudio/scillarium/ottnavigator/PlayerActivity;->D(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JI)V

    :cond_15b
    :goto_15b
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15e
    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    check-cast v1, Lkg/c3;

    iget-object v6, v0, Ljh/z;->c:Ljava/lang/Object;

    check-cast v6, Lkg/k;

    iget-object v7, v0, Ljh/z;->d:Ljava/lang/Object;

    check-cast v7, Ljava/util/ArrayList;

    new-instance v8, Lsh/a3;

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    const v10, 0x7f130136

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0xe

    invoke-direct {v8, v9, v4, v2, v10}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v1, Lkg/c3;->a:Ljava/lang/String;

    invoke-static {v8, v2, v3}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v2, v6, Lkg/k;->a:Landroid/app/Activity;

    new-instance v3, Lkg/c0;

    invoke-direct {v3, v6, v5}, Lkg/c0;-><init>(Lkg/k;I)V

    new-instance v5, Lkg/j1;

    invoke-direct {v5, v6, v1, v7, v4}, Lkg/j1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8, v2, v3, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_195
    iget-object v1, v0, Ljh/z;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    iget-object v2, v0, Ljh/z;->c:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/y;

    iget-object v3, v0, Ljh/z;->d:Ljava/lang/Object;

    check-cast v3, Ljh/a0;

    new-instance v6, Ljh/a0$d;

    invoke-direct {v6}, Ljh/a0$d;-><init>()V

    sget-object v7, Lag/k;->a:Lcc/n;

    new-instance v7, Ljh/x;

    invoke-direct {v7, v3, v1, v6, v4}, Ljh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v1, v7}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget v1, v2, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr v1, v5

    iput v1, v2, Lkotlin/jvm/internal/y;->a:I

    iget v2, v6, Ljh/a0$d;->a:I

    if-nez v2, :cond_1bb

    iput v1, v6, Ljh/a0$d;->a:I

    :cond_1bb
    return-object v6

    :pswitch_data_1bc
    .packed-switch 0x0
        :pswitch_195
        :pswitch_15e
        :pswitch_fd
        :pswitch_e6
        :pswitch_98
        :pswitch_24
    .end packed-switch
.end method
