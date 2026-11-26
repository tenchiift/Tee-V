###### Class jh.u (jh.u)
.class public final synthetic Ljh/u;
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

    iput p4, p0, Ljh/u;->a:I

    iput-object p1, p0, Ljh/u;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/u;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/u;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Ljh/u;->a:I

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v8, 0x0

    packed-switch v1, :pswitch_data_1ec

    iget-object v1, v0, Ljh/u;->b:Ljava/lang/Object;

    check-cast v1, Lwh/k0;

    iget-object v2, v0, Ljh/u;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v0, Ljh/u;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    new-instance v4, Lsh/a3;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v9, 0x7f1303e5

    invoke-virtual {v5, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v9, 0x5b400000000L

    sget-object v11, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v9, v10, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v4, v5, v8, v7, v6}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v5, v1, Lwh/k0;->a:Landroid/app/Activity;

    new-instance v7, Lah/m2;

    const/16 v8, 0x17

    invoke-direct {v7, v1, v8}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lfh/f;

    invoke-direct {v8, v1, v2, v3, v6}, Lfh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v5, v7, v8}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_48
    iget-object v1, v0, Ljh/u;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v7, v0, Ljh/u;->c:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v9, v0, Ljh/u;->d:Ljava/lang/Object;

    check-cast v9, Lah/m2;

    sget-object v10, Lwh/a;->a:Lwh/t0;

    if-eqz v10, :cond_be

    iget-object v10, v10, Lwh/t0;->a:Ljava/lang/String;

    if-nez v10, :cond_5d

    goto :goto_be

    :cond_5d
    new-instance v11, Lzf/a;

    sget-object v12, Lxa/j;->a:[Ljava/lang/String;

    const-wide v13, 0x2c600000000L

    invoke-static {v13, v14, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-wide v14, 0x2ce00000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x2

    const/16 v16, 0x1

    const-wide v4, 0x2d500000000L

    invoke-static {v4, v5, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v10, v9

    const/4 v4, 0x0

    const-wide v8, 0x2dd00000000L

    invoke-static {v8, v9, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v8, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v1, v5

    const/4 v8, 0x0

    const-wide v4, 0x2e400000000L

    invoke-static {v4, v5, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v3, v3, [Lcc/j;

    aput-object v1, v3, v8

    aput-object v9, v3, v16

    aput-object v5, v3, v15

    invoke-static {v3}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v11, v13, v14, v2, v1}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    new-instance v1, Lnh/k;

    invoke-direct {v1, v10, v6}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v11}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_c0

    :cond_be
    :goto_be
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_c0
    return-object v1

    :pswitch_c1
    iget-object v1, v0, Ljh/u;->b:Ljava/lang/Object;

    check-cast v1, Lth/m;

    iget-object v2, v0, Ljh/u;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    iget-object v3, v0, Ljh/u;->d:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    iget-object v1, v1, Lth/m;->d:Lth/m$a;

    iget-object v4, v1, Lth/m$a;->h:Lmh/p;

    if-eqz v4, :cond_d4

    goto :goto_d5

    :cond_d4
    move-object v4, v7

    :goto_d5
    invoke-static {v3}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v2, v7}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v1, v1, Lth/m$a;->h:Lmh/p;

    if-eqz v1, :cond_e5

    move-object v7, v1

    :cond_e5
    invoke-virtual {v7}, Lmh/p;->e()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_eb
    const/4 v15, 0x2

    const/16 v16, 0x1

    iget-object v1, v0, Ljh/u;->b:Ljava/lang/Object;

    check-cast v1, Log/o;

    iget-object v4, v0, Ljh/u;->c:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v0, Ljh/u;->d:Ljava/lang/Object;

    check-cast v5, Loh/s2;

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    iget-object v9, v1, Log/o;->c:Log/n;

    iget-object v10, v1, Log/o;->b:Lpc/a;

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    if-eqz v9, :cond_14a

    const/4 v11, 0x1

    if-ne v9, v11, :cond_144

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lsh/h;

    invoke-interface {v10}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    new-instance v8, Lah/r2;

    const/16 v9, 0xa

    invoke-direct {v8, v5, v9}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v3, v4, v8, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v2, v5, Loh/s2;->V:Loh/s2$a;

    if-nez v2, :cond_12b

    const-wide v8, 0x6e2f00000000L

    invoke-static {v8, v9, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_12c

    :cond_12b
    move-object v7, v2

    :goto_12c
    iget-object v2, v7, Loh/s2$a;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v5}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-wide v4, 0x6e3100000000L

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    goto :goto_175

    :cond_144
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_14a
    new-instance v2, Lsh/a3;

    invoke-interface {v10}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const/16 v10, 0xe

    invoke-direct {v2, v9, v8, v7, v10}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    invoke-static {v2, v4, v15}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    const-wide v8, 0x6edb00000000L

    invoke-static {v8, v9, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lah/c5;

    const/16 v8, 0x8

    invoke-direct {v6, v5, v8}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lbg/e;

    invoke-direct {v8, v4, v5, v1, v3}, Lbg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v7, v6, v8}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    :goto_175
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_178
    iget-object v1, v0, Ljh/u;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v0, Ljh/u;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    iget-object v3, v0, Ljh/u;->d:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    sget-object v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v1, v2}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_18f
    iget-object v1, v0, Ljh/u;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    iget-object v2, v0, Ljh/u;->c:Ljava/lang/Object;

    check-cast v2, Ljh/a0;

    iget-object v3, v0, Ljh/u;->d:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/y;

    new-instance v4, Ljh/a0$a;

    invoke-direct {v4}, Ljh/a0$a;-><init>()V

    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v5

    if-nez v5, :cond_1a9

    const/4 v5, -0x1

    :goto_1a7
    const/4 v11, 0x1

    goto :goto_1b2

    :cond_1a9
    sget-object v6, Ljh/a0$e;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v5, v6, v5

    goto :goto_1a7

    :goto_1b2
    if-eq v5, v11, :cond_1d2

    const/4 v15, 0x2

    if-eq v5, v15, :cond_1bd

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1dc

    :cond_1bd
    sget-object v5, Lag/k;->a:Lcc/n;

    const-string v5, "episodes"

    iget-object v2, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v1, v5, v2}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Ljh/a0$a;->g:Ljava/lang/String;

    goto :goto_1dc

    :cond_1d2
    sget-object v5, Lag/k;->a:Lcc/n;

    new-instance v5, Ljh/y;

    invoke-direct {v5, v2, v1, v4}, Ljh/y;-><init>(Ljh/a0;Landroid/util/JsonReader;Ljh/a0$a;)V

    invoke-static {v1, v5}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    :goto_1dc
    iget v1, v3, Lkotlin/jvm/internal/y;->a:I

    const/16 v16, 0x1

    add-int/lit8 v1, v1, 0x1

    iput v1, v3, Lkotlin/jvm/internal/y;->a:I

    iget v2, v4, Ljh/a0$a;->a:I

    if-nez v2, :cond_1ea

    iput v1, v4, Ljh/a0$a;->a:I

    :cond_1ea
    return-object v4

    nop

    :pswitch_data_1ec
    .packed-switch 0x0
        :pswitch_18f
        :pswitch_178
        :pswitch_eb
        :pswitch_c1
        :pswitch_48
    .end packed-switch
.end method

###### Class jh.y (jh.y)
.class public final synthetic Ljh/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljh/a0;

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Ljh/a0$a;


# direct methods
.method public synthetic constructor <init>(Ljh/a0;Landroid/util/JsonReader;Ljh/a0$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/y;->a:Ljh/a0;

    iput-object p2, p0, Ljh/y;->b:Landroid/util/JsonReader;

    iput-object p3, p0, Ljh/y;->c:Ljh/a0$a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Ljh/y;->b:Landroid/util/JsonReader;

    invoke-static {p1, v0}, Ljh/a0;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget-object v2, p0, Ljh/y;->a:Ljh/a0;

    iget-object v3, p0, Ljh/y;->c:Ljh/a0$a;

    sparse-switch v1, :sswitch_data_128

    goto/16 :goto_118

    :sswitch_1a
    const-string v1, "drmdata"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    goto/16 :goto_118

    :cond_24
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->j:Ljava/lang/String;

    goto/16 :goto_124

    :sswitch_34
    const-string v1, "headers"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    goto/16 :goto_118

    :cond_3e
    sget-object v1, Lfh/g;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lfh/g$a;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->k:Ljava/util/HashMap;

    goto/16 :goto_124

    :sswitch_4a
    const-string v1, "video"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_54

    goto/16 :goto_118

    :cond_54
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->g:Ljava/lang/String;

    goto/16 :goto_124

    :sswitch_68
    const-string v1, "part"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_72

    goto/16 :goto_118

    :cond_72
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v3, Ljh/a0$a;->b:I

    goto/16 :goto_124

    :sswitch_7a
    const-string v1, "name"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_84

    goto/16 :goto_118

    :cond_84
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->c:Ljava/lang/String;

    goto/16 :goto_124

    :sswitch_98
    const-string v1, "info"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a2

    goto/16 :goto_118

    :cond_a2
    new-instance p1, Ljh/a0$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lah/u4;

    const/4 v4, 0x2

    invoke-direct {v1, v2, v0, p1, v4}, Lah/u4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iput-object p1, v3, Ljh/a0$a;->d:Ljh/a0$b;

    goto/16 :goto_124

    :sswitch_b4
    const-string v1, "drm"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bd

    goto :goto_118

    :cond_bd
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->h:Ljava/lang/String;

    goto :goto_124

    :sswitch_cc
    const-string v1, "source_format"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d5

    goto :goto_118

    :cond_d5
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lqg/c$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->f:Ljava/lang/String;

    goto :goto_124

    :sswitch_e4
    const-string v1, "runtime_attr_url"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ed

    goto :goto_118

    :cond_ed
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->e:Ljava/lang/String;

    goto :goto_124

    :sswitch_f8
    const-string v1, "drmkey"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_101

    goto :goto_118

    :cond_101
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Ljh/a0$a;->i:Ljava/lang/String;

    goto :goto_124

    :sswitch_110
    const-string v1, "episode"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11e

    :goto_118
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_124

    :cond_11e
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v3, Ljh/a0$a;->a:I

    :goto_124
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :sswitch_data_128
    .sparse-switch
        -0x5c0e4205 -> :sswitch_110
        -0x4ee1bfa0 -> :sswitch_f8
        -0x4671dd58 -> :sswitch_e4
        -0x7c5b765 -> :sswitch_cc
        0x1859f -> :sswitch_b4
        0x3164ae -> :sswitch_98
        0x337a8b -> :sswitch_7a
        0x3463f3 -> :sswitch_68
        0x6b0147b -> :sswitch_4a
        0x2f676f86 -> :sswitch_34
        0x72a68dc9 -> :sswitch_1a
    .end sparse-switch
.end method
