###### Class m3.h (m3.h)
.class public final Lm3/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lh3/b;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    new-instance v0, Lh3/b;

    sget-object v1, Lzc/r0;->a:Lgd/c;

    sget-object v1, Led/r;->a:Lad/g;

    invoke-virtual {v1}, Lad/g;->T()Lad/g;

    move-result-object v1

    sget-object v2, Lzc/r0;->b:Lgd/b;

    sget-object v7, Lm3/j;->b:Landroid/graphics/Bitmap$Config;

    const/4 v10, 0x1

    const/4 v11, 0x1

    sget-object v5, Ll3/c$a;->a:Ll3/b$a;

    sget-object v6, Li3/c;->a:Li3/c;

    const/4 v8, 0x1

    const/4 v9, 0x1

    move-object v3, v2

    move-object v4, v2

    invoke-direct/range {v0 .. v11}, Lh3/b;-><init>(Lzc/y;Lzc/y;Lzc/y;Lzc/y;Ll3/c$a;Li3/c;Landroid/graphics/Bitmap$Config;ZIII)V

    sput-object v0, Lm3/h;->a:Lh3/b;

    return-void
.end method

.method public static final a(Lh3/g;)Z
    .registers 6

    iget-object v0, p0, Lh3/g;->f:Li3/c;

    iget-object v1, p0, Lh3/g;->c:Lj3/b;

    iget-object v2, p0, Lh3/g;->t:Li3/h;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_45

    const/4 v3, 0x1

    if-eq v0, v3, :cond_44

    const/4 v4, 0x2

    if-ne v0, v4, :cond_3e

    iget-object p0, p0, Lh3/g;->y:Lh3/c;

    iget-object p0, p0, Lh3/c;->a:Li3/h;

    if-nez p0, :cond_1d

    instance-of p0, v2, Li3/b;

    if-eqz p0, :cond_1d

    goto :goto_44

    :cond_1d
    instance-of p0, v1, Lj3/c;

    if-eqz p0, :cond_45

    instance-of p0, v2, Li3/k;

    if-eqz p0, :cond_45

    check-cast v1, Lj3/c;

    invoke-interface {v1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object p0

    invoke-static {p0}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    invoke-interface {v1}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object p0

    check-cast v2, Li3/k;

    invoke-interface {v2}, Li3/k;->getView()Landroid/view/View;

    move-result-object v0

    if-ne p0, v0, :cond_45

    goto :goto_44

    :cond_3e
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_44
    :goto_44
    return v3

    :cond_45
    const/4 p0, 0x0

    return p0
.end method

.method public static final b(Lh3/g;Ljava/lang/Integer;)Landroid/graphics/drawable/Drawable;
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_27

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_a

    return-object v0

    :cond_a
    iget-object p0, p0, Lh3/g;->a:Landroid/content/Context;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1, p0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_17

    return-object p0

    :cond_17
    const-string p0, "Invalid resource ID: "

    invoke-static {p1, p0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_27
    return-object v0
.end method
