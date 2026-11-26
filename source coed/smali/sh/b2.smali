###### Class sh.b2 (sh.b2)
.class public final Lsh/b2;
.super Lsh/d;


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Z

.field public final h:Lag/a0;

.field public final i:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lsh/b2;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lcc/n;

.field public k:Lsh/b2$b;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 10

    const/4 v5, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lsh/b2;-><init>(Ljava/lang/String;Ljava/lang/String;ZLag/a0;Loh/n2;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLag/a0;Loh/n2;)V
    .registers 7

    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/b2;->e:Ljava/lang/String;

    iput-object p2, p0, Lsh/b2;->f:Ljava/lang/String;

    iput-boolean p3, p0, Lsh/b2;->g:Z

    iput-object p4, p0, Lsh/b2;->h:Lag/a0;

    iput-object p5, p0, Lsh/b2;->i:Lpc/l;

    new-instance p1, Lah/x1;

    const/16 p2, 0xd

    invoke-direct {p1, p2}, Lah/x1;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lsh/b2;->j:Lcc/n;

    return-void
.end method


# virtual methods
.method public final d()V
    .registers 3

    iget-object v0, p0, Lsh/b2;->i:Lpc/l;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lsh/b2;->k:Lsh/b2$b;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lsh/b2;->j:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_13
    const/4 v0, 0x0

    iput-object v0, p0, Lsh/b2;->k:Lsh/b2$b;

    :cond_16
    invoke-super {p0}, Lsh/d;->d()V

    return-void
.end method

.method public final g()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d01dd

    return v0
.end method

