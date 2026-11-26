###### Class rg.d (rg.d)
.class public final Lrg/d;
.super Ljava/lang/Object;

# interfaces
.implements Lrg/a$b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/d;->a:Landroid/content/Context;

    iput-object p3, p0, Lrg/d;->b:Ljava/lang/String;

    iput-object p2, p0, Lrg/d;->c:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final a(Lrg/a;)V
    .registers 15

    new-instance v3, La5/h;

    invoke-direct {v3}, La5/h;-><init>()V

    iget-object v4, p1, Lrg/a;->e:Landroid/os/Handler;

    new-instance v10, La5/j;

    const/4 v0, 0x0

    invoke-direct {v10, v4, v0}, La5/j;-><init>(Landroid/os/Handler;La5/c;)V

    new-instance v2, La5/l;

    iget-object v11, p0, Lrg/d;->a:Landroid/content/Context;

    iget-object v0, p0, Lrg/d;->b:Ljava/lang/String;

    invoke-direct {v2, v11, v10, v0}, La5/l;-><init>(Landroid/content/Context;La5/j;Ljava/lang/String;)V

    new-instance v0, Li4/g;

    iget-object v1, p0, Lrg/d;->c:Landroid/net/Uri;

    const/4 v12, 0x0

    new-array v6, v12, [Li4/e;

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Li4/g;-><init>(Landroid/net/Uri;La5/l;La5/h;Landroid/os/Handler;Lrg/a;[Li4/e;)V

    new-instance p1, Lc4/y;

    move-object v9, v5

    iget-object v5, p0, Lrg/d;->a:Landroid/content/Context;

    const/4 v7, 0x0

    move-object v6, v0

    move-object v8, v4

    move-object v4, p1

    invoke-direct/range {v4 .. v9}, Lc4/y;-><init>(Landroid/content/Context;Lc4/d0;ZLandroid/os/Handler;Lc4/y$c;)V

    move-object v4, v8

    move-object v5, v9

    new-instance v1, Lc4/r;

    invoke-static {v11}, Ld4/a;->a(Landroid/content/Context;)Ld4/a;

    move-result-object v2

    invoke-direct {v1, v0, v4, v5, v2}, Lc4/r;-><init>(Lc4/d0;Landroid/os/Handler;Lc4/r$a;Ld4/a;)V

    new-instance v2, Lu4/i;

    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    new-array v4, v12, [Lu4/f;

    invoke-direct {v2, v0, v5, v3, v4}, Lu4/i;-><init>(Lc4/d0;Lu4/h;Landroid/os/Looper;[Lu4/f;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lc4/h0;

    aput-object p1, v0, v12

    const/4 p1, 0x1

    aput-object v1, v0, p1

    const/4 p1, 0x2

    aput-object v2, v0, p1

    invoke-virtual {v5, v0, v10}, Lrg/a;->v([Lc4/h0;La5/j;)V

    return-void
.end method

.method public final cancel()V
    .registers 1

    return-void
.end method
