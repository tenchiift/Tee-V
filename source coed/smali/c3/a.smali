###### Class c3.a (c3.a)
.class public final Lc3/a;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h;


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:Lh3/l;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Lh3/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/a;->a:Landroid/net/Uri;

    iput-object p2, p0, Lc3/a;->b:Lh3/l;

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

    iget-object p1, p0, Lc3/a;->a:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ldc/s;->W(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, "/"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lc3/m;

    iget-object v1, p0, Lc3/a;->b:Lh3/l;

    iget-object v2, v1, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lvd/v;->b(Ljava/io/InputStream;)Lvd/r;

    move-result-object v2

    new-instance v3, Lvd/c0;

    invoke-direct {v3, v2}, Lvd/c0;-><init>(Lvd/i0;)V

    iget-object v1, v1, Lh3/l;->a:Landroid/content/Context;

    new-instance v2, Lz2/a;

    invoke-direct {v2, p1}, Lz2/a;-><init>(Ljava/lang/String;)V

    new-instance v4, Lz2/t;

    new-instance v5, Lah/v2;

    const/16 v6, 0x11

    invoke-direct {v5, v1, v6}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v4, v3, v5, v2}, Lz2/t;-><init>(Lvd/g;Lpc/a;Lz2/r$a;)V

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-static {v1, p1}, Lm3/j;->b(Landroid/webkit/MimeTypeMap;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lz2/d;->c:Lz2/d;

    invoke-direct {v0, v4, p1, v1}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object v0
.end method

###### Class c3.a.C0050a (c3.a$a)
.class public final Lc3/a$a;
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
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Lc3/h;
    .registers 4

    check-cast p1, Landroid/net/Uri;

    invoke-static {p1}, Lm3/j;->d(Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    new-instance v0, Lc3/a;

    invoke-direct {v0, p1, p2}, Lc3/a;-><init>(Landroid/net/Uri;Lh3/l;)V

    return-object v0
.end method
