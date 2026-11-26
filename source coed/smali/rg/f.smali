###### Class rg.f (rg.f)
.class public final Lrg/f;
.super Ljava/lang/Object;

# interfaces
.implements Lrg/a$b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public d:Lrg/f$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/f;->a:Landroid/content/Context;

    iput-object p2, p0, Lrg/f;->b:Ljava/lang/String;

    const-string p1, "/manifest"

    const/4 p2, 0x1

    invoke-static {p3, p1, p2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_17

    :cond_11
    const-string p1, "/Manifest"

    invoke-virtual {p3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_17
    iput-object p3, p0, Lrg/f;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lrg/a;)V
    .registers 6

    new-instance v0, Lrg/f$a;

    iget-object v1, p0, Lrg/f;->b:Ljava/lang/String;

    iget-object v2, p0, Lrg/f;->c:Ljava/lang/String;

    iget-object v3, p0, Lrg/f;->a:Landroid/content/Context;

    invoke-direct {v0, v3, v1, v2, p1}, Lrg/f$a;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lrg/a;)V

    iget-object p1, p1, Lrg/a;->e:Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iget-object v1, v0, Lrg/f$a;->d:Lb5/h;

    invoke-virtual {v1, p1, v0}, Lb5/h;->b(Landroid/os/Looper;Lb5/h$a;)V

    iput-object v0, p0, Lrg/f;->d:Lrg/f$a;

    return-void
.end method

.method public final cancel()V
    .registers 3

    iget-object v0, p0, Lrg/f;->d:Lrg/f$a;

    if-eqz v0, :cond_7

    const/4 v1, 0x1

    iput-boolean v1, v0, Lrg/f$a;->e:Z

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lrg/f;->d:Lrg/f$a;

    return-void
.end method

###### Class rg.f.a (rg.f$a)
.class public final Lrg/f$a;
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
        "Lt4/c;",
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
            "Lt4/c;",
            ">;"
        }
    .end annotation
.end field

.field public e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lrg/a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/f$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lrg/f$a;->b:Ljava/lang/String;

    iput-object p4, p0, Lrg/f$a;->c:Lrg/a;

    new-instance p1, Lt4/d;

    invoke-direct {p1}, Lt4/d;-><init>()V

    new-instance p4, Lb5/h;

    new-instance v0, La5/k;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, La5/k;-><init>(Ljava/lang/String;La5/j;)V

    invoke-direct {p4, p3, v0, p1}, Lb5/h;-><init>(Ljava/lang/String;La5/r;La5/s$a;)V

    iput-object p4, p0, Lrg/f$a;->d:Lb5/h;

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/IOException;)V
    .registers 3

    iget-boolean v0, p0, Lrg/f$a;->e:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lrg/f$a;->c:Lrg/a;

    invoke-virtual {v0, p1}, Lrg/a;->w(Ljava/io/IOException;)V

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lt4/c;

    iget-boolean v2, v0, Lrg/f$a;->e:Z

    if-eqz v2, :cond_b

    return-void

    :cond_b
    iget-object v8, v0, Lrg/f$a;->c:Lrg/a;

    iget-object v7, v8, Lrg/a;->e:Landroid/os/Handler;

    new-instance v5, Lc4/f;

    new-instance v2, La5/h;

    invoke-direct {v2}, La5/h;-><init>()V

    invoke-direct {v5, v2}, Lc4/f;-><init>(La5/h;)V

    new-instance v2, La5/j;

    invoke-direct {v2, v7, v8}, La5/j;-><init>(Landroid/os/Handler;La5/c;)V

    iget-object v1, v1, Lt4/c;->b:Lt4/c$a;

    new-instance v1, La5/l;

    iget-object v10, v0, Lrg/f$a;->a:Landroid/content/Context;

    iget-object v11, v0, Lrg/f$a;->b:Ljava/lang/String;

    invoke-direct {v1, v10, v2, v11}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v4, Lt4/b;

    new-instance v3, Lt4/a;

    const/4 v12, 0x1

    invoke-direct {v3, v10, v12, v12}, Lt4/a;-><init>(Landroid/content/Context;ZI)V

    new-instance v6, Le4/p$a;

    invoke-direct {v6, v2}, Le4/p$a;-><init>(La5/j;)V

    iget-object v13, v0, Lrg/f$a;->d:Lb5/h;

    invoke-direct {v4, v13, v3, v1, v6}, Lt4/b;-><init>(Lb5/h;Lt4/a;La5/l;Le4/p$a;)V

    new-instance v3, Le4/h;

    const/high16 v6, 0xc80000

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v9}, Le4/h;-><init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V

    move-object v1, v5

    new-instance v4, Lc4/y;

    move-object v5, v3

    move-object v3, v4

    iget-object v4, v0, Lrg/f$a;->a:Landroid/content/Context;

    const/4 v6, 0x1

    invoke-direct/range {v3 .. v8}, Lc4/y;-><init>(Landroid/content/Context;Lc4/d0;ZLandroid/os/Handler;Lc4/y$c;)V

    move-object v14, v3

    new-instance v3, La5/l;

    invoke-direct {v3, v10, v2, v11}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v4, Lt4/b;

    new-instance v5, Lt4/a;

    const/4 v15, 0x0

    const/4 v6, 0x0

    invoke-direct {v5, v15, v6, v6}, Lt4/a;-><init>(Landroid/content/Context;ZI)V

    invoke-direct {v4, v13, v5, v3, v15}, Lt4/b;-><init>(Lb5/h;Lt4/a;La5/l;Le4/p$a;)V

    new-instance v3, Le4/h;

    const/4 v5, 0x0

    const/high16 v6, 0x360000

    const/4 v9, 0x1

    move-object v5, v1

    const/4 v1, 0x0

    invoke-direct/range {v3 .. v9}, Le4/h;-><init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V

    new-instance v4, Lc4/r;

    invoke-static {v10}, Ld4/a;->a(Landroid/content/Context;)Ld4/a;

    move-result-object v6

    invoke-direct {v4, v3, v7, v8, v6}, Lc4/r;-><init>(Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V

    new-instance v3, La5/l;

    invoke-direct {v3, v10, v2, v11}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    move-object v6, v4

    new-instance v4, Lt4/b;

    new-instance v9, Lt4/a;

    const/4 v10, 0x2

    invoke-direct {v9, v15, v1, v10}, Lt4/a;-><init>(Landroid/content/Context;ZI)V

    invoke-direct {v4, v13, v9, v3, v15}, Lt4/b;-><init>(Lb5/h;Lt4/a;La5/l;Le4/p$a;)V

    new-instance v3, Le4/h;

    move-object v9, v6

    const/high16 v6, 0x20000

    move-object v11, v9

    const/4 v9, 0x2

    invoke-direct/range {v3 .. v9}, Le4/h;-><init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V

    new-instance v4, Lu4/i;

    invoke-virtual {v7}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    new-array v6, v1, [Lu4/f;

    invoke-direct {v4, v3, v8, v5, v6}, Lu4/i;-><init>(Lc4/d0;Lu4/h;Landroid/os/Looper;[Lu4/f;)V

    const/4 v3, 0x4

    new-array v3, v3, [Lc4/h0;

    aput-object v14, v3, v1

    aput-object v11, v3, v12

    aput-object v4, v3, v10

    invoke-virtual {v8, v3, v2}, Lrg/a;->v([Lc4/h0;La5/j;)V

    return-void
.end method
