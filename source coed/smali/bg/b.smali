###### Class bg.b (bg.b)
.class public final synthetic Lbg/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lbg/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lbg/b;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_172

    const-wide v2, 0x2a3300000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_11
    const-wide v2, 0x107300000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1b
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130417

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_29
    new-instance v0, Lng/c;

    sget-object v2, Log/i;->o:Log/i;

    const-wide v3, 0x1a1500000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300af

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x1a2300000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v0, v2, v3, v4}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_4f
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->g()Z

    move-result v0

    if-eqz v0, :cond_61

    const-wide v2, 0x901a00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6a

    :cond_61
    const-wide v2, 0x902000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_6a
    return-object v0

    :pswitch_6b
    const-wide v2, 0x8a8a00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_75
    const-wide v2, 0x8b1200000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_7f
    const-string v0, "box_mac"

    const-string v1, "box_client"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_8c
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130173

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_9a
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130453

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_a8
    const/16 v0, 0x4e0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_af
    new-instance v0, Lfh/c$b;

    new-instance v1, Lch/b;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lch/b;-><init>(I)V

    invoke-direct {v0, v1}, Lfh/c$b;-><init>(Lpc/l;)V

    new-instance v1, Lfh/c$b;

    new-instance v3, Lcg/f;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Lcg/f;-><init>(I)V

    invoke-direct {v1, v3}, Lfh/c$b;-><init>(Lpc/l;)V

    new-instance v3, Lfh/c$b;

    new-instance v5, Lcg/g;

    invoke-direct {v5, v2}, Lcg/g;-><init>(I)V

    invoke-direct {v3, v5}, Lfh/c$b;-><init>(Lpc/l;)V

    new-instance v5, Lfh/c$b;

    new-instance v6, Lah/z2;

    const/4 v7, 0x3

    invoke-direct {v6, v7}, Lah/z2;-><init>(I)V

    new-instance v8, Lah/d4;

    invoke-direct {v8, v7}, Lah/d4;-><init>(I)V

    invoke-direct {v5, v6, v8}, Lfh/c$b;-><init>(Lpc/l;Lpc/l;)V

    new-instance v6, Lfh/c$b;

    new-instance v8, Lah/v4;

    invoke-direct {v8, v2}, Lah/v4;-><init>(I)V

    new-instance v9, Lah/m5;

    invoke-direct {v9, v4}, Lah/m5;-><init>(I)V

    invoke-direct {v6, v8, v9}, Lfh/c$b;-><init>(Lpc/l;Lpc/l;)V

    new-instance v8, Lfh/c$b;

    new-instance v9, Lah/g4;

    invoke-direct {v9, v7}, Lah/g4;-><init>(I)V

    invoke-direct {v8, v9}, Lfh/c$b;-><init>(Lpc/l;)V

    new-instance v9, Lfh/c$b;

    new-instance v10, Lah/n5;

    invoke-direct {v10, v7}, Lah/n5;-><init>(I)V

    invoke-direct {v9, v10}, Lfh/c$b;-><init>(Lpc/l;)V

    new-instance v10, Lfh/c$b;

    new-instance v11, Lah/o5;

    invoke-direct {v11, v2}, Lah/o5;-><init>(I)V

    new-instance v12, Lbg/d;

    invoke-direct {v12, v2}, Lbg/d;-><init>(I)V

    invoke-direct {v10, v11, v12}, Lfh/c$b;-><init>(Lpc/l;Lpc/l;)V

    new-instance v11, Lfh/c$b;

    new-instance v12, Lah/j;

    invoke-direct {v12, v2}, Lah/j;-><init>(I)V

    new-instance v13, Lah/w2;

    invoke-direct {v13, v4}, Lah/w2;-><init>(I)V

    invoke-direct {v11, v12, v13}, Lfh/c$b;-><init>(Lpc/l;Lpc/l;)V

    const/16 v12, 0x9

    new-array v12, v12, [Lfh/c$b;

    const/4 v13, 0x0

    aput-object v0, v12, v13

    aput-object v1, v12, v2

    aput-object v3, v12, v4

    aput-object v5, v12, v7

    const/4 v0, 0x4

    aput-object v6, v12, v0

    const/4 v0, 0x5

    aput-object v8, v12, v0

    const/4 v0, 0x6

    aput-object v9, v12, v0

    const/4 v0, 0x7

    aput-object v10, v12, v0

    const/16 v0, 0x8

    aput-object v11, v12, v0

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_142
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    sget-object v1, Lbg/f;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpc/l;

    invoke-interface {v2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15c

    :cond_16c
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_172
    .packed-switch 0x0
        :pswitch_142
        :pswitch_af
        :pswitch_a8
        :pswitch_9a
        :pswitch_8c
        :pswitch_7f
        :pswitch_75
        :pswitch_6b
        :pswitch_4f
        :pswitch_29
        :pswitch_1b
        :pswitch_11
    .end packed-switch
.end method
