###### Class wh.e (wh.e)
.class public final Lwh/e;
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


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    const-wide v0, 0x64c00000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e;->a:Landroid/app/Activity;

    iput-object p2, p0, Lwh/e;->b:Lpc/a;

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v0, Lwh/e$i;

    invoke-direct {v0, p0}, Lwh/e$i;-><init>(Lwh/e;)V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_33

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_33
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 32

    move-object/from16 v3, p0

    move-object/from16 v0, p1

    move-object/from16 v5, p2

    move-object/from16 v1, p3

    const/16 v2, 0x2a

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    new-instance v6, Lsh/h;

    sget-object v7, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v7}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lwh/b;

    const/4 v9, 0x1

    invoke-direct {v8, v3, v9}, Lwh/b;-><init>(Lwh/e;I)V

    const/4 v9, 0x4

    invoke-direct {v6, v7, v8, v9}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f1303e5

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v9, 0x75b00000000L

    sget-object v11, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v9, v10, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v24, 0x0

    const/16 v25, 0x0

    if-eqz v0, :cond_6a

    new-instance v12, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    invoke-direct {v12, v9}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v9, 0x0

    :goto_47
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_56

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_47

    :cond_56
    const-wide v9, 0x76a00000000L

    invoke-static {v9, v10, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0x0

    const/16 v17, 0x3e

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_6c

    :cond_6a
    move-object/from16 v9, v24

    :goto_6c
    new-instance v10, Loh/d1;

    const/4 v12, 0x6

    invoke-direct {v10, v3, v5, v1, v12}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v23, 0xfffc

    move-object v8, v9

    const v12, 0x7f1303e5

    const/4 v9, 0x0

    move-object/from16 v22, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    const v14, 0x7f1303e5

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    const v16, 0x7f1303e5

    const/4 v14, 0x0

    move-object/from16 v17, v15

    const/4 v15, 0x0

    const v18, 0x7f1303e5

    const/16 v16, 0x0

    move-object/from16 v19, v17

    const/16 v17, 0x0

    const v20, 0x7f1303e5

    const/16 v18, 0x0

    move-object/from16 v21, v19

    const/16 v19, 0x0

    const v26, 0x7f1303e5

    const/16 v20, 0x0

    move-object/from16 v27, v21

    const/16 v21, 0x0

    move-object/from16 v2, v27

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f130141

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v9, 0x76c00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v6, v7}, Lsh/h;->i(Ljava/lang/String;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v12, 0x7f1303e5

    invoke-virtual {v7, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v9, 0x77c00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz v5, :cond_105

    new-instance v11, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    invoke-direct {v11, v9}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v9, 0x0

    :goto_e3
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_f2

    invoke-virtual {v5, v9}, Ljava/lang/String;->charAt(I)C

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_e3

    :cond_f2
    const-wide v9, 0x78b00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v15, 0x0

    const/16 v16, 0x3e

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v9

    goto :goto_107

    :cond_105
    move-object/from16 v9, v24

    :goto_107
    new-instance v10, Lag/i;

    const/16 v11, 0xa

    invoke-direct {v10, v3, v0, v1, v11}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v23, 0xfffc

    move-object v8, v9

    const v11, 0x7f130141

    const/4 v9, 0x0

    move-object/from16 v22, v10

    const/4 v10, 0x0

    const v12, 0x7f130141

    const/4 v11, 0x0

    const v13, 0x7f130141

    const/4 v12, 0x0

    const v14, 0x7f130141

    const/4 v13, 0x0

    const v15, 0x7f130141

    const/4 v14, 0x0

    const v16, 0x7f130141

    const/4 v15, 0x0

    const v17, 0x7f130141

    const/16 v16, 0x0

    const v18, 0x7f130141

    const/16 v17, 0x0

    const v19, 0x7f130141

    const/16 v18, 0x0

    const v20, 0x7f130141

    const/16 v19, 0x0

    const v21, 0x7f130141

    const/16 v20, 0x0

    const v27, 0x7f130141

    const/16 v21, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v12, 0x7f1303e5

    invoke-virtual {v7, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x78d00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz v1, :cond_190

    new-instance v10, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    invoke-direct {v10, v8}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v8, 0x0

    :goto_16f
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v8, v9, :cond_17e

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_16f

    :cond_17e
    const-wide v8, 0x79c00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    const/16 v15, 0x3e

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v24

    :cond_190
    move-object/from16 v8, v24

    new-instance v4, Llh/f;

    const/4 v9, 0x5

    invoke-direct {v4, v3, v0, v5, v9}, Llh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v23, 0xfffc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v7, v6

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static/range {p3 .. p3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v4, :cond_208

    if-eqz v1, :cond_208

    if-eqz v0, :cond_208

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v11, 0x7f130141

    invoke-virtual {v6, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x79e00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v11, Lgg/a;

    const/16 v2, 0x2a

    invoke-direct {v11, v2}, Lgg/a;-><init>(I)V

    new-instance v21, Lkg/u0;

    const/4 v6, 0x1

    move-object v2, v0

    move-object/from16 v0, v21

    invoke-direct/range {v0 .. v6}, Lkg/u0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xffde

    move-object v6, v7

    const/4 v7, 0x0

    move-object v5, v6

    move-object v6, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v6, v5

    goto :goto_209

    :cond_208
    move-object v6, v7

    :goto_209
    iget-object v0, v3, Lwh/e;->a:Landroid/app/Activity;

    invoke-virtual {v6, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final b()V
    .registers 52

    move-object/from16 v1, p0

    new-instance v2, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f1304a8

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lxa/j;->a:[Ljava/lang/String;

    const-wide v4, 0x65100000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v4, v1, Lwh/e;->b:Lpc/a;

    const/4 v5, 0x4

    invoke-direct {v2, v0, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v0, Lwh/a;->a:Lwh/t0;

    sget-object v0, Lwh/a;->a:Lwh/t0;

    if-nez v0, :cond_29

    goto/16 :goto_67d

    :cond_29
    sget-object v4, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x66000000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f130445

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x66f00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v6, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v6

    const-string v7, ": "

    invoke-static {v5, v7, v6}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-static {v2, v5, v6, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    sget-object v5, Lyg/c;->d:Lyg/c$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lyg/c$a;->a()Lyg/c;

    move-result-object v5

    iget-boolean v5, v5, Lyg/c;->b:Z

    if-eqz v5, :cond_76

    const-wide v8, 0x67e00000000L

    :goto_71
    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_7c

    :cond_76
    const-wide v8, 0x68100000000L

    goto :goto_71

    :goto_7c
    const-string v8, " "

    invoke-static {v5, v8, v4}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9, v6, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const-wide v9, 0x68400000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v2, Lsh/h;->f:Ljava/lang/String;

    sget-object v9, Lwh/p0;->a:Lwh/s0;

    if-eqz v9, :cond_96

    move-object v10, v9

    goto :goto_97

    :cond_96
    move-object v10, v6

    :goto_97
    iget-boolean v10, v10, Lwh/s0;->b:Z

    const/16 v11, 0x9

    const/16 v12, 0x16

    if-eqz v10, :cond_10c

    if-eqz v9, :cond_a2

    goto :goto_a3

    :cond_a2
    move-object v9, v6

    :goto_a3
    iget-object v9, v9, Lwh/s0;->c:Luc/f;

    iget v10, v9, Luc/d;->a:I

    iget v9, v9, Luc/d;->b:I

    iget v13, v0, Lwh/t0;->c:I

    if-gt v10, v13, :cond_10c

    if-gt v13, v9, :cond_10c

    const v9, 0x7f1304ad

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v13, 0x68700000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v10, v8

    new-instance v8, Lgg/a;

    const/16 v13, 0x29

    invoke-direct {v8, v13}, Lgg/a;-><init>(I)V

    move-object v13, v10

    new-instance v10, Lgg/a;

    invoke-direct {v10, v12}, Lgg/a;-><init>(I)V

    new-instance v14, Ljg/q0;

    invoke-direct {v14, v11, v0, v1}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xff5e

    move-object v15, v4

    const/4 v4, 0x0

    move-object/from16 v16, v5

    const/4 v5, 0x0

    move-object/from16 v17, v6

    const/4 v6, 0x0

    const/16 v18, 0x2

    const/4 v7, 0x0

    move-object/from16 v20, v3

    move-object v3, v9

    const/4 v9, 0x0

    const/16 v21, 0x9

    const/4 v11, 0x0

    const/16 v22, 0x16

    const/4 v12, 0x0

    move-object/from16 v23, v13

    const/4 v13, 0x0

    move-object/from16 v18, v14

    const/16 v24, 0x2

    const/4 v14, 0x0

    move-object/from16 v25, v15

    const/4 v15, 0x0

    move-object/from16 v26, v16

    const/16 v16, 0x0

    move-object/from16 v27, v17

    const/16 v17, 0x0

    move-object/from16 v1, v20

    move-object/from16 v31, v23

    move-object/from16 v28, v25

    move-object/from16 v29, v26

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_115

    :cond_10c
    move-object v1, v3

    move-object/from16 v28, v4

    move-object/from16 v29, v5

    move-object/from16 v27, v6

    move-object/from16 v31, v8

    :goto_115
    iget-object v3, v0, Lwh/t0;->b:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget v4, v0, Lwh/t0;->e:I

    add-int/2addr v3, v4

    iget v4, v0, Lwh/t0;->c:I

    const v5, 0x7f130508

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x69700000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v4, v31

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lsh/h;->i(Ljava/lang/String;)V

    iget-object v5, v0, Lwh/t0;->b:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    instance-of v6, v5, Ljava/util/Collection;

    const/4 v7, 0x3

    const v8, 0x7f130172

    const-string v9, ")"

    const-string v10, " ("

    if-eqz v6, :cond_16e

    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_16e

    :cond_16b
    move-object/from16 v15, v28

    goto :goto_19a

    :cond_16e
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_172
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_16b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lwh/t0$d;

    iget-object v6, v6, Lwh/t0$d;->a:Ljava/lang/String;

    move-object/from16 v15, v28

    invoke-static {v6, v15}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_197

    move-object/from16 v26, v1

    move-object/from16 v35, v3

    move-object/from16 v36, v4

    move-object/from16 v33, v9

    move-object/from16 v34, v10

    move-object v3, v15

    move-object/from16 v1, p0

    goto/16 :goto_211

    :cond_197
    move-object/from16 v28, v15

    goto :goto_172

    :goto_19a
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130066

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v11, 0x6a700000000L

    invoke-static {v11, v12, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v11, 0x6b700000000L

    invoke-static {v11, v12, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v5, v10, v6, v9}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f130172

    new-instance v8, Lgg/a;

    const/16 v11, 0x56

    invoke-direct {v8, v11}, Lgg/a;-><init>(I)V

    new-instance v11, Loh/y2;

    move-object/from16 v12, p0

    invoke-direct {v11, v0, v15, v12, v7}, Loh/y2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v19, 0xffdc

    move-object v13, v3

    move-object v3, v5

    const/4 v5, 0x0

    const v14, 0x7f130172

    const/4 v6, 0x0

    const/16 v16, 0x3

    const/4 v7, 0x0

    move-object/from16 v17, v9

    const/4 v9, 0x0

    move-object/from16 v18, v10

    const/4 v10, 0x0

    move-object/from16 v20, v18

    move-object/from16 v18, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v21, v13

    const/4 v13, 0x0

    const v22, 0x7f130172

    const/4 v14, 0x0

    move-object/from16 v25, v15

    const/4 v15, 0x0

    const/16 v23, 0x3

    const/16 v16, 0x0

    move-object/from16 v24, v17

    const/16 v17, 0x0

    move-object/from16 v26, v1

    move-object/from16 v36, v4

    move-object/from16 v34, v20

    move-object/from16 v35, v21

    move-object/from16 v33, v24

    move-object/from16 v4, v25

    move-object/from16 v1, p0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v3, v4

    :goto_211
    iget-object v4, v0, Lwh/t0;->b:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Lwh/e$f;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-static {v4, v5}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Ldc/s;->p0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_22a
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "\ud83d\udcc6 "

    const-wide/16 v21, 0x3e8

    if-eqz v4, :cond_344

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lwh/t0$d;

    iget-object v6, v4, Lwh/t0$d;->a:Ljava/lang/String;

    invoke-static {v3, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    iget-object v7, v4, Lwh/t0$d;->b:Ljava/lang/String;

    iget-object v8, v4, Lwh/t0$d;->a:Ljava/lang/String;

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v8

    const/4 v12, 0x0

    const/16 v13, 0x3f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lwh/e;->a:Landroid/app/Activity;

    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    iget v11, v4, Lwh/t0$d;->c:I

    int-to-long v11, v11

    mul-long v11, v11, v21

    sub-long/2addr v9, v11

    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v12}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v12

    div-long/2addr v9, v12

    const-string v12, " days ago"

    invoke-static {v5, v9, v10, v12}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    const v10, 0x7f1304a9

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v12, 0x6c700000000L

    move-object/from16 v10, v26

    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    filled-new-array {v5, v9}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Ljava/lang/Iterable;

    const-wide v13, 0x6d600000000L

    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v16, 0x0

    const/16 v17, 0x3e

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v5

    if-eqz v6, :cond_2cc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    const v12, 0x7f130172

    invoke-virtual {v9, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-wide v13, 0x6d900000000L

    invoke-static {v13, v14, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v13, v29

    move-object/from16 v14, v36

    invoke-static {v13, v14, v9}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v16, v13

    goto :goto_2d2

    :cond_2cc
    move-object/from16 v14, v36

    move-object/from16 v9, v27

    move-object/from16 v16, v29

    :goto_2d2
    const-wide v12, 0x6e800000000L

    invoke-static {v12, v13, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v37

    sget-boolean v12, Lvh/m1;->a:Z

    filled-new-array {v5, v9}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v36

    const v5, 0x7f040087

    invoke-static {v5, v8}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v39

    const v5, 0x7f04027b

    invoke-static {v5, v8}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v38

    new-instance v5, Luc/f;

    invoke-direct {v5, v11, v11, v11}, Luc/d;-><init>(III)V

    const/16 v40, 0x0

    const/16 v42, 0x70

    move-object/from16 v41, v5

    invoke-static/range {v36 .. v42}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v6, :cond_307

    const/16 v8, 0x14

    goto :goto_309

    :cond_307
    const/16 v8, 0x57

    :goto_309
    new-instance v9, Lgg/a;

    invoke-direct {v9, v8}, Lgg/a;-><init>(I)V

    new-instance v8, Lwh/c;

    invoke-direct {v8, v1, v4, v6}, Lwh/c;-><init>(Lwh/e;Lwh/t0$d;Z)V

    const v19, 0xffdc

    move-object v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v15, v3

    move-object v3, v7

    const/4 v7, 0x0

    move-object/from16 v18, v8

    move-object v8, v9

    const/4 v9, 0x0

    move-object/from16 v26, v10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v31, v14

    const/4 v14, 0x0

    move-object/from16 v25, v15

    const/4 v15, 0x0

    move-object/from16 v29, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v43, v25

    move-object/from16 v1, v26

    const v32, 0x7f130172

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v36, v31

    move-object/from16 v3, v43

    move-object/from16 v1, p0

    goto/16 :goto_22a

    :cond_344
    move-object/from16 v43, v3

    move-object/from16 v1, v26

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1304b6

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v6, 0x71b00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v4, v0, Lwh/t0;->g:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget v6, v0, Lwh/t0;->c:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u2601 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v34

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v4, v35

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v6, v33

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v7, Log/a0;->a:Log/a0;

    sget-object v7, Log/a0;->b:Ljava/lang/Object;

    move-object v8, v7

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_400

    iget-object v8, v0, Lwh/t0;->g:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    iget v9, v0, Lwh/t0;->c:I

    if-ge v8, v9, :cond_400

    const v8, 0x7f13005f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x72b00000000L

    invoke-static {v9, v10, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v9, 0x166

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v10, Lgg/a;

    const/16 v11, 0x16

    invoke-direct {v10, v11}, Lgg/a;-><init>(I)V

    new-instance v11, Loh/d1;

    const/4 v12, 0x7

    move-object/from16 v13, p0

    invoke-direct {v11, v13, v7, v0, v12}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v19, 0xff3e

    move-object/from16 v35, v4

    const/4 v4, 0x0

    move-object v7, v5

    const/4 v5, 0x0

    move-object/from16 v17, v6

    const/4 v6, 0x0

    move-object v12, v7

    const/4 v7, 0x0

    move-object/from16 v18, v3

    move-object v3, v8

    const/4 v8, 0x0

    move-object/from16 v20, v18

    move-object/from16 v18, v11

    const/4 v11, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v23, v16

    const/16 v16, 0x0

    move-object/from16 v33, v17

    const/16 v17, 0x0

    move-object/from16 v26, v1

    move-object/from16 v46, v20

    move-object/from16 v44, v23

    move-object/from16 v45, v33

    move-object/from16 v47, v35

    move-object/from16 v1, p0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_40c

    :cond_400
    move-object/from16 v26, v1

    move-object/from16 v46, v3

    move-object/from16 v47, v4

    move-object/from16 v44, v5

    move-object/from16 v45, v6

    move-object/from16 v1, p0

    :goto_40c
    iget-object v3, v0, Lwh/t0;->g:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Lfh/a0;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Lfh/a0;-><init>(I)V

    new-instance v5, Lwh/d;

    invoke-direct {v5, v4}, Lwh/d;-><init>(Lfh/a0;)V

    invoke-static {v3, v5}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_425
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45b

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lwh/t0$b;

    iget-object v4, v3, Lwh/t0$b;->a:Ljava/lang/String;

    const/16 v5, 0x161

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v5, Lah/v;

    const/16 v6, 0x9

    invoke-direct {v5, v6, v1, v3}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xffbe

    move-object v3, v4

    const/4 v4, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x0

    const/16 v30, 0x9

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_425

    :cond_45b
    iget-object v3, v0, Lwh/t0;->h:Ljava/util/List;

    iget v4, v0, Lwh/t0;->c:I

    if-nez v3, :cond_463

    sget-object v3, Ldc/u;->a:Ldc/u;

    :cond_463
    move-object/from16 v20, v3

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f13011c

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x73b00000000L

    move-object/from16 v7, v26

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "\ud83d\udcbe "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v46

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v13, v47

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v3, v45

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsh/h;->i(Ljava/lang/String;)V

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v4, :cond_4e3

    move-object/from16 v3, v20

    check-cast v3, Ljava/lang/Iterable;

    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_4c0

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4c0

    :cond_4bd
    move-object/from16 v5, v43

    goto :goto_4de

    :cond_4c0
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4c4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4bd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lwh/t0$a;

    iget-object v4, v4, Lwh/t0$a;->a:Ljava/lang/String;

    move-object/from16 v5, v43

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4db

    goto :goto_4e5

    :cond_4db
    move-object/from16 v43, v5

    goto :goto_4c4

    :goto_4de
    move-object v1, v5

    move-object/from16 v26, v7

    :goto_4e1
    move-object v6, v2

    goto :goto_526

    :cond_4e3
    move-object/from16 v5, v43

    :goto_4e5
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130060

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x74b00000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v4, 0xd8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v4, Log/h0;

    const/16 v6, 0xd

    invoke-direct {v4, v6, v5, v1}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xffbe

    move-object/from16 v18, v4

    const/4 v4, 0x0

    move-object v15, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v26, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v25, v15

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v1, v25

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_4e1

    :goto_526
    move-object/from16 v2, v20

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Loh/t;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Loh/t;-><init>(I)V

    invoke-static {v2, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_53a
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d2

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lwh/t0$a;

    iget-object v2, v0, Lwh/t0;->b:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_54f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_567

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lwh/t0$d;

    iget-object v5, v5, Lwh/t0$d;->a:Ljava/lang/String;

    iget-object v7, v4, Lwh/t0$a;->a:Ljava/lang/String;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_54f

    goto :goto_569

    :cond_567
    move-object/from16 v3, v27

    :goto_569
    check-cast v3, Lwh/t0$d;

    if-eqz v3, :cond_571

    iget-object v2, v3, Lwh/t0$d;->b:Ljava/lang/String;

    if-nez v2, :cond_573

    :cond_571
    iget-object v2, v4, Lwh/t0$a;->a:Ljava/lang/String;

    :cond_573
    iget-wide v7, v4, Lwh/t0$a;->b:J

    mul-long v7, v7, v21

    invoke-static {v7, v8}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v7, v44

    invoke-static {v7, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v5, 0xd7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v5, v4, Lwh/t0$a;->a:Ljava/lang/String;

    invoke-static {v5, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_599

    new-instance v5, Lgg/a;

    const/16 v10, 0x43

    invoke-direct {v5, v10}, Lgg/a;-><init>(I)V

    move-object v10, v8

    move-object v8, v5

    goto :goto_59c

    :cond_599
    move-object v10, v8

    move-object/from16 v8, v27

    :goto_59c
    new-instance v16, Loh/h;

    const/4 v5, 0x2

    move-object v11, v0

    move-object/from16 v25, v1

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Loh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    move-object v1, v2

    const v17, 0xff3c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, v6

    const/4 v6, 0x0

    move-object v15, v7

    move-object v7, v9

    const/4 v9, 0x0

    move-object v0, v2

    move-object v2, v10

    const/4 v10, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object v14, v13

    const/4 v13, 0x0

    move-object/from16 v19, v14

    const/4 v14, 0x0

    move-object/from16 v44, v15

    const/4 v15, 0x0

    move-object/from16 v49, v19

    move-object/from16 v48, v26

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v6, v0

    move-object/from16 v1, v25

    move-object/from16 v0, v49

    goto/16 :goto_53a

    :cond_5d2
    move-object/from16 v49, v0

    move-object v2, v6

    move-object/from16 v48, v26

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130491

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x6eb00000000L

    move-object/from16 v1, v48

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2, v0}, Lsh/h;->i(Ljava/lang/String;)V

    move-object/from16 v11, v49

    iget-boolean v0, v11, Lwh/t0;->d:Z

    if-nez v0, :cond_63d

    const v0, 0x7f130141

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x6fb00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lgg/a;

    const/16 v3, 0x2a

    invoke-direct {v6, v3}, Lgg/a;-><init>(I)V

    new-instance v8, Lgg/a;

    const/16 v3, 0x18

    invoke-direct {v8, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Ldh/h;

    const/16 v4, 0x11

    move-object/from16 v5, p0

    invoke-direct {v3, v5, v4}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const v17, 0xff5e

    move-object/from16 v26, v1

    move-object v1, v0

    move-object v0, v2

    const/4 v2, 0x0

    move-object/from16 v16, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v50, v26

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v2, v0

    goto :goto_63f

    :cond_63d
    move-object/from16 v50, v1

    :goto_63f
    const v0, 0x7f1302f1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x70b00000000L

    move-object/from16 v7, v50

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lgg/a;

    const/16 v0, 0x54

    invoke-direct {v6, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Ldh/i;

    const/16 v3, 0xe

    move-object/from16 v4, p0

    invoke-direct {v0, v4, v3}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const v17, 0xffde

    move-object/from16 v16, v0

    move-object v0, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v2, v0

    move-object/from16 v1, p0

    :goto_67d
    iget-object v0, v1, Lwh/e;->a:Landroid/app/Activity;

    invoke-virtual {v2, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class wh.e.a (wh.e$a)
.class public final Lwh/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e$a;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lwh/e$a;->a:Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class wh.e.b (wh.e$b)
.class public final Lwh/e$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lwh/e;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(ZLwh/e;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lwh/e$b;->a:Z

    iput-object p2, p0, Lwh/e$b;->b:Lwh/e;

    iput-object p3, p0, Lwh/e$b;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lwh/e$b;->a:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3} :catch_26

    iget-object v2, p0, Lwh/e$b;->b:Lwh/e;

    if-nez v1, :cond_28

    :try_start_7
    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v2, Lwh/e;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1303e6

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    const-wide v5, 0x61700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v3, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_2f

    :catch_26
    move-exception v1

    goto :goto_33

    :cond_28
    sget-object v1, Lwh/p0$a;->b:Lcg/z;

    iget-object v3, p0, Lwh/e$b;->c:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcg/z;->e(Ljava/lang/Object;)V

    :goto_2f
    invoke-virtual {v2}, Lwh/e;->b()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_32} :catch_26

    return-void

    :goto_33
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.e.c (wh.e$c)
.class public final Lwh/e$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e$c;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lwh/e$c;->a:Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class wh.e.d (wh.e$d)
.class public final Lwh/e$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lwh/e;

.field public final synthetic b:Lwh/t0$d;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$d;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e$d;->a:Lwh/e;

    iput-object p2, p0, Lwh/e$d;->b:Lwh/t0$d;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130136

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x5de00000000L

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, p0, Lwh/e$d;->b:Lwh/t0$d;

    iget-object v2, v1, Lwh/t0$d;->b:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-static {v0, v2, v3}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    iget-object v2, p0, Lwh/e$d;->a:Lwh/e;

    iget-object v3, v2, Lwh/e;->a:Landroid/app/Activity;

    new-instance v4, Lwh/a0;

    invoke-direct {v4, v2}, Lwh/a0;-><init>(Lwh/e;)V

    new-instance v5, Lwh/d0;

    invoke-direct {v5, v2, v1}, Lwh/d0;-><init>(Lwh/e;Lwh/t0$d;)V

    invoke-virtual {v0, v3, v4, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class wh.e.C0386e (wh.e$e)
.class public final Lwh/e$e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lwh/t0$d;

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$d;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lwh/e$e;->a:Lwh/t0$d;

    iput-object p1, p0, Lwh/e$e;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lwh/e$e;->a:Lwh/t0$d;

    iget-object v0, v0, Lwh/t0$d;->a:Ljava/lang/String;

    new-instance v1, Lwh/f0;

    iget-object v2, p0, Lwh/e$e;->b:Lwh/e;

    invoke-direct {v1, v2}, Lwh/f0;-><init>(Lwh/e;)V

    sget-object v2, Lwh/a;->a:Lwh/t0;

    new-instance v2, Lah/u1;

    const/16 v3, 0x12

    invoke-direct {v2, v1, v3}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    sget-object v1, Lxa/j;->a:[Ljava/lang/String;

    const-wide v3, 0x1c000000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x1c700000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lah/l4;

    const/16 v3, 0xa

    invoke-direct {v1, v3, v0, v2}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class wh.e.f (wh.e$f)
.class public final Lwh/e$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lwh/t0$d;

    iget p1, p1, Lwh/t0$d;->c:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Lwh/t0$d;

    iget p2, p2, Lwh/t0$d;->c:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class wh.e.g (wh.e$g)
.class public final Lwh/e$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e$g;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lwh/e$g;->a:Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.e.h (wh.e$h)
.class public final Lwh/e$h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e$h;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lwh/e$h;->a:Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.e.i (wh.e$i)
.class public final Lwh/e$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/e$i;->a:Lwh/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    sget-object v0, Lwh/a;->a:Lwh/t0;

    sget-object v0, Lwh/a;->a:Lwh/t0;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lwh/e$i;->a:Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-void

    :catch_e
    move-exception v0

    goto :goto_21

    :cond_10
    new-instance v0, Lwh/k0;

    iget-object v1, p0, Lwh/e$i;->a:Lwh/e;

    iget-object v2, v1, Lwh/e;->a:Landroid/app/Activity;

    iget-object v3, v1, Lwh/e;->b:Lpc/a;

    new-instance v4, Lwh/e$a;

    invoke-direct {v4, v1}, Lwh/e$a;-><init>(Lwh/e;)V

    invoke-direct {v0, v2, v3, v4}, Lwh/k0;-><init>(Landroid/app/Activity;Lpc/a;Lwh/e$a;)V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_20} :catch_e

    return-void

    :goto_21
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class wh.c (wh.c)
.class public final synthetic Lwh/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lwh/e;

.field public final synthetic b:Lwh/t0$d;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(Lwh/e;Lwh/t0$d;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/c;->a:Lwh/e;

    iput-object p2, p0, Lwh/c;->b:Lwh/t0$d;

    iput-boolean p3, p0, Lwh/c;->c:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lwh/c;->a:Lwh/e;

    iget-object v2, v1, Lwh/e;->a:Landroid/app/Activity;

    iget-object v3, v0, Lwh/c;->b:Lwh/t0$d;

    iget-object v4, v3, Lwh/t0$d;->b:Ljava/lang/String;

    iget-object v5, v3, Lwh/t0$d;->a:Ljava/lang/String;

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v5

    const/4 v9, 0x0

    const/16 v10, 0x3f

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lsh/h;

    const/4 v7, 0x6

    invoke-direct {v5, v4, v6, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v4, 0x1

    iput-boolean v4, v5, Lsh/h;->b:Z

    new-instance v4, Lwh/e$c;

    invoke-direct {v4, v1}, Lwh/e$c;-><init>(Lwh/e;)V

    iput-object v4, v5, Lsh/h;->m:Lpc/a;

    iget-boolean v4, v0, Lwh/c;->c:Z

    sget-object v6, Lxa/j;->a:[Ljava/lang/String;

    if-eqz v4, :cond_74

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v7, 0x7f130136

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x80400000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v7, 0x454

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v7, Lwh/e$d;

    invoke-direct {v7, v1, v3}, Lwh/e$d;-><init>(Lwh/e;Lwh/t0$d;)V

    const v22, 0xffbe

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v23, v6

    move-object v6, v4

    move-object/from16 v4, v23

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_75

    :cond_74
    move-object v4, v6

    :goto_75
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130145

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x81400000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v4, 0x9e5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v4, Lwh/e$e;

    invoke-direct {v4, v1, v3}, Lwh/e$e;-><init>(Lwh/e;Lwh/t0$d;)V

    const v22, 0xffbe

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v4

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v5, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class wh.d (wh.d)
.class public final synthetic Lwh/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lfh/a0;


# direct methods
.method public synthetic constructor <init>(Lfh/a0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/d;->a:Lfh/a0;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lwh/d;->a:Lfh/a0;

    invoke-virtual {v0, p1, p2}, Lfh/a0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method
