###### Class rg.c (rg.c)
.class public final Lrg/c;
.super Ljava/lang/Object;

# interfaces
.implements Lrg/a$b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public d:Lrg/c$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/c;->a:Landroid/content/Context;

    iput-object p2, p0, Lrg/c;->b:Ljava/lang/String;

    iput-object p3, p0, Lrg/c;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lrg/a;)V
    .registers 6

    new-instance v0, Lrg/c$a;

    iget-object v1, p0, Lrg/c;->b:Ljava/lang/String;

    iget-object v2, p0, Lrg/c;->c:Ljava/lang/String;

    iget-object v3, p0, Lrg/c;->a:Landroid/content/Context;

    invoke-direct {v0, v3, v1, v2, p1}, Lrg/c$a;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lrg/a;)V

    iget-object p1, p1, Lrg/a;->e:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iget-object v1, v0, Lrg/c$a;->d:Lb5/h;

    invoke-virtual {v1, p1, v0}, Lb5/h;->b(Landroid/os/Looper;Lb5/h$a;)V

    iput-object v0, p0, Lrg/c;->d:Lrg/c$a;

    return-void
.end method

.method public final cancel()V
    .registers 3

    iget-object v0, p0, Lrg/c;->d:Lrg/c$a;

    if-eqz v0, :cond_7

    const/4 v1, 0x1

    iput-boolean v1, v0, Lrg/c$a;->f:Z

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lrg/c;->d:Lrg/c$a;

    return-void
.end method

###### Class rg.c.a (rg.c$a)
.class public final Lrg/c$a;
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
        "Lg4/d;",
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
            "Lg4/d;",
            ">;"
        }
    .end annotation
.end field

.field public final e:La5/l;

.field public f:Z

.field public g:Lg4/d;

.field public h:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lrg/a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/c$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lrg/c$a;->b:Ljava/lang/String;

    iput-object p4, p0, Lrg/c$a;->c:Lrg/a;

    new-instance p4, Lg4/e;

    invoke-direct {p4}, Lg4/e;-><init>()V

    new-instance v0, La5/l;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, p2}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    iput-object v0, p0, Lrg/c$a;->e:La5/l;

    new-instance p1, Lb5/h;

    invoke-direct {p1, p3, v0, p4}, Lb5/h;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    iput-object p1, p0, Lrg/c$a;->d:Lb5/h;

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/IOException;)V
    .registers 3

    iget-boolean v0, p0, Lrg/c$a;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lrg/c$a;->c:Lrg/a;

    invoke-virtual {v0, p1}, Lrg/a;->w(Ljava/io/IOException;)V

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 9

    check-cast p1, Lg4/d;

    iget-boolean v0, p0, Lrg/c$a;->f:Z

    if-eqz v0, :cond_8

    move-object v6, p0

    goto :goto_41

    :cond_8
    iput-object p1, p0, Lrg/c$a;->g:Lg4/d;

    iget-boolean v0, p1, Lg4/d;->c:Z

    if-eqz v0, :cond_a2

    iget-object v3, p1, Lg4/d;->f:Lg4/k;

    if-eqz v3, :cond_a2

    iget-object v2, p0, Lrg/c$a;->e:La5/l;

    iget-object p1, p0, Lrg/c$a;->d:Lb5/h;

    iget-wide v4, p1, Lb5/h;->n:J

    new-instance v1, Lg4/l;

    move-object v6, p0

    invoke-direct/range {v1 .. v6}, Lg4/l;-><init>(La5/l;Lg4/k;JLrg/c$a;)V

    iget-object p1, v3, Lg4/k;->b:Ljava/lang/Comparable;

    check-cast p1, Ljava/lang/String;

    const-string v0, "urn:mpeg:dash:utc:direct:2012"

    invoke-static {p1, v0}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    :try_start_2a
    iget-object p1, v3, Lg4/k;->c:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lb5/r;->l(Ljava/lang/String;)J

    move-result-wide v0

    sub-long/2addr v0, v4

    invoke-virtual {p0, v0, v1}, Lrg/c$a;->e(J)V
    :try_end_36
    .catch Ljava/text/ParseException; {:try_start_2a .. :try_end_36} :catch_37

    goto :goto_41

    :catch_37
    move-exception v0

    move-object p1, v0

    new-instance v0, Lc4/b0;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Lrg/c$a;->d()V

    :goto_41
    return-void

    :cond_42
    const-string v0, "urn:mpeg:dash:utc:http-iso:2014"

    invoke-static {p1, v0}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "utctiming"

    if-eqz v0, :cond_69

    new-instance p1, Lg4/l$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v0, La5/p;

    invoke-direct {v0, v4}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lg4/l;->b:La5/p;

    new-instance v0, La5/s;

    iget-object v3, v3, Lg4/k;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-direct {v0, v3, v2, p1}, La5/s;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    iput-object v0, v1, Lg4/l;->c:La5/s;

    iget-object p1, v1, Lg4/l;->b:La5/p;

    invoke-virtual {p1, v0, v1}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_69
    const-string v0, "urn:mpeg:dash:utc:http-xsdate:2012"

    invoke-static {p1, v0}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_85

    const-string v0, "urn:mpeg:dash:utc:http-xsdate:2014"

    invoke-static {p1, v0}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    goto :goto_85

    :cond_7a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Unsupported utc timing scheme"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lrg/c$a;->d()V

    return-void

    :cond_85
    :goto_85
    new-instance p1, Lg4/l$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v0, La5/p;

    invoke-direct {v0, v4}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lg4/l;->b:La5/p;

    new-instance v0, La5/s;

    iget-object v3, v3, Lg4/k;->c:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-direct {v0, v3, v2, p1}, La5/s;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    iput-object v0, v1, Lg4/l;->c:La5/s;

    iget-object p1, v1, Lg4/l;->b:La5/p;

    invoke-virtual {p1, v0, v1}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_a2
    move-object v6, p0

    invoke-virtual {p0}, Lrg/c$a;->c()V

    return-void
