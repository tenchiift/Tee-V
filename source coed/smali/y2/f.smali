###### Class y2.f (y2.f)
.class public final Ly2/f;
.super Ljava/lang/Object;

# interfaces
.implements Ly2/d;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lh3/b;

.field public final c:Lcc/n;

.field public final d:Lcc/n;

.field public final e:Ljava/lang/Object;

.field public final f:Lm3/o;

.field public final g:Led/e;

.field public final h:Lh3/o;

.field public final i:Ly2/b;

.field public final j:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lh3/b;Lcc/n;Lcc/n;Lcc/e;Ly2/b;Lm3/o;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly2/f;->a:Landroid/content/Context;

    iput-object p2, p0, Ly2/f;->b:Lh3/b;

    iput-object p3, p0, Ly2/f;->c:Lcc/n;

    iput-object p4, p0, Ly2/f;->d:Lcc/n;

    iput-object p5, p0, Ly2/f;->e:Ljava/lang/Object;

    iput-object p7, p0, Ly2/f;->f:Lm3/o;

    new-instance p1, Lzc/a2;

    invoke-direct {p1}, Lzc/m1;-><init>()V

    sget-object p2, Lzc/r0;->a:Lgd/c;

    sget-object p2, Led/r;->a:Lad/g;

    invoke-virtual {p2}, Lad/g;->T()Lad/g;

    move-result-object p2

    invoke-static {p1, p2}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    new-instance p2, Ly2/k;

    invoke-direct {p2, p0}, Ly2/k;-><init>(Ly2/f;)V

    invoke-interface {p1, p2}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    invoke-static {p1}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object p1

    iput-object p1, p0, Ly2/f;->g:Led/e;

    new-instance p1, Lm3/r;

    invoke-direct {p1, p0}, Lm3/r;-><init>(Ly2/f;)V

    new-instance p2, Lh3/o;

    invoke-direct {p2, p0, p1}, Lh3/o;-><init>(Ly2/f;Lm3/r;)V

    iput-object p2, p0, Ly2/f;->h:Lh3/o;

    new-instance p3, Ly2/b$a;

    invoke-direct {p3, p6}, Ly2/b$a;-><init>(Ly2/b;)V

    new-instance p6, Lf3/c;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    const-class v0, Lokhttp3/HttpUrl;

    invoke-virtual {p3, p6, v0}, Ly2/b$a;->b(Lf3/d;Ljava/lang/Class;)V

    new-instance p6, Lf3/g;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    const-class v0, Ljava/lang/String;

    invoke-virtual {p3, p6, v0}, Ly2/b$a;->b(Lf3/d;Ljava/lang/Class;)V

    new-instance p6, Lf3/b;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    const-class v0, Landroid/net/Uri;

    invoke-virtual {p3, p6, v0}, Ly2/b$a;->b(Lf3/d;Ljava/lang/Class;)V

    new-instance p6, Lf3/f;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3, p6, v0}, Ly2/b$a;->b(Lf3/d;Ljava/lang/Class;)V

    new-instance p6, Lf3/e;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    const-class v1, Ljava/lang/Integer;

    invoke-virtual {p3, p6, v1}, Ly2/b$a;->b(Lf3/d;Ljava/lang/Class;)V

    new-instance p6, Lf3/a;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    const-class v1, [B

    invoke-virtual {p3, p6, v1}, Ly2/b$a;->b(Lf3/d;Ljava/lang/Class;)V

    new-instance p6, Le3/c;

    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lcc/j;

    invoke-direct {v1, p6, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p6, p3, Ly2/b$a;->c:Ljava/util/ArrayList;

    invoke-virtual {p6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Le3/a;

    iget-boolean v2, p7, Lm3/o;->a:Z

    invoke-direct {v1, v2}, Le3/a;-><init>(Z)V

    new-instance v2, Lcc/j;

    const-class v3, Ljava/io/File;

    invoke-direct {v2, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p6, Lc3/j$a;

    iget-boolean v1, p7, Lm3/o;->c:Z

    invoke-direct {p6, p5, p4, v1}, Lc3/j$a;-><init>(Lcc/e;Lcc/n;Z)V

    invoke-virtual {p3, p6, v0}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/i$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3, p4, v3}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/a$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3, p4, v0}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/d$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3, p4, v0}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/l$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p3, p4, v0}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/e$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    const-class p5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p3, p4, p5}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/b$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    const-class p5, Landroid/graphics/Bitmap;

    invoke-virtual {p3, p4, p5}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lc3/c$a;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    const-class p5, Ljava/nio/ByteBuffer;

    invoke-virtual {p3, p4, p5}, Ly2/b$a;->a(Lc3/h$a;Ljava/lang/Class;)V

    new-instance p4, Lz2/b$b;

    iget p5, p7, Lm3/o;->d:I

    iget-object p6, p7, Lm3/o;->e:Lz2/i;

    invoke-direct {p4, p5, p6}, Lz2/b$b;-><init>(ILz2/i;)V

    iget-object p5, p3, Ly2/b$a;->e:Ljava/util/ArrayList;

    invoke-virtual {p5, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p3}, Ly2/b$a;->c()Ly2/b;

    move-result-object p3

    iput-object p3, p0, Ly2/f;->i:Ly2/b;

    iget-object p3, p3, Ly2/b;->a:Ljava/util/List;

    check-cast p3, Ljava/util/Collection;

    new-instance p4, Ld3/a;

    invoke-direct {p4, p0, p1, p2}, Ld3/a;-><init>(Ly2/f;Lm3/r;Lh3/o;)V

    invoke-static {p3, p4}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ly2/f;->j:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    return-void
