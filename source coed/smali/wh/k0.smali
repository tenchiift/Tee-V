###### Class wh.k0 (wh.k0)
.class public final Lwh/k0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lwh/e$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;Lwh/e$a;)V
    .registers 7

    const-wide v0, 0x47700000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x47b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0;->a:Landroid/app/Activity;

    iput-object p2, p0, Lwh/k0;->b:Lpc/a;

    iput-object p3, p0, Lwh/k0;->c:Lwh/e$a;

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance p3, Lwh/l0;

    invoke-direct {p3, p0}, Lwh/l0;-><init>(Lwh/k0;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_3d

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3d
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p3, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 35

    move-object/from16 v3, p0

    const/16 v0, 0x2a

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v7

    sget-object v8, Lxa/j;->a:[Ljava/lang/String;

    if-eqz p4, :cond_23

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13006c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x4f900000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_21
    move-object v9, v0

    goto :goto_39

    :cond_23
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130065

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x50900000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_21

    :goto_39
    new-instance v10, Lsh/h;

    new-instance v0, Lah/d0;

    const/16 v1, 0x11

    invoke-direct {v0, v3, v1}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const/4 v1, 0x4

    invoke-direct {v10, v9, v0, v1}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v0, Lwh/p0;->a:Lwh/s0;

    const/16 v28, 0x0

    if-eqz v0, :cond_4d

    goto :goto_4f

    :cond_4d
    move-object/from16 v0, v28

    :goto_4f
    iget-boolean v0, v0, Lwh/s0;->a:Z

    const v1, 0x7f130445

    if-nez v0, :cond_68

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x51900000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_66
    move-object v11, v0

    goto :goto_a5

    :cond_68
    const v0, 0x7f130186

    if-eqz p4, :cond_7e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x52900000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_66

    :cond_7e
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x53900000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x54900000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v2, " / "

    invoke-static {v0, v2, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_66

    :goto_a5
    const v12, 0x7f1304f1

    if-nez p1, :cond_bf

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x55900000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v12, v0

    :goto_bb
    const v13, 0x7f1304f1

    goto :goto_c2

    :cond_bf
    move-object/from16 v12, p1

    goto :goto_bb

    :goto_c2
    new-instance v0, Lwh/i0;

    move-object/from16 v2, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v4, p4

    move-object v1, v11

    invoke-direct/range {v0 .. v6}, Lwh/i0;-><init>(Ljava/lang/String;Ljava/lang/String;Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V

    move v1, v4

    const v27, 0xfffc

    const v4, 0x7f1304f1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v0

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v11, 0x7f1303e5

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v12, 0x56900000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v29, 0x0

    if-eqz v5, :cond_138

    new-instance v12, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v13, 0x0

    :goto_114
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v14

    if-ge v13, v14, :cond_123

    invoke-virtual {v5, v13}, Ljava/lang/String;->charAt(I)C

    invoke-virtual {v12, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_114

    :cond_123
    const-wide v13, 0x57800000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0x0

    const/16 v17, 0x3e

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_14a

    :cond_138
    sget-object v12, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x57a00000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_14a
    new-instance v4, Lnh/r;

    invoke-direct {v4, v3, v1, v2, v6}, Lnh/r;-><init>(Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V

    const v27, 0xfffc

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v11, v0

    move-object/from16 v26, v4

    const v0, 0x7f1303e5

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    if-eqz v1, :cond_1dd

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x58a00000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz v6, :cond_1b6

    new-instance v14, Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v14, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v0, 0x0

    :goto_192
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_1a1

    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_192

    :cond_1a1
    const-wide v12, 0x59900000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const/16 v18, 0x0

    const/16 v19, 0x3e

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v28

    :cond_1b6
    move-object/from16 v12, v28

    new-instance v0, Ljh/u;

    const/4 v4, 0x5

    invoke-direct {v0, v3, v2, v5, v4}, Ljh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v27, 0xfffc

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v0

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1dd
    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v3, Lwh/k0;->a:Landroid/app/Activity;

    if-eqz v0, :cond_24c

    if-eqz v2, :cond_24c

    if-nez v4, :cond_1f3

    if-nez v1, :cond_24c

    :cond_1f3
    sget-boolean v5, Lvh/m1;->a:Z

    filled-new-array {v9, v0}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v11

    const v5, 0x7f040087

    invoke-static {v5, v6}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v14

    const v5, 0x7f04027b

    invoke-static {v5, v6}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v13

    new-instance v5, Luc/f;

    const/4 v7, 0x1

    invoke-direct {v5, v7, v7, v7}, Luc/d;-><init>(III)V

    const/4 v15, 0x0

    const/16 v17, 0x70

    const-string v12, " "

    move-object/from16 v16, v5

    invoke-static/range {v11 .. v17}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v11

    new-instance v7, Lgg/a;

    const/16 v5, 0x52

    invoke-direct {v7, v5}, Lgg/a;-><init>(I)V

    new-instance v26, Lwh/j0;

    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v0

    move-object/from16 v0, v26

    invoke-direct/range {v0 .. v5}, Lwh/j0;-><init>(ZLjava/lang/String;Ljava/lang/String;Lwh/k0;Ljava/lang/String;)V

    const v27, 0xffde

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v16, v7

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_24c
    invoke-virtual {v10, v6}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final b()V
    .registers 27

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130065

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x48700000000L

    sget-object v6, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v4, v0, Lwh/k0;->b:Lpc/a;

    const/4 v5, 0x4

    invoke-direct {v1, v2, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lwh/p0;->a:Lwh/s0;

    const/4 v4, 0x0

    if-eqz v2, :cond_27

    goto :goto_28

    :cond_27
    move-object v2, v4

    :goto_28
    iget-boolean v2, v2, Lwh/s0;->a:Z

    if-eqz v2, :cond_6c

    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v2

    if-nez v2, :cond_6c

    const v2, 0x7f1304bc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x49700000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x2

    invoke-static {v1, v2, v4, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const v2, 0x7f1304bd

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x4a700000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v2, v4, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const-wide v7, 0x4b600000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lsh/h;->f:Ljava/lang/String;

    :cond_6c
    sget-object v2, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xf

    iget-object v7, v0, Lwh/k0;->a:Landroid/app/Activity;

    if-eqz v2, :cond_f2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x4b900000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v9, Lvh/m1;->a:Z

    filled-new-array {v8, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v8

    const v2, 0x7f040087

    invoke-static {v2, v7}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v11

    const v2, 0x7f04027b

    invoke-static {v2, v7}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v10

    new-instance v13, Luc/f;

    const/4 v2, 0x1

    invoke-direct {v13, v2, v2, v2}, Luc/d;-><init>(III)V

    const/4 v12, 0x0

    const/16 v14, 0x70

    const-string v9, " "

    invoke-static/range {v8 .. v14}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v2

    move-object v8, v7

    new-instance v7, Lgg/a;

    const/16 v9, 0x52

    invoke-direct {v7, v9}, Lgg/a;-><init>(I)V

    new-instance v9, Lah/v2;

    invoke-direct {v9, v0, v5}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffde

    const v10, 0x7f130065

    const/4 v3, 0x0

    move-object v11, v4

    const/4 v4, 0x0

    const/16 v12, 0xf

    const/4 v5, 0x0

    move-object v13, v6

    const/4 v6, 0x0

    move-object v14, v8

    const/4 v8, 0x0

    move-object/from16 v17, v9

    const/4 v9, 0x0

    const v15, 0x7f130065

    const/4 v10, 0x0

    move-object/from16 v16, v11

    const/4 v11, 0x0

    const/16 v19, 0xf

    const/4 v12, 0x0

    move-object/from16 v20, v13

    const/4 v13, 0x0

    move-object/from16 v21, v14

    const/4 v14, 0x0

    const v22, 0x7f130065

    const/4 v15, 0x0

    move-object/from16 v23, v16

    const/16 v16, 0x0

    move-object/from16 v25, v20

    move-object/from16 v24, v21

    const v0, 0x7f130065

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_fb

    :cond_f2
    move-object/from16 v23, v4

    move-object/from16 v25, v6

    move-object/from16 v24, v7

    const v0, 0x7f130065

    :goto_fb
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x4c900000000L

    move-object/from16 v0, v25

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Lgg/a;

    const/16 v3, 0x53

    invoke-direct {v7, v3}, Lgg/a;-><init>(I)V

    new-instance v9, Lgg/a;

    const/16 v3, 0x18

    invoke-direct {v9, v3}, Lgg/a;-><init>(I)V

    new-instance v4, Lah/y0;

    const/16 v5, 0x10

    move-object/from16 v6, p0

    invoke-direct {v4, v6, v5}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    const v18, 0xff5e

    const/16 v5, 0x18

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/16 v8, 0x18

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v10, 0x18

    const/4 v8, 0x0

    const/16 v11, 0x18

    const/4 v10, 0x0

    const/16 v12, 0x18

    const/4 v11, 0x0

    const/16 v13, 0x18

    const/4 v12, 0x0

    const/16 v14, 0x18

    const/4 v13, 0x0

    const/16 v15, 0x18

    const/4 v14, 0x0

    const/16 v16, 0x18

    const/4 v15, 0x0

    const/16 v19, 0x18

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v4, Lwh/p0;->a:Lwh/s0;

    if-eqz v4, :cond_152

    goto :goto_154

    :cond_152
    move-object/from16 v4, v23

    :goto_154
    iget-boolean v2, v4, Lwh/s0;->a:Z

    if-eqz v2, :cond_1a9

    const v2, 0x7f13006c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x4d900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v3, 0x7f13050b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x4e900000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Lgg/a;

    const/16 v0, 0x51

    invoke-direct {v7, v0}, Lgg/a;-><init>(I)V

    new-instance v9, Lgg/a;

    const/16 v15, 0x18

    invoke-direct {v9, v15}, Lgg/a;-><init>(I)V

    new-instance v0, Lah/a1;

    const/16 v12, 0xf

    move-object/from16 v4, p0

    invoke-direct {v0, v4, v12}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const v18, 0xff5c

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1a9
    move-object/from16 v8, v24

    invoke-virtual {v1, v8}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class wh.k0.a (wh.k0$a)
.class public final Lwh/k0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/k0;


# direct methods
.method public constructor <init>(Lwh/k0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0$a;->a:Lwh/k0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lwh/k0$a;->a:Lwh/k0;

    iget-object v0, v0, Lwh/k0;->c:Lwh/e$a;

    invoke-virtual {v0}, Lwh/e$a;->invoke()Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.k0.b (wh.k0$b)
.class public final Lwh/k0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/k0;


# direct methods
.method public constructor <init>(Lwh/k0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0$b;->a:Lwh/k0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lwh/k0$b;->a:Lwh/k0;

    const/4 v1, 0x0

    :try_start_3
    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v0, Lwh/k0;->a:Landroid/app/Activity;

    sget-object v3, Lxa/j;->a:[Ljava/lang/String;

    const-wide v4, 0x8dc00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-virtual {v0}, Lwh/k0;->b()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.k0.c (wh.k0$c)
.class public final Lwh/k0$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/k0;


# direct methods
.method public constructor <init>(Lwh/k0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0$c;->a:Lwh/k0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lwh/k0$c;->a:Lwh/k0;

    iget-object v0, v0, Lwh/k0;->c:Lwh/e$a;

    invoke-virtual {v0}, Lwh/e$a;->invoke()Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.k0.d (wh.k0$d)
.class public final Lwh/k0$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/k0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lwh/k0;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0$d;->a:Lwh/k0;

    iput-object p2, p0, Lwh/k0$d;->b:Ljava/lang/String;

    iput-object p3, p0, Lwh/k0$d;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lwh/k0$d;->a:Lwh/k0;

    const/4 v1, 0x0

    :try_start_3
    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v0, Lwh/k0;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1302ef

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v5, 0x5ee00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f1304f1

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x5fe00000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    iget-object v2, p0, Lwh/k0$d;->b:Ljava/lang/String;

    iget-object v3, p0, Lwh/k0$d;->c:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v1, v4}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_55} :catch_56

    return-void

    :catch_56
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.k0.e (wh.k0$e)
.class public final Lwh/k0$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/k0;


# direct methods
.method public constructor <init>(Lwh/k0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0$e;->a:Lwh/k0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lwh/k0$e;->a:Lwh/k0;

    iget-object v0, v0, Lwh/k0;->c:Lwh/e$a;

    invoke-virtual {v0}, Lwh/e$a;->invoke()Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.k0.f (wh.k0$f)
.class public final Lwh/k0$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/k0;


# direct methods
.method public constructor <init>(Lwh/k0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/k0$f;->a:Lwh/k0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lwh/k0$f;->a:Lwh/k0;

    const/4 v1, 0x0

    :try_start_3
    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v0, Lwh/k0;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1302ef

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v5, 0x62700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f1304f1

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x63700000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-virtual {v0}, Lwh/k0;->b()V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_50} :catch_51

    return-void

    :catch_51
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.i0 (wh.i0)
.class public final synthetic Lwh/i0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lwh/k0;

.field public final synthetic d:Z

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/i0;->a:Ljava/lang/String;

    iput-object p2, p0, Lwh/i0;->b:Ljava/lang/String;

    iput-object p3, p0, Lwh/i0;->c:Lwh/k0;

    iput-boolean p4, p0, Lwh/i0;->d:Z

    iput-object p5, p0, Lwh/i0;->e:Ljava/lang/String;

    iput-object p6, p0, Lwh/i0;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    new-instance v0, Lsh/a3;

    const/4 v1, 0x0

    const/16 v2, 0xe

    iget-object v3, p0, Lwh/i0;->a:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    const/4 v1, 0x2

    iget-object v2, p0, Lwh/i0;->b:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v1, p0, Lwh/i0;->c:Lwh/k0;

    iget-object v2, v1, Lwh/k0;->a:Landroid/app/Activity;

    new-instance v3, Lah/q1;

    const/16 v4, 0xb

    invoke-direct {v3, v1, v4}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Lwh/h0;

    iget-boolean v5, p0, Lwh/i0;->d:Z

    iget-object v6, p0, Lwh/i0;->e:Ljava/lang/String;

    iget-object v7, p0, Lwh/i0;->f:Ljava/lang/String;

    invoke-direct {v4, v1, v5, v6, v7}, Lwh/h0;-><init>(Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3, v4}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class wh.h0 (wh.h0)
.class public final synthetic Lwh/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lwh/k0;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/h0;->a:Lwh/k0;

    iput-boolean p2, p0, Lwh/h0;->b:Z

    iput-object p3, p0, Lwh/h0;->c:Ljava/lang/String;

    iput-object p4, p0, Lwh/h0;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x59a00000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lwh/h0;->a:Lwh/k0;

    iget-object v1, p0, Lwh/h0;->c:Ljava/lang/String;

    iget-object v2, p0, Lwh/h0;->d:Ljava/lang/String;

    iget-boolean v3, p0, Lwh/h0;->b:Z

    invoke-virtual {v0, p1, v1, v2, v3}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class wh.j0 (wh.j0)
.class public final synthetic Lwh/j0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lwh/k0;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(ZLjava/lang/String;Ljava/lang/String;Lwh/k0;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lwh/j0;->a:Z

    iput-object p2, p0, Lwh/j0;->b:Ljava/lang/String;

    iput-object p3, p0, Lwh/j0;->c:Ljava/lang/String;

    iput-object p4, p0, Lwh/j0;->d:Lwh/k0;

    iput-object p5, p0, Lwh/j0;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget-boolean v0, p0, Lwh/j0;->a:Z

    iget-object v1, p0, Lwh/j0;->b:Ljava/lang/String;

    iget-object v2, p0, Lwh/j0;->c:Ljava/lang/String;

    iget-object v3, p0, Lwh/j0;->d:Lwh/k0;

    iget-object v4, p0, Lwh/j0;->e:Ljava/lang/String;

    sget-object v5, Lxa/j;->a:[Ljava/lang/String;

    if-eqz v0, :cond_69

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v3, Lwh/k0;->a:Landroid/app/Activity;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1303e6

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x5c400000000L

    invoke-static {v7, v8, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {v0, v6, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    const/4 v0, 0x1

    invoke-virtual {v3, v4, v1, v2, v0}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_38
    new-instance v0, Ljh/x;

    const/4 v2, 0x2

    invoke-direct {v0, v4, v1, v3, v2}, Ljh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v2, Lwh/a;->a:Lwh/t0;

    new-instance v2, Lah/b0;

    const/16 v3, 0x9

    invoke-direct {v2, v0, v3}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    const-wide v6, 0x19200000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x19800000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x1a100000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Loh/d1;

    const/4 v3, 0x5

    invoke-direct {v0, v4, v1, v2, v3}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    goto :goto_7f

    :cond_69
    new-instance v0, Ldh/i;

    const/16 v2, 0xf

    invoke-direct {v0, v3, v2}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Loh/d1;

    const/16 v5, 0x8

    invoke-direct {v2, v3, v4, v1, v5}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v3, Lwh/m0;

    invoke-direct {v3, v4, v1, v0, v2}, Lwh/m0;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V

    invoke-static {v4, v1, v3}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    :goto_7f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
