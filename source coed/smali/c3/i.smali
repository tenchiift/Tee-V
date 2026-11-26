###### Class c3.i (c3.i)
.class public final Lc3/i;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h;


# instance fields
.field public final a:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/i;->a:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 7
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

    new-instance p1, Lc3/m;

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    iget-object v0, p0, Lc3/i;->a:Ljava/io/File;

    invoke-static {v0}, Lvd/z$a;->a(Ljava/io/File;)Lvd/z;

    move-result-object v1

    sget-object v2, Lvd/l;->a:Lvd/t;

    new-instance v3, Lz2/l;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v2, v4, v4}, Lz2/l;-><init>(Lvd/z;Lvd/l;Ljava/lang/String;Ljava/io/Closeable;)V

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-static {v0}, Lnc/d;->x(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lz2/d;->c:Lz2/d;

    invoke-direct {p1, v3, v0, v1}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object p1
.end method

###### Class c3.i.a (c3.i$a)
.class public final Lc3/i$a;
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
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Lc3/h;
    .registers 3

    check-cast p1, Ljava/io/File;

    new-instance p2, Lc3/i;

    invoke-direct {p2, p1}, Lc3/i;-><init>(Ljava/io/File;)V

    return-object p2
.end method