.method public final i()V
    .registers 3

    iget-object v0, p0, Lsh/b2;->i:Lpc/l;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lsh/b2;->k:Lsh/b2$b;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lsh/b2;->j:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_13
    const/4 v0, 0x0

    iput-object v0, p0, Lsh/b2;->k:Lsh/b2$b;

    :cond_16
    return-void
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 46

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Lsh/d;->m(Landroid/app/Activity;)V

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    const v3, 0x7f0a0f06

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/16 v3, 0x8

    iget-object v4, v0, Lsh/b2;->e:Ljava/lang/String;

    if-eqz v4, :cond_27

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2a

    :cond_27
    :goto_27
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_2a
    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_2f

    goto :goto_30

    :cond_2f
    const/4 v1, 0x0

    :goto_30
    const v5, 0x7f0a0f05

    invoke-virtual {v1, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v5, 0x0

    iget-object v6, v0, Lsh/b2;->f:Ljava/lang/String;

    iget-boolean v7, v0, Lsh/b2;->g:Z

    if-nez v7, :cond_44

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4f

    :cond_44
    const-string v8, "  "

    const-string v9, "\n"

    invoke-static {v6, v8, v9, v5}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_4f
    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_54

    goto :goto_55

    :cond_54
    const/4 v1, 0x0

    :goto_55
    const v8, 0x7f0a0f04

    invoke-virtual {v1, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const/4 v8, 0x1

    if-eqz v7, :cond_69

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    move/from16 v33, v7

    const/4 v3, 0x0

    goto/16 :goto_6cc

    :cond_69
    const/4 v9, 0x3

    invoke-static {v9}, Lt1/d;->a(I)I

    move-result v10

    const/4 v11, 0x2

    if-eqz v10, :cond_87

    if-eq v10, v8, :cond_81

    if-ne v10, v11, :cond_7b

    new-instance v10, Lzb/b;

    invoke-direct {v10, v6}, Lzb/b;-><init>(Ljava/lang/String;)V

    goto :goto_8c

    :cond_7b
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_81
    new-instance v10, Lzb/c;

    invoke-direct {v10, v11, v6}, Lzb/h;-><init>(ILjava/lang/String;)V

    goto :goto_8c

    :cond_87
    new-instance v10, Lzb/j;

    invoke-direct {v10, v8, v6}, Lzb/h;-><init>(ILjava/lang/String;)V

    :goto_8c
    const-string v12, "^[0-9A-Z $%*+\\-./:]+$"

    invoke-static {v12}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12

    if-eqz v12, :cond_b0

    const-string v12, "^\\d+$"

    invoke-static {v12}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    invoke-virtual {v12}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12

    if-eqz v12, :cond_ae

    const/4 v12, 0x1

    goto :goto_b1

    :cond_ae
    const/4 v12, 0x2

    goto :goto_b1

    :cond_b0
    const/4 v12, 0x3

    :goto_b1
    invoke-static {v12}, Lt1/d;->a(I)I

    move-result v13

    if-eqz v13, :cond_cd

    if-eq v13, v8, :cond_c7

    if-ne v13, v11, :cond_c1

    new-instance v13, Lzb/b;

    invoke-direct {v13, v6}, Lzb/b;-><init>(Ljava/lang/String;)V

    goto :goto_d2

    :cond_c1
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_c7
    new-instance v13, Lzb/c;

    invoke-direct {v13, v11, v6}, Lzb/h;-><init>(ILjava/lang/String;)V

    goto :goto_d2

    :cond_cd
    new-instance v13, Lzb/j;

    invoke-direct {v13, v8, v6}, Lzb/h;-><init>(ILjava/lang/String;)V

    :goto_d2
    invoke-virtual {v13}, Lzb/h;->a()I

    move-result v13

    const/4 v14, 0x1

    :goto_d7
    const/16 v15, 0x19

    if-ge v14, v15, :cond_f5

    add-int/lit8 v16, v14, -0x1

    sget-object v17, Lzb/k;->b:[[[I

    aget-object v16, v17, v16

    invoke-static {v11}, Lt1/d;->a(I)I

    move-result v17

    aget-object v16, v16, v17

    invoke-static {v12}, Lt1/d;->a(I)I

    move-result v17

    const/16 v18, 0x0

    aget v2, v16, v17

    if-gt v13, v2, :cond_f2

    goto :goto_f9

    :cond_f2
    add-int/lit8 v14, v14, 0x1

    goto :goto_d7

    :cond_f5
    const/16 v18, 0x0

    const/16 v14, 0x28

    :goto_f9
    mul-int/lit8 v2, v14, 0x4

    add-int/lit8 v12, v2, 0x11

    new-array v13, v12, [[Lzb/e;

    const/4 v15, 0x0

    :goto_100
    if-ge v15, v12, :cond_116

    new-array v3, v12, [Lzb/e;

    const/4 v8, 0x0

    const/16 v25, 0x1

    :goto_107
    if-ge v8, v12, :cond_10e

    aput-object v18, v3, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_107

    :cond_10e
    aput-object v3, v13, v15

    add-int/lit8 v15, v15, 0x1

    const/16 v3, 0x8

    const/4 v8, 0x1

    goto :goto_100

    :cond_116
    const/16 v25, 0x1

    invoke-static {v5, v5, v13}, Lh3/k;->h(II[[Lzb/e;)V

    add-int/lit8 v3, v2, 0xa

    invoke-static {v3, v5, v13}, Lh3/k;->h(II[[Lzb/e;)V

    invoke-static {v5, v3, v13}, Lh3/k;->h(II[[Lzb/e;)V

    add-int/lit8 v3, v14, -0x1

    sget-object v8, Lzb/k;->a:[[I

    aget-object v8, v8, v3

    array-length v15, v8

    const/16 v26, 0x0

    :goto_12c
    sget-object v11, Lzb/d;->k:Lzb/d;

    if-ge v5, v15, :cond_1b1

    array-length v9, v8

    move/from16 v29, v2

    const/4 v2, 0x0

    :goto_134
    if-ge v2, v9, :cond_1a2

    aget v30, v8, v5

    aget v31, v8, v2

    aget-object v19, v13, v30

    aget-object v19, v19, v31

    if-eqz v19, :cond_14b

    move/from16 v32, v2

    move/from16 v34, v3

    move/from16 v35, v5

    :cond_146
    move/from16 v33, v7

    move/from16 v23, v12

    goto :goto_197

    :cond_14b
    move/from16 v32, v2

    move/from16 v34, v3

    const/4 v2, -0x2

    :goto_150
    const/4 v3, 0x3

    move/from16 v35, v5

    if-ge v2, v3, :cond_146

    const/4 v5, -0x2

    :goto_156
    if-ge v5, v3, :cond_18e

    add-int v21, v30, v2

    aget-object v3, v13, v21

    add-int v22, v31, v5

    move-object/from16 v36, v3

    const/4 v3, -0x2

    move/from16 v33, v7

    if-eq v2, v3, :cond_174

    const/4 v7, 0x2

    if-eq v2, v7, :cond_174

    if-eq v5, v3, :cond_174

    if-eq v5, v7, :cond_174

    if-nez v2, :cond_171

    if-nez v5, :cond_171

    goto :goto_174

    :cond_171
    const/16 v20, 0x0

    goto :goto_176

    :cond_174
    :goto_174
    const/16 v20, 0x1

    :goto_176
    new-instance v7, Lzb/f;

    sget-object v3, Lzb/g;->b:Lzb/g;

    invoke-direct {v7, v3, v11}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    new-instance v19, Lzb/e;

    move-object/from16 v24, v7

    move/from16 v23, v12

    invoke-direct/range {v19 .. v24}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v19, v36, v22

    add-int/lit8 v5, v5, 0x1

    move/from16 v7, v33

    const/4 v3, 0x3

    goto :goto_156

    :cond_18e
    move/from16 v33, v7

    move/from16 v23, v12

    add-int/lit8 v2, v2, 0x1

    move/from16 v5, v35

    goto :goto_150

    :goto_197
    add-int/lit8 v2, v32, 0x1

    move/from16 v12, v23

    move/from16 v7, v33

    move/from16 v3, v34

    move/from16 v5, v35

    goto :goto_134

    :cond_1a2
    move/from16 v34, v3

    move/from16 v35, v5

    move/from16 v33, v7

    move/from16 v23, v12

    add-int/lit8 v5, v35, 0x1

    move/from16 v2, v29

    const/4 v9, 0x3

    goto/16 :goto_12c

    :cond_1b1
    move/from16 v29, v2

    move/from16 v34, v3

    move/from16 v33, v7

    move/from16 v23, v12

    add-int/lit8 v2, v29, 0x9

    const/16 v3, 0x8

    :goto_1bd
    const/4 v5, 0x6

    sget-object v7, Lzb/g;->c:Lzb/g;

    if-ge v3, v2, :cond_1e9

    aget-object v8, v13, v3

    aget-object v9, v8, v5

    if-eqz v9, :cond_1cb

    move/from16 v21, v3

    goto :goto_1e6

    :cond_1cb
    rem-int/lit8 v9, v3, 0x2

    if-nez v9, :cond_1d2

    const/16 v20, 0x1

    goto :goto_1d4

    :cond_1d2
    const/16 v20, 0x0

    :goto_1d4
    new-instance v9, Lzb/f;

    invoke-direct {v9, v7, v11}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    new-instance v19, Lzb/e;

    const/16 v22, 0x6

    move/from16 v21, v3

    move-object/from16 v24, v9

    invoke-direct/range {v19 .. v24}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v19, v8, v5

    :goto_1e6
    add-int/lit8 v3, v21, 0x1

    goto :goto_1bd

    :cond_1e9
    const/16 v3, 0x8

    :goto_1eb
    if-ge v3, v2, :cond_214

    aget-object v8, v13, v5

    aget-object v9, v8, v3

    if-eqz v9, :cond_1f6

    move/from16 v22, v3

    goto :goto_211

    :cond_1f6
    rem-int/lit8 v9, v3, 0x2

    if-nez v9, :cond_1fd

    const/16 v20, 0x1

    goto :goto_1ff

    :cond_1fd
    const/16 v20, 0x0

    :goto_1ff
    new-instance v9, Lzb/f;

    invoke-direct {v9, v7, v11}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    new-instance v19, Lzb/e;

    const/16 v21, 0x6

    move/from16 v22, v3

    move-object/from16 v24, v9

    invoke-direct/range {v19 .. v24}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v19, v8, v22

    :goto_211
    add-int/lit8 v3, v22, 0x1

    goto :goto_1eb

    :cond_214
    const/4 v3, 0x0

    const/16 v7, 0xd

    shl-int/2addr v3, v7

    move v8, v3

    :goto_219
    move v12, v8

    const/4 v9, 0x0

    :goto_21b
    if-eqz v12, :cond_222

    add-int/lit8 v9, v9, 0x1

    ushr-int/lit8 v12, v12, 0x1

    goto :goto_21b

    :cond_222
    const/16 v12, 0x537

    const/4 v15, 0x0

    const/16 v19, 0x537

    :goto_227
    if-eqz v19, :cond_22e

    add-int/lit8 v15, v15, 0x1

    ushr-int/lit8 v19, v19, 0x1

    goto :goto_227

    :cond_22e
    sub-int/2addr v9, v15

    if-ltz v9, :cond_249

    move v15, v8

    const/4 v9, 0x0

    :goto_233
    if-eqz v15, :cond_23a

    add-int/lit8 v9, v9, 0x1

    ushr-int/lit8 v15, v15, 0x1

    goto :goto_233

    :cond_23a
    const/4 v15, 0x0

    const/16 v19, 0x537

    :goto_23d
    if-eqz v19, :cond_244

    add-int/lit8 v15, v15, 0x1

    ushr-int/lit8 v19, v19, 0x1

    goto :goto_23d

    :cond_244
    sub-int/2addr v9, v15

    shl-int v9, v12, v9

    xor-int/2addr v8, v9

    goto :goto_219

    :cond_249
    or-int/2addr v3, v8

    xor-int/lit16 v3, v3, 0x5412

    const/4 v8, 0x0

    :goto_24d
    const/16 v9, 0xf

    if-ge v8, v9, :cond_278

    shr-int v9, v3, v8

    and-int/lit8 v9, v9, 0x1

    const/4 v12, 0x1

    if-ne v9, v12, :cond_25a

    const/4 v9, 0x1

    goto :goto_25b

    :cond_25a
    const/4 v9, 0x0

    :goto_25b
    if-ge v8, v5, :cond_263

    const/16 v12, 0x8

    invoke-static {v8, v12, v9, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    goto :goto_273

    :cond_263
    const/16 v12, 0x8

    if-ge v8, v12, :cond_26d

    add-int/lit8 v15, v8, 0x1

    invoke-static {v15, v12, v9, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    goto :goto_273

    :cond_26d
    add-int/lit8 v15, v29, 0x2

    add-int/2addr v15, v8

    invoke-static {v15, v12, v9, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    :goto_273
    add-int/lit8 v8, v8, 0x1

    const/16 v25, 0x1

    goto :goto_24d

    :cond_278
    const/4 v8, 0x0

    :goto_279
    const/16 v12, 0x9

    if-ge v8, v9, :cond_2a7

    shr-int v15, v3, v8

    const/4 v7, 0x1

    and-int/2addr v15, v7

    if-ne v15, v7, :cond_289

    const/4 v15, 0x1

    :goto_284
    const/16 v7, 0x8

    const/16 v25, 0x1

    goto :goto_28b

    :cond_289
    const/4 v15, 0x0

    goto :goto_284

    :goto_28b
    if-ge v8, v7, :cond_295

    sub-int v12, v23, v8

    add-int/lit8 v12, v12, -0x1

    invoke-static {v7, v12, v15, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    goto :goto_2a2

    :cond_295
    if-ge v8, v12, :cond_29d

    rsub-int/lit8 v12, v8, 0xf

    invoke-static {v7, v12, v15, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    goto :goto_2a2

    :cond_29d
    rsub-int/lit8 v12, v8, 0xe

    invoke-static {v7, v12, v15, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    :goto_2a2
    add-int/lit8 v8, v8, 0x1

    const/16 v7, 0xd

    goto :goto_279

    :cond_2a7
    const/16 v7, 0x8

    const/4 v8, 0x1

    invoke-static {v2, v7, v8, v13}, Lh3/k;->g(IIZ[[Lzb/e;)V

    sget-object v3, Lzb/g;->d:Lzb/g;

    const/4 v7, 0x7

    if-lt v14, v7, :cond_355

    shl-int/lit8 v8, v14, 0xc

    move v9, v8

    :goto_2b5
    move/from16 v19, v9

    const/4 v15, 0x0

    :goto_2b8
    if-eqz v19, :cond_2bf

    add-int/lit8 v15, v15, 0x1

    ushr-int/lit8 v19, v19, 0x1

    goto :goto_2b8

    :cond_2bf
    const/16 v19, 0x1f25

    const/16 v20, 0x0

    const/16 v21, 0x1f25

    :goto_2c5
    if-eqz v21, :cond_2cc

    add-int/lit8 v20, v20, 0x1

    ushr-int/lit8 v21, v21, 0x1

    goto :goto_2c5

    :cond_2cc
    sub-int v15, v15, v20

    if-ltz v15, :cond_2eb

    move/from16 v20, v9

    const/4 v15, 0x0

    :goto_2d3
    if-eqz v20, :cond_2da

    add-int/lit8 v15, v15, 0x1

    ushr-int/lit8 v20, v20, 0x1

    goto :goto_2d3

    :cond_2da
    const/16 v20, 0x0

    const/16 v21, 0x1f25

    :goto_2de
    if-eqz v21, :cond_2e5

    add-int/lit8 v20, v20, 0x1

    ushr-int/lit8 v21, v21, 0x1

    goto :goto_2de

    :cond_2e5
    sub-int v15, v15, v20

    shl-int v15, v19, v15

    xor-int/2addr v9, v15

    goto :goto_2b5

    :cond_2eb
    or-int/2addr v8, v9

    const/4 v9, 0x0

    :goto_2ed
    const/16 v15, 0x12

    if-ge v9, v15, :cond_321

    shr-int v15, v8, v9

    const/4 v2, 0x1

    const/16 v31, 0xb

    and-int/2addr v15, v2

    if-ne v15, v2, :cond_2fb

    const/4 v2, 0x1

    goto :goto_2fc

    :cond_2fb
    const/4 v2, 0x0

    :goto_2fc
    div-int/lit8 v21, v9, 0x3

    rem-int/lit8 v15, v9, 0x3

    add-int v15, v15, v23

    add-int/lit8 v22, v15, -0xb

    aget-object v15, v13, v21

    aget-object v7, v15, v22

    if-eqz v7, :cond_30d

    iput-boolean v2, v7, Lzb/e;->a:Z

    goto :goto_31d

    :cond_30d
    new-instance v19, Lzb/e;

    new-instance v7, Lzb/f;

    invoke-direct {v7, v3, v11}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    move/from16 v20, v2

    move-object/from16 v24, v7

    invoke-direct/range {v19 .. v24}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v19, v15, v22

    :goto_31d
    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x7

    goto :goto_2ed

    :cond_321
    const/16 v31, 0xb

    const/4 v2, 0x0

    :goto_324
    if-ge v2, v15, :cond_357

    shr-int v7, v8, v2

    const/4 v9, 0x1

    and-int/2addr v7, v9

    if-ne v7, v9, :cond_32e

    const/4 v7, 0x1

    goto :goto_32f

    :cond_32e
    const/4 v7, 0x0

    :goto_32f
    rem-int/lit8 v9, v2, 0x3

    add-int v9, v9, v23

    add-int/lit8 v21, v9, -0xb

    div-int/lit8 v22, v2, 0x3

    aget-object v9, v13, v21

    aget-object v12, v9, v22

    if-eqz v12, :cond_340

    iput-boolean v7, v12, Lzb/e;->a:Z

    goto :goto_350

    :cond_340
    new-instance v19, Lzb/e;

    new-instance v12, Lzb/f;

    invoke-direct {v12, v3, v11}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    move/from16 v20, v7

    move-object/from16 v24, v12

    invoke-direct/range {v19 .. v24}, Lzb/e;-><init>(ZIIILzb/f;)V

    aput-object v19, v9, v22

    :goto_350
    add-int/lit8 v2, v2, 0x1

    const/16 v12, 0x9

    goto :goto_324

    :cond_355
    const/16 v31, 0xb

    :cond_357
    const/4 v2, 0x4

    mul-int/lit8 v7, v34, 0x4

    const/16 v27, 0x2

    invoke-static/range {v27 .. v27}, Lt1/d;->a(I)I

    move-result v8

    add-int/2addr v8, v7

    sget-object v7, Lzb/l;->c:[[I

    aget-object v7, v7, v8

    array-length v8, v7

    const/4 v9, 0x3

    if-ne v8, v9, :cond_380

    new-instance v8, Lzb/l;

    const/16 v25, 0x1

    aget v9, v7, v25

    aget v12, v7, v27

    invoke-direct {v8, v9, v12}, Lzb/l;-><init>(II)V

    aget v7, v7, v26

    new-array v9, v7, [Lzb/l;

    const/4 v12, 0x0

    :goto_379
    if-ge v12, v7, :cond_3b2

    aput-object v8, v9, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_379

    :cond_380
    aget v8, v7, v26

    const/16 v28, 0x3

    aget v9, v7, v28

    add-int/2addr v8, v9

    new-instance v9, Lzb/l;

    const/16 v25, 0x1

    aget v12, v7, v25

    const/16 v27, 0x2

    aget v15, v7, v27

    invoke-direct {v9, v12, v15}, Lzb/l;-><init>(II)V

    new-instance v12, Lzb/l;

    aget v15, v7, v2

    const/16 v19, 0x5

    aget v5, v7, v19

    invoke-direct {v12, v15, v5}, Lzb/l;-><init>(II)V

    new-array v5, v8, [Lzb/l;

    const/4 v15, 0x0

    :goto_3a2
    if-ge v15, v8, :cond_3b1

    aget v2, v7, v26

    if-ge v15, v2, :cond_3aa

    move-object v2, v9

    goto :goto_3ab

    :cond_3aa
    move-object v2, v12

    :goto_3ab
    aput-object v2, v5, v15

    add-int/lit8 v15, v15, 0x1

    const/4 v2, 0x4

    goto :goto_3a2

    :cond_3b1
    move-object v9, v5

    :cond_3b2
    new-instance v2, Lzb/a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/16 v5, 0x20

    new-array v5, v5, [I

    iput-object v5, v2, Lzb/a;->a:[I

    const/4 v5, 0x0

    iput v5, v2, Lzb/a;->b:I

    iget v5, v10, Lzb/h;->a:I

    const/4 v7, 0x1

    if-eq v5, v7, :cond_3d1

    const/4 v8, 0x2

    if-eq v5, v8, :cond_3cf

    const/4 v8, 0x3

    if-ne v5, v8, :cond_3ce

    const/4 v8, 0x4

    :goto_3cc
    const/4 v12, 0x4

    goto :goto_3d3

    :cond_3ce
    throw v18

    :cond_3cf
    const/4 v8, 0x2

    goto :goto_3cc

    :cond_3d1
    const/4 v8, 0x1

    goto :goto_3cc

    :goto_3d3
    invoke-virtual {v2, v8, v12}, Lzb/a;->a(II)V

    invoke-virtual {v10}, Lzb/h;->a()I

    move-result v8

    const/16 v15, 0x29

    const/16 v20, 0x10

    if-gt v7, v14, :cond_3fe

    const/16 v12, 0xa

    if-ge v14, v12, :cond_3fe

    invoke-static {v5}, Lt1/d;->a(I)I

    move-result v5

    if-eqz v5, :cond_3fb

    if-eq v5, v7, :cond_3f8

    const/4 v12, 0x2

    if-ne v5, v12, :cond_3f2

    const/16 v5, 0x8

    goto :goto_439

    :cond_3f2
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_3f8
    const/16 v5, 0x9

    goto :goto_439

    :cond_3fb
    const/16 v5, 0xa

    goto :goto_439

    :cond_3fe
    if-gt v7, v14, :cond_41e

    const/16 v12, 0x1b

    if-ge v14, v12, :cond_41e

    invoke-static {v5}, Lt1/d;->a(I)I

    move-result v5

    if-eqz v5, :cond_41b

    if-eq v5, v7, :cond_418

    const/4 v12, 0x2

    if-ne v5, v12, :cond_412

    :goto_40f
    const/16 v5, 0x10

    goto :goto_439

    :cond_412
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_418
    const/16 v5, 0xb

    goto :goto_439

    :cond_41b
    const/16 v5, 0xc

    goto :goto_439

    :cond_41e
    if-gt v7, v14, :cond_760

    if-ge v14, v15, :cond_760

    invoke-static {v5}, Lt1/d;->a(I)I

    move-result v5

    if-eqz v5, :cond_437

    if-eq v5, v7, :cond_434

    const/4 v12, 0x2

    if-ne v5, v12, :cond_42e

    goto :goto_40f

    :cond_42e
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_434
    const/16 v5, 0xd

    goto :goto_439

    :cond_437
    const/16 v5, 0xe

    :goto_439
    invoke-virtual {v2, v8, v5}, Lzb/a;->a(II)V

    invoke-virtual {v10, v2}, Lzb/h;->b(Lzb/a;)V

    array-length v5, v9

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_442
    if-ge v7, v5, :cond_44c

    aget-object v10, v9, v7

    iget v10, v10, Lzb/l;->b:I

    add-int/2addr v8, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_442

    :cond_44c
    const/16 v7, 0x8

    mul-int/lit8 v8, v8, 0x8

    iget v5, v2, Lzb/a;->b:I

    if-gt v5, v8, :cond_73f

    const/4 v12, 0x4

    add-int/2addr v5, v12

    if-gt v5, v8, :cond_45d

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v12}, Lzb/a;->a(II)V

    goto :goto_45e

    :cond_45d
    const/4 v5, 0x0

    :goto_45e
    iget v10, v2, Lzb/a;->b:I

    rem-int/2addr v10, v7

    if-eqz v10, :cond_467

    invoke-virtual {v2, v5}, Lzb/a;->b(Z)V

    goto :goto_45e

    :cond_467
    :goto_467
    iget v5, v2, Lzb/a;->b:I

    if-lt v5, v8, :cond_46c

    goto :goto_475

    :cond_46c
    const/16 v5, 0xec

    invoke-virtual {v2, v5, v7}, Lzb/a;->a(II)V

    iget v5, v2, Lzb/a;->b:I

    if-lt v5, v8, :cond_72b

    :goto_475
    array-length v5, v9

    new-array v7, v5, [[I

    const/4 v8, 0x0

    :goto_479
    if-ge v8, v5, :cond_483

    const/4 v10, 0x0

    new-array v12, v10, [I

    aput-object v12, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_479

    :cond_483
    const/4 v10, 0x0

    array-length v5, v9

    new-array v8, v5, [[I

    const/4 v12, 0x0

    :goto_488
    if-ge v12, v5, :cond_492

    new-array v14, v10, [I

    aput-object v14, v8, v12

    add-int/lit8 v12, v12, 0x1

    const/4 v10, 0x0

    goto :goto_488

    :cond_492
    array-length v5, v9

    move-object/from16 v17, v7

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    :goto_49c
    if-ge v10, v5, :cond_596

    move/from16 v21, v5

    aget-object v5, v9, v10

    add-int/lit8 v22, v15, 0x1

    move-object/from16 v24, v8

    iget v8, v5, Lzb/l;->b:I

    iget v5, v5, Lzb/l;->a:I

    move/from16 v28, v5

    sub-int v5, v28, v8

    add-int v12, v12, v28

    if-ge v14, v8, :cond_4b3

    move v14, v8

    :cond_4b3
    if-ge v7, v5, :cond_4b8

    move/from16 v28, v5

    goto :goto_4ba

    :cond_4b8
    move/from16 v28, v7

    :goto_4ba
    new-array v7, v8, [I

    move-object/from16 v30, v7

    const/4 v7, 0x0

    :goto_4bf
    if-ge v7, v8, :cond_4d0

    move/from16 v31, v7

    iget-object v7, v2, Lzb/a;->a:[I

    add-int v35, v31, v19

    aget v7, v7, v35

    and-int/lit16 v7, v7, 0xff

    aput v7, v30, v31

    add-int/lit8 v7, v31, 0x1

    goto :goto_4bf

    :cond_4d0
    aput-object v30, v17, v15

    add-int v19, v19, v8

    new-instance v7, Lg4/c;

    const/16 v25, 0x1

    filled-new-array/range {v25 .. v25}, [I

    move-result-object v8

    move/from16 v30, v10

    const/4 v10, 0x0

    invoke-direct {v7, v10, v8}, Lg4/c;-><init>(I[I)V

    move-object v8, v7

    const/4 v7, 0x0

    :goto_4e4
    iget-object v10, v8, Lg4/c;->b:Ljava/lang/Object;

    check-cast v10, [I

    if-ge v7, v5, :cond_555

    new-instance v8, Lg4/c;

    move/from16 v31, v5

    invoke-static {v7}, Lzb/i;->a(I)I

    move-result v5

    move/from16 v35, v7

    const/4 v7, 0x1

    filled-new-array {v7, v5}, [I

    move-result-object v5

    const/4 v7, 0x0

    const/16 v25, 0x1

    invoke-direct {v8, v7, v5}, Lg4/c;-><init>(I[I)V

    array-length v5, v10

    iget-object v8, v8, Lg4/c;->b:Ljava/lang/Object;

    check-cast v8, [I

    const/16 v26, 0x0

    array-length v7, v8

    add-int/2addr v5, v7

    add-int/lit8 v5, v5, -0x1

    new-array v7, v5, [I

    move/from16 v36, v12

    const/4 v12, 0x0

    :goto_50f
    if-ge v12, v5, :cond_518

    aput v26, v7, v12

    add-int/lit8 v12, v12, 0x1

    const/16 v26, 0x0

    goto :goto_50f

    :cond_518
    array-length v5, v10

    const/4 v12, 0x0

    :goto_51a
    if-ge v12, v5, :cond_546

    move/from16 v37, v5

    array-length v5, v8

    move-object/from16 v38, v8

    const/4 v8, 0x0

    :goto_522
    if-ge v8, v5, :cond_53f

    add-int v39, v12, v8

    aget v40, v7, v39

    aget v41, v10, v12

    sget-object v42, Lzb/i;->b:[I

    aget v41, v42, v41

    aget v43, v38, v8

    aget v42, v42, v43

    add-int v41, v41, v42

    invoke-static/range {v41 .. v41}, Lzb/i;->a(I)I

    move-result v41

    xor-int v40, v40, v41

    aput v40, v7, v39

    add-int/lit8 v8, v8, 0x1

    goto :goto_522

    :cond_53f
    add-int/lit8 v12, v12, 0x1

    move/from16 v5, v37

    move-object/from16 v8, v38

    goto :goto_51a

    :cond_546
    new-instance v8, Lg4/c;

    const/4 v5, 0x0

    invoke-direct {v8, v5, v7}, Lg4/c;-><init>(I[I)V

    add-int/lit8 v7, v35, 0x1

    move/from16 v5, v31

    move/from16 v12, v36

    const/16 v25, 0x1

    goto :goto_4e4

    :cond_555
    move/from16 v36, v12

    const/4 v5, 0x0

    new-instance v7, Lg4/c;

    aget-object v12, v17, v15

    array-length v5, v10

    const/16 v25, 0x1

    add-int/lit8 v5, v5, -0x1

    invoke-direct {v7, v5, v12}, Lg4/c;-><init>(I[I)V

    invoke-virtual {v7, v8}, Lg4/c;->o(Lg4/c;)Lg4/c;

    move-result-object v5

    array-length v7, v10

    add-int/lit8 v7, v7, -0x1

    new-array v8, v7, [I

    const/4 v10, 0x0

    :goto_56e
    if-ge v10, v7, :cond_586

    iget-object v12, v5, Lg4/c;->b:Ljava/lang/Object;

    check-cast v12, [I

    move-object/from16 v31, v5

    array-length v5, v12

    add-int/2addr v5, v10

    sub-int/2addr v5, v7

    if-ltz v5, :cond_57e

    aget v5, v12, v5

    goto :goto_57f

    :cond_57e
    const/4 v5, 0x0

    :goto_57f
    aput v5, v8, v10

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v5, v31

    goto :goto_56e

    :cond_586
    aput-object v8, v24, v15

    add-int/lit8 v10, v30, 0x1

    move/from16 v5, v21

    move/from16 v15, v22

    move-object/from16 v8, v24

    move/from16 v7, v28

    move/from16 v12, v36

    goto/16 :goto_49c

    :cond_596
    move-object/from16 v24, v8

    new-array v2, v12, [I

    const/4 v5, 0x0

    const/4 v8, 0x0

    :goto_59c
    if-ge v5, v14, :cond_5be

    array-length v10, v9

    move v15, v8

    const/4 v8, 0x0

    :goto_5a1
    if-ge v8, v10, :cond_5b8

    move-object/from16 v28, v2

    aget-object v2, v17, v8

    move/from16 v19, v8

    array-length v8, v2

    if-ge v5, v8, :cond_5b3

    add-int/lit8 v8, v15, 0x1

    aget v2, v2, v5

    aput v2, v28, v15

    move v15, v8

    :cond_5b3
    add-int/lit8 v8, v19, 0x1

    move-object/from16 v2, v28

    goto :goto_5a1

    :cond_5b8
    move-object/from16 v28, v2

    add-int/lit8 v5, v5, 0x1

    move v8, v15

    goto :goto_59c

    :cond_5be
    move-object/from16 v28, v2

    const/4 v5, 0x0

    :goto_5c1
    if-ge v5, v7, :cond_5db

    array-length v2, v9

    move v10, v8

    const/4 v8, 0x0

    :goto_5c6
    if-ge v8, v2, :cond_5d7

    aget-object v14, v24, v8

    array-length v15, v14

    if-ge v5, v15, :cond_5d4

    add-int/lit8 v15, v10, 0x1

    aget v14, v14, v5

    aput v14, v28, v10

    move v10, v15

    :cond_5d4
    add-int/lit8 v8, v8, 0x1

    goto :goto_5c6

    :cond_5d7
    add-int/lit8 v5, v5, 0x1

    move v8, v10

    goto :goto_5c1

    :cond_5db
    add-int/lit8 v2, v29, 0x10

    move v7, v2

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x7

    :goto_5e1
    if-lez v2, :cond_660

    const/4 v14, 0x6

    if-ne v2, v14, :cond_5e8

    add-int/lit8 v2, v2, -0x1

    :cond_5e8
    move/from16 v21, v7

    :goto_5ea
    const/4 v7, 0x0

    :goto_5eb
    const/4 v15, 0x2

    if-ge v7, v15, :cond_644

    aget-object v15, v13, v21

    sub-int v22, v2, v7

    aget-object v14, v15, v22

    if-nez v14, :cond_637

    if-ge v8, v12, :cond_608

    aget v17, v28, v8

    ushr-int v17, v17, v10

    move/from16 v30, v2

    const/4 v5, 0x1

    and-int/lit8 v2, v17, 0x1

    if-ne v2, v5, :cond_605

    const/4 v2, 0x1

    goto :goto_606

    :cond_605
    const/4 v2, 0x0

    :goto_606
    move v5, v2

    goto :goto_60b

    :cond_608
    move/from16 v30, v2

    const/4 v5, 0x0

    :goto_60b
    add-int v2, v21, v22

    const/16 v27, 0x2

    rem-int/lit8 v2, v2, 0x2

    if-nez v2, :cond_615

    xor-int/lit8 v5, v5, 0x1

    :cond_615
    if-eqz v14, :cond_61c

    iput-boolean v5, v14, Lzb/e;->a:Z

    move/from16 v5, v23

    goto :goto_62e

    :cond_61c
    new-instance v19, Lzb/e;

    new-instance v2, Lzb/f;

    invoke-direct {v2, v3, v11}, Lzb/f;-><init>(Lzb/g;Lzb/d;)V

    move-object/from16 v24, v2

    move/from16 v20, v5

    invoke-direct/range {v19 .. v24}, Lzb/e;-><init>(ZIIILzb/f;)V

    move/from16 v5, v23

    aput-object v19, v15, v22

    :goto_62e
    add-int/lit8 v10, v10, -0x1

    const/4 v2, -0x1

    if-ne v10, v2, :cond_63c

    add-int/lit8 v8, v8, 0x1

    const/4 v10, 0x7

    goto :goto_63c

    :cond_637
    move/from16 v30, v2

    move/from16 v5, v23

    const/4 v2, -0x1

    :cond_63c
    :goto_63c
    add-int/lit8 v7, v7, 0x1

    move/from16 v23, v5

    move/from16 v2, v30

    const/4 v14, 0x6

    goto :goto_5eb

    :cond_644
    move/from16 v30, v2

    move/from16 v5, v23

    const/4 v2, -0x1

    add-int v7, v21, v9

    if-ltz v7, :cond_658

    if-gt v5, v7, :cond_650

    goto :goto_658

    :cond_650
    move/from16 v23, v5

    move/from16 v21, v7

    move/from16 v2, v30

    const/4 v14, 0x6

    goto :goto_5ea

    :cond_658
    :goto_658
    sub-int/2addr v7, v9

    neg-int v9, v9

    add-int/lit8 v14, v30, -0x2

    move/from16 v23, v5

    move v2, v14

    goto :goto_5e1

    :cond_660
    move/from16 v5, v23

    mul-int/lit8 v12, v5, 0x19

    new-instance v2, Lac/a;

    invoke-direct {v2, v12, v12}, Lac/a;-><init>(II)V

    new-instance v3, Lyb/a;

    const/4 v12, 0x2

    invoke-direct {v3, v12}, Lkotlin/jvm/internal/m;-><init>(I)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_671
    if-ge v7, v5, :cond_6c5

    aget-object v9, v13, v7

    add-int/lit8 v10, v8, 0x1

    array-length v11, v9

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_67a
    if-ge v12, v11, :cond_6b7

    aget-object v15, v9, v12

    add-int/lit8 v17, v14, 0x1

    if-eqz v15, :cond_6a2

    move/from16 v23, v5

    new-instance v5, Lac/a;

    move/from16 v19, v7

    const/16 v7, 0x19

    invoke-direct {v5, v7, v7}, Lac/a;-><init>(II)V

    invoke-virtual {v3, v15, v5}, Lyb/a;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    mul-int v15, v7, v14

    mul-int v14, v7, v8

    int-to-float v15, v15

    int-to-float v14, v14

    iget-object v7, v2, Lac/a;->d:Landroid/graphics/Canvas;

    iget-object v5, v5, Lac/a;->c:Landroid/graphics/Bitmap;

    move-object/from16 v20, v3

    move-object/from16 v3, v18

    invoke-virtual {v7, v5, v15, v14, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_6aa

    :cond_6a2
    move-object/from16 v20, v3

    move/from16 v23, v5

    move/from16 v19, v7

    move-object/from16 v3, v18

    :goto_6aa
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v18, v3

    move/from16 v14, v17

    move/from16 v7, v19

    move-object/from16 v3, v20

    move/from16 v5, v23

    goto :goto_67a

    :cond_6b7
    move-object/from16 v20, v3

    move/from16 v23, v5

    move/from16 v19, v7

    move-object/from16 v3, v18

    add-int/lit8 v7, v19, 0x1

    move v8, v10

    move-object/from16 v3, v20

    goto :goto_671

    :cond_6c5
    move-object/from16 v3, v18

    iget-object v2, v2, Lac/a;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_6cc
    if-eqz v33, :cond_6e1

    const-string v1, "clipboard"

    move-object/from16 v5, p1

    invoke-virtual {v5, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-eqz v1, :cond_6e1

    invoke-static {v4, v6}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :cond_6e1
    iget-object v1, v0, Lsh/b2;->i:Lpc/l;

    if-eqz v1, :cond_720

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v0, Lsh/b2;->h:Lag/a0;

    if-eqz v1, :cond_6ee

    iget-wide v1, v1, Lag/a0;->a:J

    goto :goto_6fe

    :cond_6ee
    const/16 v25, 0x1

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v1, v1, v4

    double-to-long v1, v1

    :goto_6fe
    new-instance v4, Lsh/b2$a;

    invoke-direct {v4, v0}, Lsh/b2$a;-><init>(Lsh/b2;)V

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v5

    if-gtz v7, :cond_715

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_720

    :cond_715
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_720
    :goto_720
    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_726

    move-object v2, v1

    goto :goto_727

    :cond_726
    move-object v2, v3

    :goto_727
    invoke-virtual {v2}, Lsh/w4;->show()V

    return-void

    :cond_72b
    move-object/from16 v5, p1

    move-object v7, v3

    move-object/from16 v3, v18

    const/4 v12, 0x2

    const/16 v25, 0x1

    const/16 v10, 0x11

    const/16 v14, 0x8

    invoke-virtual {v2, v10, v14}, Lzb/a;->a(II)V

    move-object v3, v7

    const/16 v7, 0x8

    goto/16 :goto_467

    :cond_73f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Code length overflow ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v2, Lzb/a;->b:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_760
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "\'type\' must be greater than 0 and cannot be greater than 40: "

    invoke-static {v14, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

###### Class sh.b2.a (sh.b2$a)
.class public final Lsh/b2$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/b2;


# direct methods
.method public constructor <init>(Lsh/b2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/b2$a;->a:Lsh/b2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lsh/b2$a;->a:Lsh/b2;

    new-instance v1, Lsh/b2$b;

    invoke-direct {v1, v0}, Lsh/b2$b;-><init>(Lsh/b2;)V

    iget-object v2, v0, Lsh/b2;->j:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object v1, v0, Lsh/b2;->k:Lsh/b2$b;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.b2.b (sh.b2$b)
.class public final Lsh/b2$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/b2;


# direct methods
.method public constructor <init>(Lsh/b2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/b2$b;->a:Lsh/b2;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lsh/b2$b;->a:Lsh/b2;

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, v0, Lsh/b2;->i:Lpc/l;

    invoke-interface {v1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lsh/b2;->k:Lsh/b2$b;

    if-eqz v1, :cond_2b

    iget-object v2, v0, Lsh/b2;->j:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    iget-object v0, v0, Lsh/b2;->h:Lag/a0;

    if-eqz v0, :cond_26

    iget-wide v3, v0, Lag/a0;->a:J

    goto :goto_28

    :cond_26
    const-wide/16 v3, 0x3e8

    :goto_28
    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2b
    return-void
.end method
