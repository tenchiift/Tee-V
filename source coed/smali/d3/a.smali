###### Class d3.a (d3.a)
.class public final Ld3/a;
.super Ljava/lang/Object;

# interfaces
.implements Ld3/i;


# instance fields
.field public final a:Ly2/f;

.field public final b:Lm3/r;

.field public final c:Lh3/o;

.field public final d:Lcoil/memory/c;


# direct methods
.method public constructor <init>(Ly2/f;Lm3/r;Lh3/o;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/a;->a:Ly2/f;

    iput-object p2, p0, Ld3/a;->b:Lm3/r;

    iput-object p3, p0, Ld3/a;->c:Lh3/o;

    new-instance p2, Lcoil/memory/c;

    invoke-direct {p2, p1, p3}, Lcoil/memory/c;-><init>(Ly2/f;Lh3/o;)V

    iput-object p2, p0, Ld3/a;->d:Lcoil/memory/c;

    return-void
.end method

.method public static final b(Ld3/a;Lc3/m;Ly2/b;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;
    .registers 15

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p7, Ld3/b;

    if-eqz v0, :cond_16

    move-object v0, p7

    check-cast v0, Ld3/b;

    iget v1, v0, Ld3/b;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_16

    sub-int/2addr v1, v2

    iput v1, v0, Ld3/b;->l:I

    goto :goto_1b

    :cond_16
    new-instance v0, Ld3/b;

    invoke-direct {v0, p0, p7}, Ld3/b;-><init>(Ld3/a;Lic/c;)V

    :goto_1b
    iget-object p7, v0, Ld3/b;->j:Ljava/lang/Object;

    iget v1, v0, Ld3/b;->l:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_4d

    if-ne v1, v3, :cond_45

    iget p0, v0, Ld3/b;->i:I

    iget-object p1, v0, Ld3/b;->g:Ly2/c;

    iget-object p2, v0, Ld3/b;->f:Lh3/l;

    iget-object p3, v0, Ld3/b;->e:Ljava/lang/Object;

    iget-object p4, v0, Ld3/b;->d:Lh3/g;

    iget-object p5, v0, Ld3/b;->c:Ly2/b;

    iget-object p6, v0, Ld3/b;->b:Lc3/m;

    iget-object v1, v0, Ld3/b;->a:Ld3/a;

    invoke-static {p7}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v6, v1

    move v1, p0

    move-object p0, v6

    move-object v6, p6

    move-object p6, p1

    move-object p1, v6

    move-object v6, p5

    move-object p5, p2

    move-object p2, v6

    move-object v6, p4

    move-object p4, p3

    move-object p3, v6

    goto :goto_a4

    :cond_45
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4d
    invoke-static {p7}, Lcc/l;->a(Ljava/lang/Object;)V

    const/4 p7, 0x0

    :goto_51
    iget-object v1, p0, Ld3/a;->a:Ly2/f;

    iget-object v1, p2, Ly2/b;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    :goto_59
    if-ge p7, v4, :cond_74

    invoke-interface {v1, p7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz2/f$a;

    invoke-interface {v5, p1, p5}, Lz2/f$a;->a(Lc3/m;Lh3/l;)Lz2/f;

    move-result-object v5

    if-eqz v5, :cond_71

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    new-instance v1, Lcc/j;

    invoke-direct {v1, v5, p7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_75

    :cond_71
    add-int/lit8 p7, p7, 0x1

    goto :goto_59

    :cond_74
    move-object v1, v2

    :goto_75
    if-eqz v1, :cond_c7

    iget-object p7, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p7, Lz2/f;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    add-int/2addr v1, v3

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, v0, Ld3/b;->a:Ld3/a;

    iput-object p1, v0, Ld3/b;->b:Lc3/m;

    iput-object p2, v0, Ld3/b;->c:Ly2/b;

    iput-object p3, v0, Ld3/b;->d:Lh3/g;

    iput-object p4, v0, Ld3/b;->e:Ljava/lang/Object;

    iput-object p5, v0, Ld3/b;->f:Lh3/l;

    iput-object p6, v0, Ld3/b;->g:Ly2/c;

    iput-object p7, v0, Ld3/b;->h:Lz2/f;

    iput v1, v0, Ld3/b;->i:I

    iput v3, v0, Ld3/b;->l:I

    invoke-interface {p7, v0}, Lz2/f;->a(Lgc/d;)Ljava/lang/Object;

    move-result-object p7

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-ne p7, v4, :cond_a4

    return-object v4

    :cond_a4
    :goto_a4
    check-cast p7, Lz2/e;

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p7, :cond_c5

    new-instance p0, Ld3/a$a;

    iget-object p2, p7, Lz2/e;->a:Landroid/graphics/drawable/Drawable;

    iget-boolean p3, p7, Lz2/e;->b:Z

    iget-object p4, p1, Lc3/m;->c:Lz2/d;

    iget-object p1, p1, Lc3/m;->a:Lz2/r;

    instance-of p5, p1, Lz2/l;

    if-eqz p5, :cond_bc

    check-cast p1, Lz2/l;

    goto :goto_bd

    :cond_bc
    move-object p1, v2

    :goto_bd
    if-eqz p1, :cond_c1

    iget-object v2, p1, Lz2/l;->c:Ljava/lang/String;

    :cond_c1
    invoke-direct {p0, p2, p3, p4, v2}, Ld3/a$a;-><init>(Landroid/graphics/drawable/Drawable;ZLz2/d;Ljava/lang/String;)V

    return-object p0

    :cond_c5
    move p7, v1

    goto :goto_51

    :cond_c7
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unable to create a decoder that supports: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final c(Ld3/a;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    instance-of v2, v1, Ld3/c;

    if-eqz v2, :cond_18

    move-object v2, v1

    check-cast v2, Ld3/c;

    iget v3, v2, Ld3/c;->k:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_18

    sub-int/2addr v3, v4

    iput v3, v2, Ld3/c;->k:I

    :goto_16
    move-object v6, v2

    goto :goto_1e

    :cond_18
    new-instance v2, Ld3/c;

    invoke-direct {v2, v0, v1}, Ld3/c;-><init>(Ld3/a;Lic/c;)V

    goto :goto_16

    :goto_1e
    iget-object v1, v6, Ld3/c;->i:Ljava/lang/Object;

    iget v2, v6, Ld3/c;->k:I

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v3, 0x1

    const/4 v9, 0x0

    sget-object v10, Lhc/a;->a:Lhc/a;

    if-eqz v2, :cond_72

    if-eq v2, v3, :cond_53

    if-eq v2, v8, :cond_3d

    if-ne v2, v7, :cond_35

    invoke-static {v1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_198

    :cond_35
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3d
    iget-object v2, v6, Ld3/c;->e:Lkotlin/jvm/internal/a0;

    iget-object v0, v6, Ld3/c;->d:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/a0;

    iget-object v3, v6, Ld3/c;->c:Ljava/lang/Object;

    check-cast v3, Ly2/c;

    iget-object v4, v6, Ld3/c;->b:Lh3/g;

    iget-object v5, v6, Ld3/c;->a:Ld3/a;

    :try_start_4b
    invoke-static {v1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_50

    goto/16 :goto_110

    :catchall_50
    move-exception v0

    goto/16 :goto_1b7

    :cond_53
    iget-object v0, v6, Ld3/c;->h:Lkotlin/jvm/internal/a0;

    iget-object v2, v6, Ld3/c;->g:Lkotlin/jvm/internal/a0;

    iget-object v3, v6, Ld3/c;->f:Lkotlin/jvm/internal/a0;

    iget-object v4, v6, Ld3/c;->e:Lkotlin/jvm/internal/a0;

    iget-object v5, v6, Ld3/c;->d:Ljava/lang/Object;

    check-cast v5, Ly2/c;

    iget-object v11, v6, Ld3/c;->c:Ljava/lang/Object;

    iget-object v12, v6, Ld3/c;->b:Lh3/g;

    iget-object v13, v6, Ld3/c;->a:Ld3/a;

    :try_start_65
    invoke-static {v1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_50

    move-object/from16 v17, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v19, v11

    move-object v15, v13

    goto :goto_d6

    :cond_72
    invoke-static {v1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance v11, Lkotlin/jvm/internal/a0;

    invoke-direct {v11}, Lkotlin/jvm/internal/a0;-><init>()V

    move-object/from16 v1, p3

    iput-object v1, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v12, Lkotlin/jvm/internal/a0;

    invoke-direct {v12}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v1, v0, Ld3/a;->a:Ly2/f;

    iget-object v1, v1, Ly2/f;->i:Ly2/b;

    iput-object v1, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v13, Lkotlin/jvm/internal/a0;

    invoke-direct {v13}, Lkotlin/jvm/internal/a0;-><init>()V

    :try_start_8e
    iget-object v1, v0, Ld3/a;->c:Lh3/o;

    iget-object v2, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Lh3/l;

    invoke-virtual {v1, v2}, Lh3/o;->d(Lh3/l;)Lh3/l;

    move-result-object v1

    iput-object v1, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v12, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Ly2/b;

    iget-object v2, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v4, v2

    check-cast v4, Lh3/l;

    iput-object v0, v6, Ld3/c;->a:Ld3/a;

    move-object/from16 v2, p1

    iput-object v2, v6, Ld3/c;->b:Lh3/g;

    move-object/from16 v5, p2

    iput-object v5, v6, Ld3/c;->c:Ljava/lang/Object;

    move-object/from16 v14, p4

    iput-object v14, v6, Ld3/c;->d:Ljava/lang/Object;

    iput-object v11, v6, Ld3/c;->e:Lkotlin/jvm/internal/a0;

    iput-object v12, v6, Ld3/c;->f:Lkotlin/jvm/internal/a0;

    iput-object v13, v6, Ld3/c;->g:Lkotlin/jvm/internal/a0;

    iput-object v13, v6, Ld3/c;->h:Lkotlin/jvm/internal/a0;

    iput v3, v6, Ld3/c;->k:I

    move-object v3, v5

    move-object v5, v14

    invoke-virtual/range {v0 .. v6}, Ld3/a;->d(Ly2/b;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_c4
    .catchall {:try_start_8e .. :try_end_c4} :catchall_1b5

    if-ne v1, v10, :cond_c8

    goto/16 :goto_197

    :cond_c8
    move-object/from16 v15, p0

    move-object/from16 v19, p2

    move-object/from16 v21, p4

    move-object/from16 v20, v11

    move-object/from16 v17, v12

    move-object v0, v13

    move-object v2, v0

    move-object/from16 v12, p1

    :goto_d6
    :try_start_d6
    iput-object v1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v0, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lc3/g;

    instance-of v3, v1, Lc3/m;

    if-eqz v3, :cond_11e

    iget-object v0, v12, Lh3/g;->q:Lzc/y;

    new-instance v14, Ld3/d;
    :try_end_e5
    .catchall {:try_start_d6 .. :try_end_e5} :catchall_50

    const/16 v22, 0x0

    move-object/from16 v16, v2

    move-object/from16 v18, v12

    :try_start_eb
    invoke-direct/range {v14 .. v22}, Ld3/d;-><init>(Ld3/a;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lh3/g;Ljava/lang/Object;Lkotlin/jvm/internal/a0;Ly2/c;Lgc/d;)V
    :try_end_ee
    .catchall {:try_start_eb .. :try_end_ee} :catchall_119

    move-object/from16 v4, v18

    move-object/from16 v11, v20

    move-object/from16 v3, v21

    :try_start_f4
    iput-object v15, v6, Ld3/c;->a:Ld3/a;

    iput-object v4, v6, Ld3/c;->b:Lh3/g;

    iput-object v3, v6, Ld3/c;->c:Ljava/lang/Object;

    iput-object v11, v6, Ld3/c;->d:Ljava/lang/Object;

    iput-object v2, v6, Ld3/c;->e:Lkotlin/jvm/internal/a0;

    iput-object v9, v6, Ld3/c;->f:Lkotlin/jvm/internal/a0;

    iput-object v9, v6, Ld3/c;->g:Lkotlin/jvm/internal/a0;

    iput-object v9, v6, Ld3/c;->h:Lkotlin/jvm/internal/a0;

    iput v8, v6, Ld3/c;->k:I

    invoke-static {v0, v14, v6}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_10e

    goto/16 :goto_197

    :cond_10e
    move-object v0, v11

    move-object v5, v15

    :goto_110
    check-cast v1, Ld3/a$a;

    move-object v11, v0

    move-object/from16 v17, v5

    :goto_115
    move-object/from16 v21, v3

    move-object v12, v4

    goto :goto_13d

    :catchall_119
    move-exception v0

    move-object/from16 v2, v16

    goto/16 :goto_1b7

    :cond_11e
    move-object v4, v12

    move-object/from16 v11, v20

    move-object/from16 v3, v21

    instance-of v1, v1, Lc3/f;

    if-eqz v1, :cond_1af

    new-instance v1, Ld3/a$a;

    move-object v5, v0

    check-cast v5, Lc3/f;

    iget-object v5, v5, Lc3/f;->a:Landroid/graphics/drawable/Drawable;

    move-object v8, v0

    check-cast v8, Lc3/f;

    iget-boolean v8, v8, Lc3/f;->b:Z

    check-cast v0, Lc3/f;

    iget-object v0, v0, Lc3/f;->c:Lz2/d;

    invoke-direct {v1, v5, v8, v0, v9}, Ld3/a$a;-><init>(Landroid/graphics/drawable/Drawable;ZLz2/d;Ljava/lang/String;)V
    :try_end_13a
    .catchall {:try_start_f4 .. :try_end_13a} :catchall_50

    move-object/from16 v17, v15

    goto :goto_115

    :goto_13d
    iget-object v0, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    instance-of v2, v0, Lc3/m;

    if-eqz v2, :cond_146

    check-cast v0, Lc3/m;

    goto :goto_147

    :cond_146
    move-object v0, v9

    :goto_147
    if-eqz v0, :cond_150

    iget-object v0, v0, Lc3/m;->a:Lz2/r;

    if-eqz v0, :cond_150

    invoke-static {v0}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_150
    iget-object v0, v11, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object/from16 v19, v0

    check-cast v19, Lh3/l;

    iput-object v9, v6, Ld3/c;->a:Ld3/a;

    iput-object v9, v6, Ld3/c;->b:Lh3/g;

    iput-object v9, v6, Ld3/c;->c:Ljava/lang/Object;

    iput-object v9, v6, Ld3/c;->d:Ljava/lang/Object;

    iput-object v9, v6, Ld3/c;->e:Lkotlin/jvm/internal/a0;

    iput-object v9, v6, Ld3/c;->f:Lkotlin/jvm/internal/a0;

    iput-object v9, v6, Ld3/c;->g:Lkotlin/jvm/internal/a0;

    iput-object v9, v6, Ld3/c;->h:Lkotlin/jvm/internal/a0;

    iput v7, v6, Ld3/c;->k:I

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v12, Lh3/g;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_174

    goto :goto_195

    :cond_174
    iget-object v2, v1, Ld3/a$a;->a:Landroid/graphics/drawable/Drawable;

    instance-of v2, v2, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v2, :cond_17f

    iget-boolean v2, v12, Lh3/g;->k:Z

    if-nez v2, :cond_17f

    goto :goto_195

    :cond_17f
    iget-object v2, v12, Lh3/g;->r:Lzc/y;

    new-instance v16, Ld3/h;

    const/16 v23, 0x0

    move-object/from16 v20, v0

    move-object/from16 v18, v1

    move-object/from16 v22, v12

    invoke-direct/range {v16 .. v23}, Ld3/h;-><init>(Ld3/a;Ld3/a$a;Lh3/l;Ljava/util/List;Ly2/c;Lh3/g;Lgc/d;)V

    move-object/from16 v0, v16

    invoke-static {v2, v0, v6}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    :goto_195
    if-ne v1, v10, :cond_198

    :goto_197
    return-object v10

    :cond_198
    :goto_198
    check-cast v1, Ld3/a$a;

    iget-object v0, v1, Ld3/a$a;->a:Landroid/graphics/drawable/Drawable;

    instance-of v2, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_1a3

    move-object v9, v0

    check-cast v9, Landroid/graphics/drawable/BitmapDrawable;

    :cond_1a3
    if-eqz v9, :cond_1ae

    invoke-virtual {v9}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1ae

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->prepareToDraw()V

    :cond_1ae
    return-object v1

    :cond_1af
    :try_start_1af
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
    :try_end_1b5
    .catchall {:try_start_1af .. :try_end_1b5} :catchall_50

    :catchall_1b5
    move-exception v0

    move-object v2, v13

    :goto_1b7
    iget-object v1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    instance-of v2, v1, Lc3/m;

    if-eqz v2, :cond_1c0

    move-object v9, v1

    check-cast v9, Lc3/m;

    :cond_1c0
    if-eqz v9, :cond_1c9

    iget-object v1, v9, Lc3/m;->a:Lz2/r;

    if-eqz v1, :cond_1c9

    invoke-static {v1}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_1c9
    throw v0
.end method


# virtual methods
.method public final a(Ld3/k;Lgc/d;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v7, p1

    move-object/from16 v0, p2

    iget-object v2, v1, Ld3/a;->d:Lcoil/memory/c;

    instance-of v3, v0, Ld3/f;

    if-eqz v3, :cond_1c

    move-object v3, v0

    check-cast v3, Ld3/f;

    iget v4, v3, Ld3/f;->e:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_1c

    sub-int/2addr v4, v5

    iput v4, v3, Ld3/f;->e:I

    :goto_1a
    move-object v9, v3

    goto :goto_24

    :cond_1c
    new-instance v3, Ld3/f;

    check-cast v0, Lic/c;

    invoke-direct {v3, v1, v0}, Ld3/f;-><init>(Ld3/a;Lic/c;)V

    goto :goto_1a

    :goto_24
    iget-object v0, v9, Ld3/f;->c:Ljava/lang/Object;

    iget v3, v9, Ld3/f;->e:I

    const/4 v10, 0x1

    if-eqz v3, :cond_41

    if-ne v3, v10, :cond_39

    iget-object v2, v9, Ld3/f;->b:Ld3/k;

    iget-object v3, v9, Ld3/f;->a:Ld3/a;

    :try_start_31
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    return-object v0

    :catchall_35
    move-exception v0

    move-object v7, v2

    goto/16 :goto_bb

    :cond_39
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_41
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_44
    iget-object v0, v7, Ld3/k;->d:Lh3/g;

    iget-object v3, v0, Lh3/g;->b:Ljava/lang/Object;

    iget-object v4, v7, Ld3/k;->e:Li3/g;

    sget-object v5, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    iget-object v5, v7, Ld3/k;->f:Ly2/c;

    iget-object v6, v1, Ld3/a;->c:Lh3/o;

    invoke-virtual {v6, v0, v4}, Lh3/o;->c(Lh3/g;Li3/g;)Lh3/l;

    move-result-object v6

    iget-object v8, v6, Lh3/l;->e:Li3/f;

    iget-object v11, v1, Ld3/a;->a:Ly2/f;

    iget-object v11, v11, Ly2/f;->i:Ly2/b;

    iget-object v11, v11, Ly2/b;->b:Ljava/util/List;

    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_64
    if-ge v13, v12, :cond_89

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcc/j;

    iget-object v15, v14, Lcc/j;->a:Ljava/lang/Object;

    check-cast v15, Lf3/d;

    iget-object v14, v14, Lcc/j;->b:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v10

    if-eqz v10, :cond_85

    invoke-interface {v15, v3, v6}, Lf3/d;->a(Ljava/lang/Object;Lh3/l;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_85

    move-object v3, v10

    :cond_85
    add-int/lit8 v13, v13, 0x1

    const/4 v10, 0x1

    goto :goto_64

    :cond_89
    move-object v10, v6

    invoke-virtual {v2, v0, v3, v10, v5}, Lcoil/memory/c;->b(Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;)Lcoil/memory/MemoryCache$Key;

    move-result-object v6

    if-eqz v6, :cond_98

    invoke-virtual {v2, v0, v6, v4, v8}, Lcoil/memory/c;->a(Lh3/g;Lcoil/memory/MemoryCache$Key;Li3/g;Li3/f;)Lcoil/memory/MemoryCache$b;

    move-result-object v2

    goto :goto_99

    :catchall_95
    move-exception v0

    move-object v3, v1

    goto :goto_bb

    :cond_98
    const/4 v2, 0x0

    :goto_99
    if-eqz v2, :cond_a0

    invoke-static {v7, v0, v6, v2}, Lcoil/memory/c;->c(Ld3/i$a;Lh3/g;Lcoil/memory/MemoryCache$Key;Lcoil/memory/MemoryCache$b;)Lh3/p;

    move-result-object v0

    return-object v0

    :cond_a0
    iget-object v11, v0, Lh3/g;->p:Lzc/y;

    move-object v2, v0

    new-instance v0, Ld3/g;

    const/4 v8, 0x0

    move-object v4, v10

    invoke-direct/range {v0 .. v8}, Ld3/g;-><init>(Ld3/a;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lcoil/memory/MemoryCache$Key;Ld3/i$a;Lgc/d;)V

    iput-object v1, v9, Ld3/f;->a:Ld3/a;

    iput-object v7, v9, Ld3/f;->b:Ld3/k;

    const/4 v2, 0x1

    iput v2, v9, Ld3/f;->e:I

    invoke-static {v11, v0, v9}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object v0
    :try_end_b5
    .catchall {:try_start_44 .. :try_end_b5} :catchall_95

    sget-object v2, Lhc/a;->a:Lhc/a;

    if-ne v0, v2, :cond_ba

    return-object v2

    :cond_ba
    return-object v0

    :goto_bb
    instance-of v2, v0, Ljava/util/concurrent/CancellationException;

    if-nez v2, :cond_ca

    iget-object v2, v3, Ld3/a;->c:Lh3/o;

    invoke-interface {v7}, Ld3/i$a;->a()Lh3/g;

    move-result-object v2

    invoke-static {v2, v0}, Lh3/o;->a(Lh3/g;Ljava/lang/Throwable;)Lh3/e;

    move-result-object v0

    return-object v0

    :cond_ca
    throw v0
.end method

.method public final d(Ly2/b;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p6

    instance-of v1, v0, Ld3/e;

    if-eqz v1, :cond_17

    move-object v1, v0

    check-cast v1, Ld3/e;

    iget v2, v1, Ld3/e;->k:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_17

    sub-int/2addr v2, v3

    iput v2, v1, Ld3/e;->k:I

    move-object/from16 v2, p0

    goto :goto_1e

    :cond_17
    new-instance v1, Ld3/e;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ld3/e;-><init>(Ld3/a;Lic/c;)V

    :goto_1e
    iget-object v0, v1, Ld3/e;->i:Ljava/lang/Object;

    iget v3, v1, Ld3/e;->k:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_52

    if-ne v3, v5, :cond_4a

    iget v3, v1, Ld3/e;->h:I

    iget-object v6, v1, Ld3/e;->f:Ly2/c;

    iget-object v7, v1, Ld3/e;->e:Lh3/l;

    iget-object v8, v1, Ld3/e;->d:Ljava/lang/Object;

    iget-object v9, v1, Ld3/e;->c:Lh3/g;

    iget-object v10, v1, Ld3/e;->b:Ly2/b;

    iget-object v11, v1, Ld3/e;->a:Ld3/a;

    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object/from16 v16, v9

    move-object v9, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v8

    move v8, v3

    move-object/from16 v3, v16

    move-object/from16 v16, v7

    move-object v7, v6

    move-object/from16 v6, v16

    goto/16 :goto_cc

    :cond_4a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_52
    invoke-static {v0}, Lcc/l;->a(Ljava/lang/Object;)V

    const/4 v0, 0x0

    move-object/from16 v0, p1

    move-object/from16 v3, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object v9, v1

    move-object v11, v2

    const/4 v8, 0x0

    move-object/from16 v1, p2

    :goto_63
    iget-object v10, v11, Ld3/a;->a:Ly2/f;

    iget-object v10, v0, Ly2/b;->d:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v12

    :goto_6b
    if-ge v8, v12, :cond_98

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcc/j;

    iget-object v14, v13, Lcc/j;->a:Ljava/lang/Object;

    check-cast v14, Lc3/h$a;

    iget-object v13, v13, Lcc/j;->b:Ljava/lang/Object;

    check-cast v13, Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v13

    if-eqz v13, :cond_95

    invoke-interface {v14, v3, v6}, Lc3/h$a;->a(Ljava/lang/Object;Lh3/l;)Lc3/h;

    move-result-object v13

    if-eqz v13, :cond_95

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v10, Lcc/j;

    invoke-direct {v10, v13, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_99

    :cond_95
    add-int/lit8 v8, v8, 0x1

    goto :goto_6b

    :cond_98
    move-object v10, v4

    :goto_99
    if-eqz v10, :cond_e9

    iget-object v8, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Lc3/h;

    iget-object v10, v10, Lcc/j;->b:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    add-int/2addr v10, v5

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v11, v9, Ld3/e;->a:Ld3/a;

    iput-object v0, v9, Ld3/e;->b:Ly2/b;

    iput-object v1, v9, Ld3/e;->c:Lh3/g;

    iput-object v3, v9, Ld3/e;->d:Ljava/lang/Object;

    iput-object v6, v9, Ld3/e;->e:Lh3/l;

    iput-object v7, v9, Ld3/e;->f:Ly2/c;

    iput-object v8, v9, Ld3/e;->g:Lc3/h;

    iput v10, v9, Ld3/e;->h:I

    iput v5, v9, Ld3/e;->k:I

    invoke-interface {v8, v9}, Lc3/h;->a(Lgc/d;)Ljava/lang/Object;

    move-result-object v8

    sget-object v12, Lhc/a;->a:Lhc/a;

    if-ne v8, v12, :cond_c6

    return-object v12

    :cond_c6
    move/from16 v16, v10

    move-object v10, v0

    move-object v0, v8

    move/from16 v8, v16

    :goto_cc
    move-object v12, v0

    check-cast v12, Lc3/g;

    :try_start_cf
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_d2
    .catchall {:try_start_cf .. :try_end_d2} :catchall_d7

    if-eqz v12, :cond_d5

    return-object v12

    :cond_d5
    move-object v0, v10

    goto :goto_63

    :catchall_d7
    move-exception v0

    instance-of v1, v12, Lc3/m;

    if-eqz v1, :cond_df

    move-object v4, v12

    check-cast v4, Lc3/m;

    :cond_df
    if-eqz v4, :cond_e8

    iget-object v1, v4, Lc3/m;->a:Lz2/r;

    if-eqz v1, :cond_e8

    invoke-static {v1}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_e8
    throw v0

    :cond_e9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to create a fetcher that supports: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

###### Class d3.a.C0210a (d3.a$a)
.class public final Ld3/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/graphics/drawable/Drawable;

.field public final b:Z

.field public final c:Lz2/d;

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;ZLz2/d;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/a$a;->a:Landroid/graphics/drawable/Drawable;

    iput-boolean p2, p0, Ld3/a$a;->b:Z

    iput-object p3, p0, Ld3/a$a;->c:Lz2/d;

    iput-object p4, p0, Ld3/a$a;->d:Ljava/lang/String;

    return-void
.end method
