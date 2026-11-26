###### Class a7.h (a7.h)
.class public final La7/h;
.super Lr6/b;


# instance fields
.field public final b:Ld7/x;

.field public final c:La7/c;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "WebvttDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, La7/h;->b:Ld7/x;

    new-instance v0, La7/c;

    invoke-direct {v0}, La7/c;-><init>()V

    iput-object v0, p0, La7/h;->c:La7/c;

    return-void
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    move-object/from16 v1, p0

    iget-object v0, v1, La7/h;->b:Ld7/x;

    move/from16 v2, p1

    move-object/from16 v3, p3

    invoke-virtual {v0, v2, v3}, Ld7/x;->y(I[B)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :try_start_10
    invoke-static {v0}, La7/i;->c(Ld7/x;)V
    :try_end_13
    .catch Lc5/c1; {:try_start_10 .. :try_end_13} :catch_3cc

    :goto_13
    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_13

    :cond_1e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_23
    :goto_23
    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, 0x0

    :goto_27
    const/4 v9, 0x1

    const/4 v10, 0x2

    if-ne v6, v5, :cond_4b

    iget v7, v0, Ld7/x;->b:I

    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_35

    const/4 v6, 0x0

    goto :goto_27

    :cond_35
    const-string v11, "STYLE"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3f

    const/4 v6, 0x2

    goto :goto_27

    :cond_3f
    const-string v10, "NOTE"

    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_49

    const/4 v6, 0x1

    goto :goto_27

    :cond_49
    const/4 v6, 0x3

    goto :goto_27

    :cond_4b
    invoke-virtual {v0, v7}, Ld7/x;->A(I)V

    if-eqz v6, :cond_3c6

    if-ne v6, v9, :cond_5d

    :goto_52
    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_23

    goto :goto_52

    :cond_5d
    if-ne v6, v10, :cond_386

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_37e

    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    iget-object v6, v1, La7/h;->c:La7/c;

    iget-object v11, v6, La7/c;->a:Ld7/x;

    iget-object v6, v6, La7/c;->b:Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    iget v12, v0, Ld7/x;->b:I

    :goto_73
    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_37a

    iget-object v13, v0, Ld7/x;->a:[B

    iget v14, v0, Ld7/x;->b:I

    invoke-virtual {v11, v14, v13}, Ld7/x;->y(I[B)V

    invoke-virtual {v11, v12}, Ld7/x;->A(I)V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    :goto_8c
    invoke-static {v11}, La7/c;->c(Ld7/x;)V

    invoke-virtual {v11}, Ld7/x;->a()I

    move-result v13

    const-string v14, "{"

    const-string v15, ""

    const/4 v7, 0x5

    if-ge v13, v7, :cond_9d

    :goto_9a
    const/4 v7, 0x0

    goto/16 :goto_105

    :cond_9d
    sget-object v13, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v7, v13}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v7

    const-string v13, "::cue"

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_ac

    goto :goto_9a

    :cond_ac
    iget v7, v11, Ld7/x;->b:I

    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_b5

    goto :goto_9a

    :cond_b5
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_c0

    invoke-virtual {v11, v7}, Ld7/x;->A(I)V

    move-object v7, v15

    goto :goto_105

    :cond_c0
    const-string v7, "("

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f7

    iget v7, v11, Ld7/x;->b:I

    iget v13, v11, Ld7/x;->c:I

    const/16 v16, 0x0

    :goto_ce
    if-ge v7, v13, :cond_e7

    if-nez v16, :cond_e7

    iget-object v8, v11, Ld7/x;->a:[B

    add-int/lit8 v16, v7, 0x1

    aget-byte v7, v8, v7

    int-to-char v7, v7

    const/16 v8, 0x29

    if-ne v7, v8, :cond_df

    const/4 v7, 0x1

    goto :goto_e0

    :cond_df
    const/4 v7, 0x0

    :goto_e0
    move/from16 v19, v16

    move/from16 v16, v7

    move/from16 v7, v19

    goto :goto_ce

    :cond_e7
    add-int/lit8 v7, v7, -0x1

    iget v8, v11, Ld7/x;->b:I

    sub-int/2addr v7, v8

    sget-object v8, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v11, v7, v8}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    goto :goto_f8

    :cond_f7
    const/4 v7, 0x0

    :goto_f8
    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v8

    const-string v13, ")"

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_105

    goto :goto_9a

    :cond_105
    :goto_105
    if-eqz v7, :cond_373

    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_113

    goto/16 :goto_373

    :cond_113
    new-instance v8, La7/d;

    invoke-direct {v8}, La7/d;-><init>()V

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_11f

    goto :goto_185

    :cond_11f
    const/16 v13, 0x5b

    invoke-virtual {v7, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-eq v13, v5, :cond_144

    sget-object v14, La7/c;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    if-eqz v14, :cond_140

    invoke-virtual {v10, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v10, v8, La7/d;->d:Ljava/lang/String;

    :cond_140
    invoke-virtual {v7, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    :cond_144
    sget v10, Ld7/j0;->a:I

    const-string v10, "\\."

    invoke-virtual {v7, v10, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v7

    aget-object v10, v7, v4

    const/16 v13, 0x23

    invoke-virtual {v10, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-eq v13, v5, :cond_165

    invoke-virtual {v10, v4, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v8, La7/d;->b:Ljava/lang/String;

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v10, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, La7/d;->a:Ljava/lang/String;

    goto :goto_167

    :cond_165
    iput-object v10, v8, La7/d;->b:Ljava/lang/String;

    :goto_167
    array-length v10, v7

    if-le v10, v9, :cond_185

    array-length v10, v7

    array-length v13, v7

    if-gt v10, v13, :cond_170

    const/4 v13, 0x1

    goto :goto_171

    :cond_170
    const/4 v13, 0x0

    :goto_171
    invoke-static {v13}, Ld7/a;->b(Z)V

    invoke-static {v7, v9, v10}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    new-instance v10, Ljava/util/HashSet;

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v10, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v10, v8, La7/d;->c:Ljava/util/Set;

    :cond_185
    :goto_185
    const/4 v7, 0x0

    const/4 v10, 0x0

    :goto_187
    const-string v13, "}"

    if-nez v7, :cond_360

    iget v7, v11, Ld7/x;->b:I

    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_19c

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_19a

    goto :goto_19c

    :cond_19a
    const/4 v14, 0x0

    goto :goto_19d

    :cond_19c
    :goto_19c
    const/4 v14, 0x1

    :goto_19d
    if-nez v14, :cond_356

    invoke-virtual {v11, v7}, Ld7/x;->A(I)V

    invoke-static {v11}, La7/c;->c(Ld7/x;)V

    invoke-static {v11, v6}, La7/c;->a(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1b1

    goto/16 :goto_356

    :cond_1b1
    const-string v4, ":"

    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1bf

    goto/16 :goto_356

    :cond_1bf
    invoke-static {v11}, La7/c;->c(Ld7/x;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    :goto_1c8
    const-string v9, ";"

    if-nez v5, :cond_1f4

    iget v1, v11, Ld7/x;->b:I

    move/from16 v17, v5

    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1d8

    const/4 v1, 0x0

    goto :goto_1f8

    :cond_1d8
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_1ed

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1e5

    goto :goto_1ed

    :cond_1e5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p0

    move/from16 v5, v17

    goto :goto_1c8

    :cond_1ed
    :goto_1ed
    invoke-virtual {v11, v1}, Ld7/x;->A(I)V

    const/4 v5, 0x1

    move-object/from16 v1, p0

    goto :goto_1c8

    :cond_1f4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1f8
    if-eqz v1, :cond_356

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_202

    goto/16 :goto_356

    :cond_202
    iget v4, v11, Ld7/x;->b:I

    invoke-static {v11, v6}, La7/c;->b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_20f

    goto :goto_218

    :cond_20f
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_356

    invoke-virtual {v11, v4}, Ld7/x;->A(I)V

    :goto_218
    const-string v4, "color"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22b

    const/4 v4, 0x1

    invoke-static {v1, v4}, Ld7/d;->a(Ljava/lang/String;Z)I

    move-result v1

    iput v1, v8, La7/d;->f:I

    iput-boolean v4, v8, La7/d;->g:Z

    goto/16 :goto_356

    :cond_22b
    const/4 v4, 0x1

    const-string v5, "background-color"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23e

    invoke-static {v1, v4}, Ld7/d;->a(Ljava/lang/String;Z)I

    move-result v1

    iput v1, v8, La7/d;->h:I

    iput-boolean v4, v8, La7/d;->i:Z

    goto/16 :goto_356

    :cond_23e
    const-string v5, "ruby-position"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_25f

    const-string v5, "over"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_252

    iput v4, v8, La7/d;->p:I

    goto/16 :goto_356

    :cond_252
    const-string v4, "under"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_356

    const/4 v1, 0x2

    iput v1, v8, La7/d;->p:I

    goto/16 :goto_356

    :cond_25f
    const-string v4, "text-combine-upright"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27f

    const-string v4, "all"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_27a

    const-string v4, "digits"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_278

    goto :goto_27a

    :cond_278
    const/4 v1, 0x0

    goto :goto_27b

    :cond_27a
    :goto_27a
    const/4 v1, 0x1

    :goto_27b
    iput-boolean v1, v8, La7/d;->q:Z

    goto/16 :goto_356

    :cond_27f
    const-string v4, "text-decoration"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_294

    const-string v4, "underline"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_356

    const/4 v4, 0x1

    iput v4, v8, La7/d;->k:I

    goto/16 :goto_356

    :cond_294
    const-string v4, "font-family"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a4

    invoke-static {v1}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, La7/d;->e:Ljava/lang/String;

    goto/16 :goto_356

    :cond_2a4
    const-string v4, "font-weight"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b9

    const-string v4, "bold"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_356

    const/4 v4, 0x1

    iput v4, v8, La7/d;->l:I

    goto/16 :goto_356

    :cond_2b9
    const/4 v4, 0x1

    const-string v5, "font-style"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2ce

    const-string v5, "italic"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_356

    iput v4, v8, La7/d;->m:I

    goto/16 :goto_356

    :cond_2ce
    const-string v4, "font-size"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_356

    sget-object v4, La7/c;->d:Ljava/util/regex/Pattern;

    invoke-static {v1}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_2ff

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Invalid font-size: \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'."

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "WebvttCssParser"

    invoke-static {v4, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_356

    :cond_2ff
    const/4 v1, 0x2

    invoke-virtual {v4, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_3d4

    :goto_30e
    const/4 v1, -0x1

    goto :goto_330

    :sswitch_310
    const-string v1, "px"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_319

    goto :goto_30e

    :cond_319
    const/4 v1, 0x2

    goto :goto_330

    :sswitch_31b
    const-string v1, "em"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_324

    goto :goto_30e

    :cond_324
    const/4 v1, 0x1

    goto :goto_330

    :sswitch_326
    const-string v1, "%"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32f

    goto :goto_30e

    :cond_32f
    const/4 v1, 0x0

    :goto_330
    packed-switch v1, :pswitch_data_3e2

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :pswitch_339
    const/4 v1, 0x1

    iput v1, v8, La7/d;->n:I

    const/4 v5, 0x2

    goto :goto_348

    :pswitch_33e
    const/4 v1, 0x1

    const/4 v5, 0x2

    iput v5, v8, La7/d;->n:I

    goto :goto_348

    :pswitch_343
    const/4 v1, 0x1

    const/4 v5, 0x2

    const/4 v7, 0x3

    iput v7, v8, La7/d;->n:I

    :goto_348
    invoke-virtual {v4, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    iput v4, v8, La7/d;->o:F

    goto :goto_358

    :cond_356
    :goto_356
    const/4 v1, 0x1

    const/4 v5, 0x2

    :goto_358
    move-object/from16 v1, p0

    move v7, v14

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v9, 0x1

    goto/16 :goto_187

    :cond_360
    const/4 v1, 0x1

    const/4 v5, 0x2

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36b

    invoke-virtual {v12, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_36b
    move-object/from16 v1, p0

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v9, 0x1

    const/4 v10, 0x2

    goto/16 :goto_8c

    :cond_373
    :goto_373
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_376
    :goto_376
    move-object/from16 v1, p0

    goto/16 :goto_23

    :cond_37a
    move-object/from16 v1, p0

    goto/16 :goto_73

    :cond_37e
    new-instance v0, Lr6/f;

    const-string v1, "A style block was found after the first cue."

    invoke-direct {v0, v1}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_386
    const/4 v7, 0x3

    if-ne v6, v7, :cond_376

    sget-object v1, La7/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_393

    const/4 v7, 0x0

    goto :goto_3c0

    :cond_393
    sget-object v4, La7/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_3a5

    const/4 v6, 0x0

    invoke-static {v6, v5, v0, v2}, La7/g;->d(Ljava/lang/String;Ljava/util/regex/Matcher;Ld7/x;Ljava/util/ArrayList;)La7/e;

    move-result-object v7

    goto :goto_3c0

    :cond_3a5
    const/4 v6, 0x0

    invoke-virtual {v0}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3ae

    :cond_3ac
    move-object v7, v6

    goto :goto_3c0

    :cond_3ae
    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_3ac

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4, v0, v2}, La7/g;->d(Ljava/lang/String;Ljava/util/regex/Matcher;Ld7/x;Ljava/util/ArrayList;)La7/e;

    move-result-object v7

    :goto_3c0
    if-eqz v7, :cond_376

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_376

    :cond_3c6
    new-instance v0, La7/k;

    invoke-direct {v0, v3}, La7/k;-><init>(Ljava/util/ArrayList;)V

    return-object v0

    :catch_3cc
    move-exception v0

    new-instance v1, Lr6/f;

    invoke-direct {v1, v0}, Lf5/f;-><init>(Ljava/lang/Throwable;)V

    throw v1

    nop

    :sswitch_data_3d4
    .sparse-switch
        0x25 -> :sswitch_326
        0xca8 -> :sswitch_31b
        0xe08 -> :sswitch_310
    .end sparse-switch

    :pswitch_data_3e2
    .packed-switch 0x0
        :pswitch_343
        :pswitch_33e
        :pswitch_339
    .end packed-switch
.end method
