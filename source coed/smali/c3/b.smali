###### Class c3.b (c3.b)
.class public final Lc3/b;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h;


# instance fields
.field public final a:Landroid/graphics/Bitmap;

.field public final b:Lh3/l;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Lh3/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/b;->a:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lc3/b;->b:Lh3/l;

    return-void
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 5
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

    new-instance p1, Lc3/f;

    iget-object v0, p0, Lc3/b;->b:Lh3/l;

    iget-object v0, v0, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lc3/b;->a:Landroid/graphics/Bitmap;

    invoke-direct {v1, v0, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    sget-object v2, Lz2/d;->b:Lz2/d;

    invoke-direct {p1, v1, v0, v2}, Lc3/f;-><init>(Landroid/graphics/drawable/Drawable;ZLz2/d;)V

    return-object p1
.end method

###### Class c3.b.a (c3.b$a)
.class public final Lc3/b$a;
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
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Lc3/h;
    .registers 4

    check-cast p1, Landroid/graphics/Bitmap;

    new-instance v0, Lc3/b;

    invoke-direct {v0, p1, p2}, Lc3/b;-><init>(Landroid/graphics/Bitmap;Lh3/l;)V

    return-object v0
.end method
