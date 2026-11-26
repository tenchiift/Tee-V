###### Class z2.p (z2.p)
.class public final Lz2/p;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f;


# instance fields
.field public final a:Lz2/r;

.field public final b:Lh3/l;


# direct methods
.method public constructor <init>(Lz2/r;Lh3/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz2/p;->a:Lz2/r;

    iput-object p2, p0, Lz2/p;->b:Lh3/l;

    return-void
.end method

.method public static b(Lz2/p;Lkotlin/jvm/internal/w;)Landroid/graphics/drawable/Drawable;
    .registers 8

    new-instance v0, Lkotlin/jvm/internal/a0;

    invoke-direct {v0}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v1, p0, Lz2/p;->a:Lz2/r;

    invoke-virtual {v1}, Lz2/r;->h()Lvd/g;

    move-result-object v2

    sget-object v3, Lz2/n;->b:Lvd/h;

    const-wide/16 v4, 0x0

    invoke-interface {v2, v4, v5, v3}, Lvd/g;->M(JLvd/h;)Z

    move-result v3

    if-nez v3, :cond_1d

    sget-object v3, Lz2/n;->a:Lvd/h;

    invoke-interface {v2, v4, v5, v3}, Lvd/g;->M(JLvd/h;)Z

    move-result v2

    if-eqz v2, :cond_3c

    :cond_1d
    new-instance v2, Lz2/m;

    invoke-virtual {v1}, Lz2/r;->h()Lvd/g;

    move-result-object v1

    invoke-direct {v2, v1}, Lz2/m;-><init>(Lvd/g;)V

    new-instance v1, Lvd/c0;

    invoke-direct {v1, v2}, Lvd/c0;-><init>(Lvd/i0;)V

    iget-object v2, p0, Lz2/p;->b:Lh3/l;

    iget-object v2, v2, Lh3/l;->a:Landroid/content/Context;

    new-instance v3, Lz2/t;

    new-instance v4, Lrh/v;

    const/4 v5, 0x1

    invoke-direct {v4, v2, v5}, Lrh/v;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x0

    invoke-direct {v3, v1, v4, v2}, Lz2/t;-><init>(Lvd/g;Lpc/a;Lz2/r$a;)V

    move-object v1, v3

    :cond_3c
    :try_start_3c
    invoke-virtual {p0, v1}, Lz2/p;->c(Lz2/r;)Landroid/graphics/ImageDecoder$Source;

    move-result-object v2

    new-instance v3, Lz2/p$c;

    invoke-direct {v3, v0, p0, p1}, Lz2/p$c;-><init>(Lkotlin/jvm/internal/a0;Lz2/p;Lkotlin/jvm/internal/w;)V

    invoke-static {v2, v3}, Landroid/graphics/ImageDecoder;->decodeDrawable(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_3c .. :try_end_49} :catchall_56

    iget-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/ImageDecoder;

    if-eqz p1, :cond_52

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder;->close()V

    :cond_52
    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    return-object p0

    :catchall_56
    move-exception p0

    iget-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/ImageDecoder;

    if-eqz p1, :cond_60

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder;->close()V

    :cond_60
    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    throw p0
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lz2/e;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lz2/p$b;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lz2/p$b;

    iget v1, v0, Lz2/p$b;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lz2/p$b;->e:I

    goto :goto_1a

    :cond_13
    new-instance v0, Lz2/p$b;

    check-cast p1, Lic/c;

    invoke-direct {v0, p0, p1}, Lz2/p$b;-><init>(Lz2/p;Lic/c;)V

    :goto_1a
    iget-object p1, v0, Lz2/p$b;->c:Ljava/lang/Object;

    iget v1, v0, Lz2/p$b;->e:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_42

    if-eq v1, v3, :cond_38

    if-ne v1, v2, :cond_30

    iget-object v0, v0, Lz2/p$b;->a:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_73

    :cond_30
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_38
    iget-object v1, v0, Lz2/p$b;->b:Lkotlin/jvm/internal/w;

    iget-object v3, v0, Lz2/p$b;->a:Ljava/lang/Object;

    check-cast v3, Lz2/p;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_62

    :cond_42
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/w;

    invoke-direct {p1}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v1, Lah/l4;

    const/16 v5, 0xc

    invoke-direct {v1, v5, p0, p1}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p0, v0, Lz2/p$b;->a:Ljava/lang/Object;

    iput-object p1, v0, Lz2/p$b;->b:Lkotlin/jvm/internal/w;

    iput v3, v0, Lz2/p$b;->e:I

    invoke-static {v1, v0}, Lh3/k;->e(Lpc/a;Lic/c;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_5e

    goto :goto_71

    :cond_5e
    move-object v3, v1

    move-object v1, p1

    move-object p1, v3

    move-object v3, p0

    :goto_62
    check-cast p1, Landroid/graphics/drawable/Drawable;

    iput-object v1, v0, Lz2/p$b;->a:Ljava/lang/Object;

    const/4 v5, 0x0

    iput-object v5, v0, Lz2/p$b;->b:Lkotlin/jvm/internal/w;

    iput v2, v0, Lz2/p$b;->e:I

    invoke-virtual {v3, p1, v0}, Lz2/p;->d(Landroid/graphics/drawable/Drawable;Lic/c;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-ne p1, v4, :cond_72

    :goto_71
    return-object v4

    :cond_72
    move-object v0, v1

    :goto_73
    check-cast p1, Landroid/graphics/drawable/Drawable;

    iget-boolean v0, v0, Lkotlin/jvm/internal/w;->a:Z

    new-instance v1, Lz2/e;

    invoke-direct {v1, p1, v0}, Lz2/e;-><init>(Landroid/graphics/drawable/Drawable;Z)V

    return-object v1
.end method

.method public final c(Lz2/r;)Landroid/graphics/ImageDecoder$Source;
    .registers 6

    invoke-virtual {p1}, Lz2/r;->b()Lvd/z;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1

    :cond_f
    invoke-virtual {p1}, Lz2/r;->d()Lz2/r$a;

    move-result-object v0

    instance-of v1, v0, Lz2/a;

    iget-object v2, p0, Lz2/p;->b:Lh3/l;

    if-eqz v1, :cond_28

    iget-object p1, v2, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    check-cast v0, Lz2/a;

    iget-object v0, v0, Lz2/a;->a:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1

    :cond_28
    instance-of v1, v0, Lz2/c;

    if-eqz v1, :cond_3b

    iget-object p1, v2, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    check-cast v0, Lz2/c;

    iget-object v0, v0, Lz2/c;->a:Landroid/net/Uri;

    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1

    :cond_3b
    instance-of v1, v0, Lz2/s;

    if-eqz v1, :cond_5c

    check-cast v0, Lz2/s;

    iget-object v1, v0, Lz2/s;->a:Ljava/lang/String;

    iget-object v3, v2, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object p1, v2, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v0, v0, Lz2/s;->b:I

    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/res/Resources;I)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1

    :cond_5c
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_6f

    invoke-virtual {p1}, Lz2/r;->h()Lvd/g;

    move-result-object p1

    invoke-interface {p1}, Lvd/g;->readByteArray()[B

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/ImageDecoder;->createSource([B)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1

    :cond_6f
    const/16 v1, 0x1e

    if-ne v0, v1, :cond_84

    invoke-virtual {p1}, Lz2/r;->h()Lvd/g;

    move-result-object p1

    invoke-interface {p1}, Lvd/g;->readByteArray()[B

    move-result-object p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/ImageDecoder;->createSource(Ljava/nio/ByteBuffer;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1

    :cond_84
    invoke-virtual {p1}, Lz2/r;->a()Lvd/z;

    move-result-object p1

    invoke-virtual {p1}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/ImageDecoder;->createSource(Ljava/io/File;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    return-object p1
.end method

.method public final d(Landroid/graphics/drawable/Drawable;Lic/c;)Landroid/graphics/drawable/Drawable;
    .registers 7

    instance-of v0, p2, Lz2/q;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lz2/q;

    iget v1, v0, Lz2/q;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lz2/q;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lz2/q;

    invoke-direct {v0, p0, p2}, Lz2/q;-><init>(Lz2/p;Lic/c;)V

    :goto_18
    iget-object p2, v0, Lz2/q;->a:Ljava/lang/Object;

    iget v0, v0, Lz2/q;->c:I

    if-eqz v0, :cond_2f

    const/4 p1, 0x1

    if-ne v0, p1, :cond_27

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    const/4 p1, 0x0

    move-object p2, p1

    goto :goto_63

    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2f
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    instance-of p2, p1, Landroid/graphics/drawable/AnimatedImageDrawable;

    if-nez p2, :cond_37

    return-object p1

    :cond_37
    move-object p2, p1

    check-cast p2, Landroid/graphics/drawable/AnimatedImageDrawable;

    iget-object v0, p0, Lz2/p;->b:Lh3/l;

    iget-object v1, v0, Lh3/l;->l:Lh3/m;

    iget-object v0, v0, Lh3/l;->l:Lh3/m;

    const-string v2, "coil#repeat_count"

    iget-object v1, v1, Lh3/m;->a:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/m$b;

    const/4 v1, -0x1

    invoke-virtual {p2, v1}, Landroid/graphics/drawable/AnimatedImageDrawable;->setRepeatCount(I)V

    const-string p2, "coil#animation_start_callback"

    iget-object v1, v0, Lh3/m;->a:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lh3/m$b;

    const-string p2, "coil#animation_end_callback"

    iget-object v0, v0, Lh3/m;->a:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lh3/m$b;

    move-object p2, p0

    :goto_63
    new-instance v0, Lb3/c;

    iget-object p2, p2, Lz2/p;->b:Lh3/l;

    iget-object p2, p2, Lh3/l;->e:Li3/f;

    invoke-direct {v0, p1, p2}, Lb3/c;-><init>(Landroid/graphics/drawable/Drawable;Li3/f;)V

    return-object v0
.end method

###### Class z2.p.a (z2.p$a)
.class public final Lz2/p$a;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final a(Lc3/m;Lh3/l;)Lz2/f;
    .registers 9

    iget-object v0, p1, Lc3/m;->a:Lz2/r;

    invoke-virtual {v0}, Lz2/r;->h()Lvd/g;

    move-result-object v0

    sget-object v1, Lz2/n;->b:Lvd/h;

    const-wide/16 v2, 0x0

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-nez v1, :cond_78

    sget-object v1, Lz2/n;->a:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_78

    :cond_19
    sget-object v1, Lz2/n;->c:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    const-wide/16 v2, 0x8

    if-eqz v1, :cond_4d

    sget-object v1, Lz2/n;->d:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const-wide/16 v4, 0xc

    sget-object v1, Lz2/n;->e:Lvd/h;

    invoke-interface {v0, v4, v5, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const-wide/16 v4, 0x11

    invoke-interface {v0, v4, v5}, Lvd/g;->request(J)Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Lvd/g;->getBuffer()Lvd/e;

    move-result-object v1

    const-wide/16 v4, 0x10

    invoke-virtual {v1, v4, v5}, Lvd/e;->i(J)B

    move-result v1

    and-int/lit8 v1, v1, 0x2

    int-to-byte v1, v1

    if-lez v1, :cond_4d

    goto :goto_78

    :cond_4d
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    if-lt v1, v4, :cond_76

    const-wide/16 v4, 0x4

    sget-object v1, Lz2/n;->f:Lvd/h;

    invoke-interface {v0, v4, v5, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-eqz v1, :cond_76

    sget-object v1, Lz2/n;->g:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-nez v1, :cond_78

    sget-object v1, Lz2/n;->h:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-nez v1, :cond_78

    sget-object v1, Lz2/n;->i:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v0

    if-eqz v0, :cond_76

    goto :goto_78

    :cond_76
    const/4 p1, 0x0

    return-object p1

    :cond_78
    :goto_78
    new-instance v0, Lz2/p;

    iget-object p1, p1, Lc3/m;->a:Lz2/r;

    invoke-direct {v0, p1, p2}, Lz2/p;-><init>(Lz2/r;Lh3/l;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    instance-of p1, p1, Lz2/p$a;

    return p1
.end method

.method public final hashCode()I
    .registers 2

    const-class v0, Lz2/p$a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

###### Class z2.p.b (z2.p$b)
.class public final Lz2/p$b;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "coil.decode.ImageDecoderDecoder"
    f = "ImageDecoderDecoder.kt"
    l = {
        0x32,
        0x5a
    }
    m = "decode"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Lkotlin/jvm/internal/w;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lz2/p;

.field public e:I


# direct methods
.method public constructor <init>(Lz2/p;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lz2/p$b;->d:Lz2/p;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lz2/p$b;->c:Ljava/lang/Object;

    iget p1, p0, Lz2/p$b;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lz2/p$b;->e:I

    iget-object p1, p0, Lz2/p$b;->d:Lz2/p;

    invoke-virtual {p1, p0}, Lz2/p;->a(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class z2.p.c (z2.p$c)
.class public final Lz2/p$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;

.field public final synthetic b:Lz2/p;

.field public final synthetic c:Lkotlin/jvm/internal/w;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/a0;Lz2/p;Lkotlin/jvm/internal/w;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz2/p$c;->a:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Lz2/p$c;->b:Lz2/p;

    iput-object p3, p0, Lz2/p$c;->c:Lkotlin/jvm/internal/w;

    return-void
.end method


# virtual methods
.method public final onHeaderDecoded(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .registers 11

    iget-object p3, p0, Lz2/p$c;->a:Lkotlin/jvm/internal/a0;

    iput-object p1, p3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual {p2}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p2

    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    move-result p3

    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    move-result p2

    iget-object v0, p0, Lz2/p$c;->b:Lz2/p;

    iget-object v0, v0, Lz2/p;->b:Lh3/l;

    iget-object v1, v0, Lh3/l;->d:Li3/g;

    iget-object v0, v0, Lh3/l;->e:Li3/f;

    sget-object v2, Li3/g;->c:Li3/g;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    move v0, p3

    goto :goto_28

    :cond_22
    iget-object v1, v1, Li3/g;->a:Li3/a;

    invoke-static {v1, v0}, Lm3/c;->b(Li3/a;Li3/f;)I

    move-result v0

    :goto_28
    iget-object v1, p0, Lz2/p$c;->b:Lz2/p;

    iget-object v1, v1, Lz2/p;->b:Lh3/l;

    iget-object v3, v1, Lh3/l;->d:Li3/g;

    iget-object v1, v1, Lh3/l;->e:Li3/f;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    move v1, p2

    goto :goto_3e

    :cond_38
    iget-object v2, v3, Li3/g;->b:Li3/a;

    invoke-static {v2, v1}, Lm3/c;->b(Li3/a;Li3/f;)I

    move-result v1

    :goto_3e
    const/4 v2, 0x1

    if-lez p3, :cond_79

    if-lez p2, :cond_79

    if-ne p3, v0, :cond_47

    if-eq p2, v1, :cond_79

    :cond_47
    iget-object v3, p0, Lz2/p$c;->b:Lz2/p;

    iget-object v3, v3, Lz2/p;->b:Lh3/l;

    iget-object v3, v3, Lh3/l;->e:Li3/f;

    invoke-static {p3, p2, v0, v1, v3}, La4/c;->g(IIIILi3/f;)D

    move-result-wide v0

    iget-object v3, p0, Lz2/p$c;->c:Lkotlin/jvm/internal/w;

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpg-double v6, v0, v4

    if-gez v6, :cond_5b

    const/4 v4, 0x1

    goto :goto_5c

    :cond_5b
    const/4 v4, 0x0

    :goto_5c
    iput-boolean v4, v3, Lkotlin/jvm/internal/w;->a:Z

    if-nez v4, :cond_68

    iget-object v3, p0, Lz2/p$c;->b:Lz2/p;

    iget-object v3, v3, Lz2/p;->b:Lh3/l;

    iget-boolean v3, v3, Lh3/l;->f:Z

    if-nez v3, :cond_79

    :cond_68
    int-to-double v3, p3

    mul-double v3, v3, v0

    invoke-static {v3, v4}, La4/b;->l(D)I

    move-result p3

    int-to-double v3, p2

    mul-double v0, v0, v3

    invoke-static {v0, v1}, La4/b;->l(D)I

    move-result p2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    :cond_79
    iget-object p2, p0, Lz2/p$c;->b:Lz2/p;

    iget-object p2, p2, Lz2/p;->b:Lh3/l;

    iget-object p3, p2, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    invoke-static {p3}, Lm3/c;->a(Landroid/graphics/Bitmap$Config;)Z

    move-result p3

    if-eqz p3, :cond_87

    const/4 p3, 0x3

    goto :goto_88

    :cond_87
    const/4 p3, 0x1

    :goto_88
    invoke-virtual {p1, p3}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    iget-boolean p3, p2, Lh3/l;->g:Z

    xor-int/2addr p3, v2

    invoke-virtual {p1, p3}, Landroid/graphics/ImageDecoder;->setMemorySizePolicy(I)V

    iget-object p3, p2, Lh3/l;->c:Landroid/graphics/ColorSpace;

    if-eqz p3, :cond_98

    invoke-virtual {p1, p3}, Landroid/graphics/ImageDecoder;->setTargetColorSpace(Landroid/graphics/ColorSpace;)V

    :cond_98
    iget-boolean p3, p2, Lh3/l;->h:Z

    xor-int/2addr p3, v2

    invoke-virtual {p1, p3}, Landroid/graphics/ImageDecoder;->setUnpremultipliedRequired(Z)V

    iget-object p2, p2, Lh3/l;->l:Lh3/m;

    const-string p3, "coil#animated_transformation"

    iget-object p2, p2, Lh3/m;->a:Ljava/util/Map;

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lh3/m$b;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/ImageDecoder;->setPostProcessor(Landroid/graphics/PostProcessor;)V

    return-void
.end method
