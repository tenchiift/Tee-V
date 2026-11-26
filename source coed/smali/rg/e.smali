###### Class rg.e (rg.e)
.class public final Lrg/e;
.super Ljava/lang/Object;

# interfaces
.implements Lrg/a$b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public d:Lrg/e$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/e;->a:Landroid/content/Context;

    iput-object p2, p0, Lrg/e;->b:Ljava/lang/String;

    iput-object p3, p0, Lrg/e;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lrg/a;)V
    .registers 6

    new-instance v0, Lrg/e$a;

    iget-object v1, p0, Lrg/e;->b:Ljava/lang/String;

    iget-object v2, p0, Lrg/e;->c:Ljava/lang/String;

    iget-object v3, p0, Lrg/e;->a:Landroid/content/Context;

    invoke-direct {v0, v3, v1, v2, p1}, Lrg/e$a;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lrg/a;)V

    iget-object p1, p1, Lrg/a;->e:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iget-object v1, v0, Lrg/e$a;->d:Lb5/h;

    invoke-virtual {v1, p1, v0}, Lb5/h;->b(Landroid/os/Looper;Lb5/h$a;)V

    iput-object v0, p0, Lrg/e;->d:Lrg/e$a;

    return-void
.end method

.method public final cancel()V
    .registers 3

    iget-object v0, p0, Lrg/e;->d:Lrg/e$a;

    if-eqz v0, :cond_7

    const/4 v1, 0x1

    iput-boolean v1, v0, Lrg/e$a;->e:Z

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lrg/e;->d:Lrg/e$a;

    return-void
.end method

###### Class rg.e.a (rg.e$a)
.class public final Lrg/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Lb5/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lb5/h$a<",
        "Lq4/i;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lrg/a;

.field public final d:Lb5/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb5/h<",
            "Lq4/i;",
            ">;"
        }
    .end annotation
