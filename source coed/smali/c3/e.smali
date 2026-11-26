###### Class c3.e (c3.e)
.class public final Lc3/e;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h;


# instance fields
.field public final a:Landroid/graphics/drawable/Drawable;

.field public final b:Lh3/l;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;Lh3/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/e;->a:Landroid/graphics/drawable/Drawable;

    iput-object p2, p0, Lc3/e;->b:Lh3/l;

    return-void
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lc3/g;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object p1, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    iget-object p1, p0, Lc3/e;->a:Landroid/graphics/drawable/Drawable;

    instance-of v0, p1, Landroid/graphics/drawable/VectorDrawable;

    if-nez v0, :cond_f

    instance-of v0, p1, Le2/i;

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :cond_f
    :goto_f
    const/4 v0, 0x1

    :goto_10
    new-instance v1, Lc3/f;

    if-eqz v0, :cond_2e

    iget-object v2, p0, Lc3/e;->b:Lh3/l;

    iget-object v3, v2, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    iget-object v4, v2, Lh3/l;->d:Li3/g;

    iget-object v5, v2, Lh3/l;->e:Li3/f;

    iget-boolean v6, v2, Lh3/l;->f:Z

    invoke-static {p1, v3, v4, v5, v6}, Lm3/l;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$Config;Li3/g;Li3/f;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object v2, v2, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v3, v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    move-object p1, v3

    :cond_2e
    sget-object v2, Lz2/d;->b:Lz2/d;

    invoke-direct {v1, p1, v0, v2}, Lc3/f;-><init>(Landroid/graphics/drawable/Drawable;ZLz2/d;)V

    return-object v1
.end method

###### Class c3.e.a (c3.e$a)
.class public final Lc3/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc3/h$a<",
        "Landroid/graphics/drawable/Drawable;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Lc3/h;
    .registers 4

    check-cast p1, Landroid/graphics/drawable/Drawable;

    new-instance v0, Lc3/e;

    invoke-direct {v0, p1, p2}, Lc3/e;-><init>(Landroid/graphics/drawable/Drawable;Lh3/l;)V

    return-object v0
.end method
