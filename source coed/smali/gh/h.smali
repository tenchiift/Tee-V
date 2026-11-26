###### Class gh.h (gh.h)
.class public final synthetic Lgh/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lgh/h;->a:I

    iput-object p1, p0, Lgh/h;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lgh/h;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_260

    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lxg/c;

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_19

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_31

    :cond_19
    new-instance v4, Lnh/k;

    const/4 p1, 0x7

    invoke-direct {v4, v2, p1}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Lsh/x;

    iget-object p1, v2, Lxg/c;->a:Landroid/app/Activity;

    invoke-direct {v5, p1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Loh/e;

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v6}, Loh/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcc/a;Ljava/lang/Object;I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_31
    return-object p1

    :pswitch_32
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lwh/h;

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_41

    invoke-virtual {v1, v3}, Lwh/h;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_7f

    :cond_41
    new-instance v2, Lkotlin/jvm/internal/w;

    invoke-direct {v2}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    :try_start_4b
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p1
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_51} :catch_67

    :try_start_51
    new-instance v0, Ljh/f;

    invoke-direct {v0, v2, p1, v4}, Ljh/f;-><init>(Lkotlin/jvm/internal/w;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;)V

    invoke-static {p1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_5b
    .catchall {:try_start_51 .. :try_end_5b} :catchall_5f

    :try_start_5b
    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5e} :catch_67

    goto :goto_71

    :catchall_5f
    move-exception v0

    move-object v5, v0

    :try_start_61
    throw v5
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_62

    :catchall_62
    move-exception v0

    :try_start_63
    invoke-static {p1, v5}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_67} :catch_67

    :catch_67
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v5, 0x37300000000L

    invoke-static {v5, v6}, Lxa/j;->a(J)V

    :goto_71
    iget-boolean p1, v2, Lkotlin/jvm/internal/w;->a:Z

    if-eqz p1, :cond_7a

    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Ljava/lang/String;

    :cond_7a
    invoke-virtual {v1, v3}, Lwh/h;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_7f
    return-object p1

    :pswitch_80
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lwg/d;

    check-cast p1, Ljava/io/Reader;

    const-wide v1, 0x3dd700000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_96
    new-instance v1, Lah/g;

    const/4 v2, 0x6

    invoke-direct {v1, v2, p1, v0}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_a1
    .catchall {:try_start_96 .. :try_end_a1} :catchall_a7

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_a7
    move-exception v0

    move-object v1, v0

    :try_start_a9
    throw v1
    :try_end_aa
    .catchall {:try_start_a9 .. :try_end_aa} :catchall_aa

    :catchall_aa
    move-exception v0

    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_af
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Luh/g;

    check-cast p1, Lng/h;

    iget-object v1, v0, Luh/g;->f:Luh/d;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    iget-object v3, p1, Lng/h;->a:Ljava/lang/String;

    invoke-static {v2, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v2

    if-nez v2, :cond_c7

    goto :goto_127

    :cond_c7
    invoke-virtual {p1}, Lng/h;->u()J

    move-result-wide v3

    invoke-virtual {p1}, Lng/h;->v()J

    move-result-wide v5

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    cmp-long v9, v3, v7

    if-gtz v9, :cond_ec

    cmp-long v3, v7, v5

    if-gtz v3, :cond_ec

    iget-object p1, v0, Luh/g;->c:Lsh/e4;

    iget-object v0, v1, Luh/d;->d:Lng/c;

    if-nez v0, :cond_e8

    iget-object v0, v2, Lng/e;->f:Lng/c;

    :cond_e8
    invoke-virtual {p1, v2, v0}, Lsh/e4;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_127

    :cond_ec
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    invoke-virtual {p1}, Lng/h;->v()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_122

    sget-object v3, Lah/r0;->a:Lah/r0$b;

    iget-object v3, v0, Luh/g;->a:Landroid/app/Activity;

    invoke-virtual {p1}, Lng/h;->A()Lfg/c;

    move-result-object p1

    invoke-static {v3, v2, p1}, Lah/r0;->b(Landroid/app/Activity;Lng/e;Lfg/c;)Lcc/j;

    move-result-object p1

    if-eqz p1, :cond_127

    iget-object v2, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lfg/c;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Lng/e;

    iget-object v0, v0, Luh/g;->d:Lhh/q;

    new-instance v3, Lng/h;

    invoke-direct {v3, v2}, Lng/h;-><init>(Lfg/c;)V

    iget-object v1, v1, Luh/d;->d:Lng/c;

    if-nez v1, :cond_11e

    iget-object v1, p1, Lng/e;->f:Lng/c;

    :cond_11e
    invoke-virtual {v0, v3, p1, v1}, Lhh/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_127

    :cond_122
    iget-object v0, v0, Luh/g;->e:Lah/s4;

    invoke-virtual {v0, p1}, Lah/s4;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_127
    :goto_127
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_12a
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Log/i0;

    iget-object p1, v0, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_139

    move-object v3, p1

    :cond_139
    invoke-virtual {v3, v2}, Log/i0;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_13f
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Loh/d4;

    check-cast p1, Ljh/j;

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_14a

    goto :goto_14b

    :cond_14a
    move-object v1, v3

    :goto_14b
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_15c

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_156

    goto :goto_157

    :cond_156
    move-object v1, v3

    :goto_157
    const/16 v2, 0xe

    invoke-static {v1, p1, v3, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_15c
    invoke-virtual {v0, p1}, Loh/d4;->Y(Ljh/j;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_162
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Loh/p3;

    check-cast p1, Lng/c;

    new-instance v2, Lsh/x;

    iget-object v3, v0, Loh/p3;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v3, Loh/m3;

    invoke-direct {v3, p1, v2, v0, v1}, Loh/m3;-><init>(Lng/c;Lsh/x;Loh/p3;Z)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_17a
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    check-cast p1, Lsh/h$c;

    iget-boolean v0, v0, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_188
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    check-cast p1, Ljava/lang/String;

    sget-object v3, Lkg/g3;->d0:Lkg/g3;

    invoke-virtual {v3, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19e

    invoke-static {v0, v2}, Lkg/v0;->g(Landroid/app/Activity;Z)V

    const/4 v1, 0x1

    :cond_19e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_1a3
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lag/n;

    check-cast p1, Ljh/e0;

    iget v1, p1, Ljh/e0;->a:I

    invoke-virtual {v0, v1}, Lag/n;->d(I)V

    iget v1, p1, Ljh/e0;->b:I

    invoke-virtual {v0, v1}, Lag/n;->d(I)V

    iget-object v1, p1, Ljh/e0;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget v1, p1, Ljh/e0;->d:I

    int-to-short v1, v1

    iget-object v2, v0, Lag/n;->a:Loe/i;

    invoke-virtual {v2, v1}, Loe/i;->s(S)V

    iget v1, p1, Ljh/e0;->e:I

    int-to-short v1, v1

    invoke-virtual {v2, v1}, Loe/i;->s(S)V

    iget v1, p1, Ljh/e0;->f:I

    int-to-short v1, v1

    invoke-virtual {v2, v1}, Loe/i;->s(S)V

    iget-object v1, p1, Ljh/e0;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Ljh/e0;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Ljh/e0;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object p1, p1, Ljh/e0;->j:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lag/n;->e(Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1e3
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/i;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_1f0

    move-object v3, v0

    :cond_1f0
    new-instance v0, Lxg/b;

    invoke-direct {v0, p1}, Lxg/b;-><init>(Ljava/lang/String;)V

    iput-object v0, v3, Lstudio/scillarium/ottnavigator/f$a;->g:Lxg/b;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1fa
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/f;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_236

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    long-to-double v8, v6

    mul-double v4, v4, v8

    double-to-long v4, v4

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    sget-object p1, Lkg/g3;->o3:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v8

    long-to-int p1, v8

    int-to-long v8, p1

    mul-long v8, v8, v6

    div-long/2addr v4, v8

    long-to-int p1, v4

    if-nez p1, :cond_224

    goto :goto_22b

    :cond_224
    new-instance v3, Lng/f;

    const-wide/16 v4, 0x0

    invoke-direct {v3, p1, v4, v5}, Lng/f;-><init>(IJ)V

    :goto_22b
    iput-object v3, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->l()V

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->f()V

    :cond_236
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_239
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    check-cast p1, Lag/z$a;

    iget-object v1, p1, Lag/z$a;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object p1, p1, Lag/z$a;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_24d
    iget-object v0, p0, Lgh/h;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_260
    .packed-switch 0x0
        :pswitch_24d
        :pswitch_239
        :pswitch_1fa
        :pswitch_1e3
        :pswitch_1a3
        :pswitch_188
        :pswitch_17a
        :pswitch_162
        :pswitch_13f
        :pswitch_12a
        :pswitch_af
        :pswitch_80
        :pswitch_32
    .end packed-switch
.end method