.end field

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lrg/a;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/e$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lrg/e$a;->b:Ljava/lang/String;

    iput-object p4, p0, Lrg/e$a;->c:Lrg/a;

    new-instance p4, Lq4/j;

    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/h;

    new-instance v1, La5/l;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, p2}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    invoke-direct {v0, p3, v1, p4}, Lb5/h;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    iput-object v0, p0, Lrg/e$a;->d:Lb5/h;

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/IOException;)V
    .registers 3

    iget-boolean v0, p0, Lrg/e$a;->e:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lrg/e$a;->c:Lrg/a;

    invoke-virtual {v0, p1}, Lrg/a;->w(Ljava/io/IOException;)V

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    check-cast v4, Lq4/i;

    iget-object v10, v0, Lrg/e$a;->c:Lrg/a;

    iget-object v9, v10, Lrg/a;->e:Landroid/os/Handler;

    iget-boolean v1, v0, Lrg/e$a;->e:Z

    if-eqz v1, :cond_f

    return-void

    :cond_f
    new-instance v8, Lc4/f;

    new-instance v1, La5/h;

    invoke-direct {v1}, La5/h;-><init>()V

    invoke-direct {v8, v1}, Lc4/f;-><init>(La5/h;)V

    new-instance v6, La5/j;

    const/4 v12, 0x0

    invoke-direct {v6, v12, v12}, La5/j;-><init>(Landroid/os/Handler;La5/c;)V

    new-instance v7, Lbb/a;

    const/4 v13, 0x2

    invoke-direct {v7, v13}, Lbb/a;-><init>(I)V

    instance-of v1, v4, Lq4/f;

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eqz v1, :cond_45

    move-object v1, v4

    check-cast v1, Lq4/f;

    iget-object v2, v1, Lq4/f;->e:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v14

    iget-object v1, v1, Lq4/f;->d:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v14

    move/from16 v16, v1

    move/from16 v17, v2

    goto :goto_49

    :cond_45
    const/16 v16, 0x0

    const/16 v17, 0x0

    :goto_49
    new-instance v3, La5/l;

    iget-object v11, v0, Lrg/e$a;->a:Landroid/content/Context;

    iget-object v1, v0, Lrg/e$a;->b:Ljava/lang/String;

    invoke-direct {v3, v11, v6, v1}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    move-object v2, v1

    new-instance v1, Lq4/d;

    new-instance v5, Lq4/b;

    invoke-direct {v5, v11, v15}, Lq4/b;-><init>(Landroid/content/Context;I)V

    move-object/from16 v18, v2

    const/4 v2, 0x1

    move-object/from16 v15, v18

    const/16 p1, 0x0

    invoke-direct/range {v1 .. v7}, Lq4/d;-><init>(ZLa5/l;Lq4/i;Lq4/b;La5/j;Lbb/a;)V

    move-object v2, v6

    move-object v6, v1

    move-object v1, v2

    move-object v2, v7

    new-instance v5, Lq4/p;

    move-object v7, v8

    const/high16 v8, 0xfe0000

    move-object v3, v11

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v11}, Lq4/p;-><init>(Lq4/d;Lc4/f;ILandroid/os/Handler;Lq4/p$a;I)V

    move-object v11, v7

    new-instance v6, Lc4/y;

    move-object v7, v5

    move-object v5, v6

    iget-object v6, v0, Lrg/e$a;->a:Landroid/content/Context;

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lc4/y;-><init>(Landroid/content/Context;Lc4/d0;ZLandroid/os/Handler;Lc4/y$c;)V

    move-object/from16 v18, v5

    move-object v8, v7

    new-instance v5, Lr4/a;

    new-instance v6, Ls4/d;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v9}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-direct {v5, v8, v6, v10, v7}, Lr4/a;-><init>(Lq4/p;Ls4/d;Lr4/a$a;Landroid/os/Looper;)V

    if-eqz v16, :cond_ca

    new-instance v6, La5/l;

    invoke-direct {v6, v3, v1, v15}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    move-object v7, v3

    move-object v3, v6

    move-object v6, v1

    new-instance v1, Lq4/d;

    move-object/from16 v16, v5

    new-instance v5, Lq4/b;

    invoke-direct {v5, v12, v14}, Lq4/b;-><init>(Landroid/content/Context;I)V

    move-object/from16 v19, v7

    move-object v7, v2

    const/4 v2, 0x0

    invoke-direct/range {v1 .. v7}, Lq4/d;-><init>(ZLa5/l;Lq4/i;Lq4/b;La5/j;Lbb/a;)V

    move-object v2, v6

    move-object v6, v1

    move-object v1, v2

    move-object v2, v7

    new-instance v5, Lq4/p;

    move-object v7, v8

    const/high16 v8, 0x360000

    move-object v3, v7

    move-object v7, v11

    const/4 v11, 0x1

    invoke-direct/range {v5 .. v11}, Lq4/p;-><init>(Lq4/d;Lc4/f;ILandroid/os/Handler;Lq4/p$a;I)V

    move-object v11, v7

    new-instance v6, Lc4/r;

    new-array v7, v13, [Lc4/d0;

    aput-object v3, v7, p1

    aput-object v5, v7, v14

    invoke-static/range {v19 .. v19}, Ld4/a;->a(Landroid/content/Context;)Ld4/a;

    move-result-object v5

    invoke-direct {v6, v7, v9, v10, v5}, Lc4/r;-><init>([Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V

    :goto_c7
    move-object/from16 v20, v6

    goto :goto_d9

    :cond_ca
    move-object/from16 v19, v3

    move-object/from16 v16, v5

    move-object v3, v8

    new-instance v6, Lc4/r;

    invoke-static/range {v19 .. v19}, Ld4/a;->a(Landroid/content/Context;)Ld4/a;

    move-result-object v5

    invoke-direct {v6, v3, v9, v10, v5}, Lc4/r;-><init>(Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V

    goto :goto_c7

    :goto_d9
    if-eqz v17, :cond_10e

    new-instance v3, La5/l;

    move-object/from16 v7, v19

    invoke-direct {v3, v7, v1, v15}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v6, Lq4/d;

    new-instance v5, Lq4/b;

    invoke-direct {v5, v12, v13}, Lq4/b;-><init>(Landroid/content/Context;I)V

    move-object v7, v2

    const/4 v2, 0x0

    move-object/from16 v21, v6

    move-object v6, v1

    move-object/from16 v1, v21

    invoke-direct/range {v1 .. v7}, Lq4/d;-><init>(ZLa5/l;Lq4/i;Lq4/b;La5/j;Lbb/a;)V

    move-object/from16 v21, v6

    move-object v6, v1

    move-object/from16 v1, v21

    new-instance v5, Lq4/p;

    const/high16 v8, 0x20000

    move-object v7, v11

    const/4 v11, 0x2

    invoke-direct/range {v5 .. v11}, Lq4/p;-><init>(Lq4/d;Lc4/f;ILandroid/os/Handler;Lq4/p$a;I)V

    new-instance v2, Lu4/i;

    invoke-virtual {v9}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    const/4 v4, 0x0

    new-array v6, v4, [Lu4/f;

    invoke-direct {v2, v5, v10, v3, v6}, Lu4/i;-><init>(Lc4/d0;Lu4/h;Landroid/os/Looper;[Lu4/f;)V

    goto :goto_118

    :cond_10e
    const/4 v4, 0x0

    new-instance v2, Lv4/e;

    invoke-virtual {v9}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v2, v3, v10, v5}, Lv4/e;-><init>(Lq4/p;Lu4/h;Landroid/os/Looper;)V

    :goto_118
    const/4 v3, 0x4

    new-array v3, v3, [Lc4/h0;

    aput-object v18, v3, v4

    aput-object v20, v3, v14

    const/4 v4, 0x3

    aput-object v16, v3, v4

    aput-object v2, v3, v13

    invoke-virtual {v10, v3, v1}, Lrg/a;->v([Lc4/h0;La5/j;)V

    return-void
.end method