.end method

.method public static final e(Ly2/f;Lh3/g;ILic/c;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move-object/from16 v0, p3

    instance-of v2, v0, Ly2/i;

    if-eqz v2, :cond_1a

    move-object v2, v0

    check-cast v2, Ly2/i;

    iget v3, v2, Ly2/i;->h:I

    const/high16 v5, -0x80000000

    and-int v6, v3, v5

    if-eqz v6, :cond_1a

    sub-int/2addr v3, v5

    iput v3, v2, Ly2/i;->h:I

    :goto_18
    move-object v0, v2

    goto :goto_20

    :cond_1a
    new-instance v2, Ly2/i;

    invoke-direct {v2, v1, v0}, Ly2/i;-><init>(Ly2/f;Lic/c;)V

    goto :goto_18

    :goto_20
    iget-object v2, v0, Ly2/i;->f:Ljava/lang/Object;

    iget v3, v0, Ly2/i;->h:I

    const/4 v8, 0x3

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    sget-object v12, Lhc/a;->a:Lhc/a;

    if-eqz v3, :cond_7b

    if-eq v3, v10, :cond_6c

    if-eq v3, v9, :cond_4e

    if-ne v3, v8, :cond_46

    iget-object v1, v0, Ly2/i;->d:Ly2/c;

    iget-object v3, v0, Ly2/i;->c:Lh3/g;

    iget-object v4, v0, Ly2/i;->b:Lh3/n;

    iget-object v5, v0, Ly2/i;->a:Ly2/f;

    :try_start_3a
    invoke-static {v2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_40

    move-object v15, v5

    goto/16 :goto_144

    :catchall_40
    move-exception v0

    move-object v2, v4

    move-object v4, v1

    move-object v1, v5

    goto/16 :goto_1b0

    :cond_46
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4e
    iget-object v1, v0, Ly2/i;->e:Landroid/graphics/Bitmap;

    iget-object v3, v0, Ly2/i;->d:Ly2/c;

    iget-object v4, v0, Ly2/i;->c:Lh3/g;

    iget-object v5, v0, Ly2/i;->b:Lh3/n;

    iget-object v6, v0, Ly2/i;->a:Ly2/f;

    :try_start_58
    invoke-static {v2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_64

    move-object/from16 v18, v1

    move-object/from16 v17, v3

    move-object v14, v4

    move-object v4, v5

    move-object v15, v6

    goto/16 :goto_11d

    :catchall_64
    move-exception v0

    move-object v1, v4

    move-object v4, v3

    move-object v3, v1

    move-object v2, v5

    move-object v1, v6

    goto/16 :goto_1b0

    :cond_6c
    iget-object v1, v0, Ly2/i;->d:Ly2/c;

    iget-object v3, v0, Ly2/i;->c:Lh3/g;

    iget-object v4, v0, Ly2/i;->b:Lh3/n;

    iget-object v5, v0, Ly2/i;->a:Ly2/f;

    :try_start_74
    invoke-static {v2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_77
    .catchall {:try_start_74 .. :try_end_77} :catchall_40

    move-object v2, v4

    move-object v4, v1

    move-object v1, v5

    goto :goto_df

    :cond_7b
    invoke-static {v2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v2, v1, Ly2/f;->h:Lh3/o;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v3

    invoke-static {v3}, La1/h;->j(Lgc/f;)Lzc/j1;

    move-result-object v7

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v4, Lh3/g;->s:Landroidx/lifecycle/k;

    iget-object v3, v4, Lh3/g;->c:Lj3/b;

    instance-of v5, v3, Lj3/c;

    if-eqz v5, :cond_a3

    new-instance v5, Lh3/s;

    iget-object v2, v2, Lh3/o;->a:Ly2/f;

    check-cast v3, Lj3/c;

    move-object/from16 v20, v3

    move-object v3, v2

    move-object v2, v5

    move-object/from16 v5, v20

    invoke-direct/range {v2 .. v7}, Lh3/s;-><init>(Ly2/f;Lh3/g;Lj3/c;Landroidx/lifecycle/k;Lzc/j1;)V

    goto :goto_a8

    :cond_a3
    new-instance v2, Lh3/a;

    invoke-direct {v2, v6, v7}, Lh3/a;-><init>(Landroidx/lifecycle/k;Lzc/j1;)V

    :goto_a8
    invoke-interface {v2}, Lh3/n;->g()V

    iget-object v3, v4, Lh3/g;->a:Landroid/content/Context;

    new-instance v5, Lh3/g$a;

    invoke-direct {v5, v4, v3}, Lh3/g$a;-><init>(Lh3/g;Landroid/content/Context;)V

    iget-object v3, v1, Ly2/f;->b:Lh3/b;

    iput-object v3, v5, Lh3/g$a;->b:Lh3/b;

    iput-object v11, v5, Lh3/g$a;->u:Li3/f;

    invoke-virtual {v5}, Lh3/g$a;->a()Lh3/g;

    move-result-object v3

    sget-object v4, Ly2/c;->a:Ly2/c$a;

    :try_start_be
    iget-object v5, v3, Lh3/g;->b:Ljava/lang/Object;

    sget-object v6, Lh3/i;->a:Lh3/i;

    if-eq v5, v6, :cond_1a8

    invoke-interface {v2}, Lh3/n;->start()V

    if-nez p2, :cond_df

    iget-object v5, v3, Lh3/g;->s:Landroidx/lifecycle/k;

    iput-object v1, v0, Ly2/i;->a:Ly2/f;

    iput-object v2, v0, Ly2/i;->b:Lh3/n;

    iput-object v3, v0, Ly2/i;->c:Lh3/g;

    iput-object v4, v0, Ly2/i;->d:Ly2/c;

    iput v10, v0, Ly2/i;->h:I

    invoke-static {v5, v0}, Lm3/g;->a(Landroidx/lifecycle/k;Lic/c;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v12, :cond_df

    goto :goto_141

    :catchall_dc
    move-exception v0

    goto/16 :goto_1b0

    :cond_df
    :goto_df
    invoke-virtual {v1}, Ly2/f;->d()Lcoil/memory/MemoryCache;

    move-result-object v5

    if-eqz v5, :cond_e8

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_e8
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v3, Lh3/g;->w:Ljava/lang/Integer;

    iget-object v6, v3, Lh3/g;->z:Lh3/b;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v5}, Lm3/h;->b(Lh3/g;Ljava/lang/Integer;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    iget-object v6, v3, Lh3/g;->c:Lj3/b;

    if-eqz v6, :cond_fd

    invoke-interface {v6, v5}, Lj3/b;->e(Landroid/graphics/drawable/Drawable;)V

    :cond_fd
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v3, Lh3/g;->t:Li3/h;

    iput-object v1, v0, Ly2/i;->a:Ly2/f;

    iput-object v2, v0, Ly2/i;->b:Lh3/n;

    iput-object v3, v0, Ly2/i;->c:Lh3/g;

    iput-object v4, v0, Ly2/i;->d:Ly2/c;

    iput-object v11, v0, Ly2/i;->e:Landroid/graphics/Bitmap;

    iput v9, v0, Ly2/i;->h:I

    invoke-interface {v5, v0}, Li3/h;->a(Ly2/i;)Ljava/lang/Object;

    move-result-object v5
    :try_end_112
    .catchall {:try_start_be .. :try_end_112} :catchall_dc

    if-ne v5, v12, :cond_115

    goto :goto_141

    :cond_115
    move-object v15, v1

    move-object v14, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v11

    move-object v4, v2

    move-object v2, v5

    :goto_11d
    :try_start_11d
    move-object/from16 v16, v2

    check-cast v16, Li3/g;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v14, Lh3/g;->o:Lzc/y;

    new-instance v13, Ly2/j;

    const/16 v19, 0x0

    invoke-direct/range {v13 .. v19}, Ly2/j;-><init>(Lh3/g;Ly2/f;Li3/g;Ly2/c;Landroid/graphics/Bitmap;Lgc/d;)V
    :try_end_12d
    .catchall {:try_start_11d .. :try_end_12d} :catchall_1a4

    move-object/from16 v3, v17

    :try_start_12f
    iput-object v15, v0, Ly2/i;->a:Ly2/f;

    iput-object v4, v0, Ly2/i;->b:Lh3/n;

    iput-object v14, v0, Ly2/i;->c:Lh3/g;

    iput-object v3, v0, Ly2/i;->d:Ly2/c;

    iput-object v11, v0, Ly2/i;->e:Landroid/graphics/Bitmap;

    iput v8, v0, Ly2/i;->h:I

    invoke-static {v1, v13, v0}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object v2
    :try_end_13f
    .catchall {:try_start_12f .. :try_end_13f} :catchall_19e

    if-ne v2, v12, :cond_142

    :goto_141
    return-object v12

    :cond_142
    move-object v1, v3

    move-object v3, v14

    :goto_144
    :try_start_144
    check-cast v2, Lh3/h;

    instance-of v0, v2, Lh3/p;

    if-eqz v0, :cond_185

    move-object v0, v2

    check-cast v0, Lh3/p;

    iget-object v5, v3, Lh3/g;->c:Lj3/b;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v6, v0, Lh3/p;->b:Lh3/g;

    iget-object v7, v0, Lh3/p;->a:Landroid/graphics/drawable/Drawable;

    instance-of v8, v5, Lj3/a;

    if-nez v8, :cond_160

    if-eqz v5, :cond_174

    :goto_15c
    invoke-interface {v5, v7}, Lj3/b;->d(Landroid/graphics/drawable/Drawable;)V

    goto :goto_174

    :cond_160
    iget-object v8, v6, Lh3/g;->h:Ll3/c$a;

    move-object v9, v5

    check-cast v9, Lj3/a;

    invoke-interface {v8, v9, v0}, Ll3/c$a;->a(Lj3/a;Lh3/h;)Ll3/c;

    move-result-object v0

    instance-of v8, v0, Ll3/b;

    if-eqz v8, :cond_16e

    goto :goto_15c

    :cond_16e
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Ll3/c;->a()V

    :cond_174
    :goto_174
    invoke-interface {v1}, Lh3/g$b;->onSuccess()V

    iget-object v0, v6, Lh3/g;->d:Lh3/g$b;

    if-eqz v0, :cond_194

    invoke-interface {v0}, Lh3/g$b;->onSuccess()V

    goto :goto_194

    :goto_17f
    move-object v2, v4

    move-object v4, v1

    move-object v1, v15

    goto :goto_1b0

    :catchall_183
    move-exception v0

    goto :goto_17f

    :cond_185
    instance-of v0, v2, Lh3/e;

    if-eqz v0, :cond_198

    move-object v0, v2

    check-cast v0, Lh3/e;

    iget-object v5, v3, Lh3/g;->c:Lj3/b;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v5, v1}, Ly2/f;->f(Lh3/e;Lj3/b;Ly2/c;)V
    :try_end_194
    .catchall {:try_start_144 .. :try_end_194} :catchall_183

    :cond_194
    :goto_194
    invoke-interface {v4}, Lh3/n;->a()V

    return-object v2

    :cond_198
    :try_start_198
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
    :try_end_19e
    .catchall {:try_start_198 .. :try_end_19e} :catchall_183

    :catchall_19e
    move-exception v0

    :goto_19f
    move-object v2, v4

    move-object v1, v15

    move-object v4, v3

    move-object v3, v14

    goto :goto_1b0

    :catchall_1a4
    move-exception v0

    move-object/from16 v3, v17

    goto :goto_19f

    :cond_1a8
    :try_start_1a8
    new-instance v0, Lh3/j;

    const-string v5, "The request\'s data is null."

    invoke-direct {v0, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1b0
    .catchall {:try_start_1a8 .. :try_end_1b0} :catchall_dc

    :goto_1b0
    :try_start_1b0
    instance-of v5, v0, Ljava/util/concurrent/CancellationException;

    if-nez v5, :cond_1c8

    iget-object v1, v1, Ly2/f;->h:Lh3/o;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3, v0}, Lh3/o;->a(Lh3/g;Ljava/lang/Throwable;)Lh3/e;

    move-result-object v0

    iget-object v1, v3, Lh3/g;->c:Lj3/b;

    invoke-static {v0, v1, v4}, Ly2/f;->f(Lh3/e;Lj3/b;Ly2/c;)V
    :try_end_1c2
    .catchall {:try_start_1b0 .. :try_end_1c2} :catchall_1c6

    invoke-interface {v2}, Lh3/n;->a()V

    return-object v0

    :catchall_1c6
    move-exception v0

    goto :goto_1d1

    :cond_1c8
    :try_start_1c8
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v3, Lh3/g;->d:Lh3/g$b;

    throw v0
    :try_end_1d1
    .catchall {:try_start_1c8 .. :try_end_1d1} :catchall_1c6

    :goto_1d1
    invoke-interface {v2}, Lh3/n;->a()V

    throw v0
.end method

.method public static f(Lh3/e;Lj3/b;Ly2/c;)V
    .registers 7

    iget-object v0, p0, Lh3/e;->b:Lh3/g;

    iget-object v1, p0, Lh3/e;->a:Landroid/graphics/drawable/Drawable;

    instance-of v2, p1, Lj3/a;

    if-nez v2, :cond_b

    if-eqz p1, :cond_22

    goto :goto_18

    :cond_b
    iget-object v2, v0, Lh3/g;->h:Ll3/c$a;

    move-object v3, p1

    check-cast v3, Lj3/a;

    invoke-interface {v2, v3, p0}, Ll3/c$a;->a(Lj3/a;Lh3/h;)Ll3/c;

    move-result-object p0

    instance-of v2, p0, Ll3/b;

    if-eqz v2, :cond_1c

    :goto_18
    invoke-interface {p1, v1}, Lj3/b;->h(Landroid/graphics/drawable/Drawable;)V

    goto :goto_22

    :cond_1c
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Ll3/c;->a()V

    :cond_22
    :goto_22
    invoke-interface {p2}, Lh3/g$b;->a()V

    iget-object p0, v0, Lh3/g;->d:Lh3/g$b;

    if-eqz p0, :cond_2c

    invoke-interface {p0}, Lh3/g$b;->a()V

    :cond_2c
    return-void
.end method


# virtual methods
.method public final a(Lh3/g;)Lh3/d;
    .registers 6

    new-instance v0, Ly2/f$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, p0}, Ly2/f$a;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    const/4 v2, 0x3

    iget-object v3, p0, Ly2/f;->g:Led/e;

    invoke-static {v3, v1, v0, v2}, Lzc/f;->a(Lzc/c0;Lad/g;Lpc/p;I)Lzc/k0;

    move-result-object v0

    iget-object p1, p1, Lh3/g;->c:Lj3/b;

    instance-of v1, p1, Lj3/c;

    if-eqz v1, :cond_22

    check-cast p1, Lj3/c;

    invoke-interface {p1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {p1}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object p1

    invoke-virtual {p1, v0}, Lh3/t;->b(Lzc/k0;)Lh3/r;

    move-result-object p1

    return-object p1

    :cond_22
    new-instance p1, Lh3/k;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    return-object p1
.end method

.method public final b()La3/a;
    .registers 2

    iget-object v0, p0, Ly2/f;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La3/a;

    return-object v0
.end method

.method public final c(Lh3/g;Lic/i;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p1, Lh3/g;->c:Lj3/b;

    instance-of v0, v0, Lj3/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    new-instance v0, Ly2/g;

    invoke-direct {v0, v1, p1, p0}, Ly2/g;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    invoke-static {v0, p2}, Lzc/d0;->d(Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_11
    sget-object v0, Lzc/r0;->a:Lgd/c;

    sget-object v0, Led/r;->a:Lad/g;

    invoke-virtual {v0}, Lad/g;->T()Lad/g;

    move-result-object v0

    new-instance v2, Ly2/h;

    invoke-direct {v2, v1, p1, p0}, Ly2/h;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    invoke-static {v0, v2, p2}, Lzc/f;->d(Lgc/f;Lpc/p;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final d()Lcoil/memory/MemoryCache;
    .registers 2

    iget-object v0, p0, Ly2/f;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcoil/memory/MemoryCache;

    return-object v0
.end method

###### Class y2.f.a (y2.f$a)
.class public final Ly2/f$a;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lh3/h;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "coil.RealImageLoader$enqueue$job$1"
    f = "RealImageLoader.kt"
    l = {
        0x71
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Ly2/f;

.field public final synthetic c:Lh3/g;


# direct methods
.method public constructor <init>(Lgc/d;Lh3/g;Ly2/f;)V
    .registers 4

    iput-object p3, p0, Ly2/f$a;->b:Ly2/f;

    iput-object p2, p0, Ly2/f$a;->c:Lh3/g;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, Ly2/f$a;

    iget-object v0, p0, Ly2/f$a;->b:Ly2/f;

    iget-object v1, p0, Ly2/f$a;->c:Lh3/g;

    invoke-direct {p1, p2, v1, v0}, Ly2/f$a;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ly2/f$a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ly2/f$a;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ly2/f$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Ly2/f$a;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_26

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iput v1, p0, Ly2/f$a;->a:I

    iget-object p1, p0, Ly2/f$a;->b:Ly2/f;

    iget-object v0, p0, Ly2/f$a;->c:Lh3/g;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1, p0}, Ly2/f;->e(Ly2/f;Lh3/g;ILic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_26

    return-object v0

    :cond_26
    :goto_26
    move-object v0, p1

    check-cast v0, Lh3/h;

    return-object p1
.end method