.end method

.method public final c()V
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lrg/c$a;->g:Lg4/d;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lg4/d;->b(I)Lg4/f;

    move-result-object v1

    iget-object v8, v0, Lrg/c$a;->c:Lrg/a;

    iget-object v7, v8, Lrg/a;->e:Landroid/os/Handler;

    new-instance v13, Lc4/f;

    new-instance v3, La5/h;

    invoke-direct {v3}, La5/h;-><init>()V

    invoke-direct {v13, v3}, Lc4/f;-><init>(La5/h;)V

    new-instance v14, La5/j;

    invoke-direct {v14, v7, v8}, La5/j;-><init>(Landroid/os/Handler;La5/c;)V

    iget-object v3, v1, Lg4/f;->b:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_25
    if-ge v4, v3, :cond_3c

    iget-object v5, v1, Lg4/f;->b:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lg4/a;

    iget v6, v5, Lg4/a;->a:I

    const/4 v9, -0x1

    if-eq v6, v9, :cond_39

    iget-object v5, v5, Lg4/a;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    :cond_39
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_3c
    new-instance v6, La5/l;

    iget-object v1, v0, Lrg/c$a;->a:Landroid/content/Context;

    iget-object v15, v0, Lrg/c$a;->b:Ljava/lang/String;

    invoke-direct {v6, v1, v14, v15}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v3, Lf4/b;

    new-instance v5, Lf4/d;

    const/4 v4, 0x1

    invoke-direct {v5, v1, v4, v2}, Lf4/d;-><init>(Landroid/content/Context;ZI)V

    move-object v10, v7

    new-instance v7, Le4/p$a;

    invoke-direct {v7, v14}, Le4/p$a;-><init>(La5/j;)V

    move-object v11, v8

    iget-wide v8, v0, Lrg/c$a;->h:J

    const/4 v12, 0x0

    const/16 v16, 0x1

    iget-object v4, v0, Lrg/c$a;->d:Lb5/h;

    move-object/from16 v17, v13

    const/4 v13, 0x1

    invoke-direct/range {v3 .. v12}, Lf4/b;-><init>(Lb5/h;Lf4/d;La5/l;Le4/p$a;JLandroid/os/Handler;Lf4/b$a;I)V

    move-object v7, v10

    move-object v8, v11

    new-instance v5, Le4/h;

    const/high16 v6, 0xc80000

    const/4 v9, 0x0

    move-object v4, v3

    move-object v3, v5

    move-object/from16 v5, v17

    invoke-direct/range {v3 .. v9}, Le4/h;-><init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V

    new-instance v4, Lc4/y;

    move-object v5, v3

    move-object v3, v4

    iget-object v4, v0, Lrg/c$a;->a:Landroid/content/Context;

    const/4 v6, 0x1

    invoke-direct/range {v3 .. v8}, Lc4/y;-><init>(Landroid/content/Context;Lc4/d0;ZLandroid/os/Handler;Lc4/y$c;)V

    move-object/from16 v16, v3

    new-instance v6, La5/l;

    invoke-direct {v6, v1, v14, v15}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v3, Lf4/b;

    new-instance v5, Lf4/d;

    const/4 v4, 0x0

    invoke-direct {v5, v4, v2, v13}, Lf4/d;-><init>(Landroid/content/Context;ZI)V

    iget-wide v8, v0, Lrg/c$a;->h:J

    const/4 v12, 0x1

    move-object v10, v4

    iget-object v4, v0, Lrg/c$a;->d:Lb5/h;

    move-object/from16 v18, v10

    move-object v10, v7

    const/4 v7, 0x0

    move-object/from16 v13, v18

    const/16 v19, 0x1

    invoke-direct/range {v3 .. v12}, Lf4/b;-><init>(Lb5/h;Lf4/d;La5/l;Le4/p$a;JLandroid/os/Handler;Lf4/b$a;I)V

    move-object v7, v10

    move-object v8, v11

    new-instance v4, Le4/h;

    const/high16 v6, 0x360000

    const/4 v9, 0x1

    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    move-object/from16 v5, v17

    invoke-direct/range {v3 .. v9}, Le4/h;-><init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V

    new-instance v4, Lc4/r;

    invoke-static {v1}, Ld4/a;->a(Landroid/content/Context;)Ld4/a;

    move-result-object v5

    invoke-direct {v4, v3, v7, v8, v5}, Lc4/r;-><init>(Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V

    new-instance v6, La5/l;

    invoke-direct {v6, v1, v14, v15}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v3, Lf4/b;

    new-instance v5, Lf4/d;

    const/4 v1, 0x2

    invoke-direct {v5, v13, v2, v1}, Lf4/d;-><init>(Landroid/content/Context;ZI)V

    iget-wide v8, v0, Lrg/c$a;->h:J

    const/4 v12, 0x2

    move-object v10, v4

    iget-object v4, v0, Lrg/c$a;->d:Lb5/h;

    move-object v13, v10

    move-object v10, v7

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v12}, Lf4/b;-><init>(Lb5/h;Lf4/d;La5/l;Le4/p$a;JLandroid/os/Handler;Lf4/b$a;I)V

    move-object v7, v10

    move-object v8, v11

    new-instance v4, Le4/h;

    const/high16 v6, 0x20000

    const/4 v9, 0x2

    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    move-object/from16 v5, v17

    invoke-direct/range {v3 .. v9}, Le4/h;-><init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V

    new-instance v4, Lu4/i;

    invoke-virtual {v7}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    new-array v6, v2, [Lu4/f;

    invoke-direct {v4, v3, v8, v5, v6}, Lu4/i;-><init>(Lc4/d0;Lu4/h;Landroid/os/Looper;[Lu4/f;)V

    const/4 v3, 0x4

    new-array v3, v3, [Lc4/h0;

    aput-object v16, v3, v2

    aput-object v13, v3, v19

    aput-object v4, v3, v1

    invoke-virtual {v8, v3, v14}, Lrg/a;->v([Lc4/h0;La5/j;)V

    return-void
.end method

.method public final d()V
    .registers 2

    iget-boolean v0, p0, Lrg/c$a;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lrg/c$a;->c()V

    return-void
.end method

.method public final e(J)V
    .registers 4

    iget-boolean v0, p0, Lrg/c$a;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iput-wide p1, p0, Lrg/c$a;->h:J

    invoke-virtual {p0}, Lrg/c$a;->c()V

    return-void
.end method
