###### Class lh.y (lh.y)
.class public final Llh/y;
.super Ljava/lang/Object;

# interfaces
.implements Ll3/c$a;


# virtual methods
.method public final a(Lj3/a;Lh3/h;)Ll3/c;
    .registers 5

    instance-of v0, p2, Lh3/p;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lh3/p;

    iget-object v0, v0, Lh3/p;->c:Lz2/d;

    sget-object v1, Lz2/d;->a:Lz2/d;

    if-ne v0, v1, :cond_13

    new-instance v0, Ll3/b;

    invoke-direct {v0, p1, p2}, Ll3/b;-><init>(Lj3/a;Lh3/h;)V

    return-object v0

    :cond_13
    new-instance v0, Llh/y$a;

    invoke-direct {v0, p1, p2}, Llh/y$a;-><init>(Lj3/a;Lh3/h;)V

    return-object v0
.end method

###### Class lh.y.a (lh.y$a)
.class public final Llh/y$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll3/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lj3/a;

.field public final b:Lh3/h;


# direct methods
.method public constructor <init>(Lj3/a;Lh3/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/y$a;->a:Lj3/a;

    iput-object p2, p0, Llh/y$a;->b:Lh3/h;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 11

    iget-object v0, p0, Llh/y$a;->a:Lj3/a;

    invoke-virtual {v0}, Lj3/a;->j()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, p0, Llh/y$a;->b:Lh3/h;

    invoke-virtual {v2}, Lh3/h;->a()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v1, :cond_2d

    instance-of v2, v2, Lh3/p;

    if-eqz v2, :cond_2d

    if-nez v3, :cond_15

    goto :goto_2d

    :cond_15
    sget v2, Llh/x;->c:I

    invoke-static {v1}, Llh/x$a;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-static {v3}, Llh/x$a;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    new-instance v4, Lb3/a;

    sget-object v7, Li3/f;->b:Li3/f;

    const/4 v9, 0x1

    const/16 v8, 0xc8

    invoke-direct/range {v4 .. v9}, Lb3/a;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Li3/f;IZ)V

    invoke-interface {v0, v4}, Lj3/b;->d(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_2d
    :goto_2d
    sget v1, Llh/x;->c:I

    invoke-static {v3}, Llh/x$a;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_36

    return-void

    :cond_36
    invoke-interface {v0, v1}, Lj3/b;->d(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
