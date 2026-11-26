###### Class com.caverock.androidsvg.SVGImageView (com.caverock.androidsvg.SVGImageView)
.class public Lcom/caverock/androidsvg/SVGImageView;
.super Landroid/widget/ImageView;


# static fields
.field public static final b:Ljava/lang/reflect/Method;


# instance fields
.field public a:Lo3/g;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "setLayerType"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/caverock/androidsvg/SVGImageView;->b:Ljava/lang/reflect/Method;
    :try_end_17
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_17} :catch_17

    :catch_17
    return-void
.end method

.method private setFromString(Ljava/lang/String;)V
    .registers 5

    :try_start_0
    new-instance v0, Lo3/j;

    invoke-direct {v0}, Lo3/j;-><init>()V

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v1}, Lo3/j;->f(Ljava/io/InputStream;)Lo3/g;

    move-result-object v0

    iput-object v0, p0, Lcom/caverock/androidsvg/SVGImageView;->a:Lo3/g;

    invoke-virtual {p0}, Lcom/caverock/androidsvg/SVGImageView;->a()V
    :try_end_17
    .catch Lo3/i; {:try_start_0 .. :try_end_17} :catch_18

    return-void

    :catch_18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not find SVG at: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SVGImageView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    iget-object v0, p0, Lcom/caverock/androidsvg/SVGImageView;->a:Lo3/g;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, v0, Lo3/g;->a:Lo3/g$e0;

    iget-object v2, v1, Lo3/g$q0;->o:Lo3/g$a;

    iget-object v3, v1, Lo3/g$e0;->r:Lo3/g$o;

    if-eqz v3, :cond_38

    iget-object v4, v3, Lo3/g$o;->b:Lo3/g$c1;

    sget-object v5, Lo3/g$c1;->e:Lo3/g$c1;

    if-eq v4, v5, :cond_38

    iget-object v4, v1, Lo3/g$e0;->s:Lo3/g$o;

    if-eqz v4, :cond_38

    iget-object v4, v4, Lo3/g$o;->b:Lo3/g$c1;

    if-eq v4, v5, :cond_38

    invoke-virtual {v3}, Lo3/g$o;->c()F

    move-result v1

    iget-object v2, v0, Lo3/g;->a:Lo3/g$e0;

    iget-object v2, v2, Lo3/g$e0;->s:Lo3/g$o;

    invoke-virtual {v2}, Lo3/g$o;->c()F

    move-result v2

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lo3/g;->c(II)Landroid/graphics/Picture;

    move-result-object v0

    goto :goto_80

    :cond_38
    if-eqz v3, :cond_58

    if-eqz v2, :cond_58

    invoke-virtual {v3}, Lo3/g$o;->c()F

    move-result v1

    iget v3, v2, Lo3/g$a;->d:F

    mul-float v3, v3, v1

    iget v2, v2, Lo3/g$a;->c:F

    div-float/2addr v3, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    float-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lo3/g;->c(II)Landroid/graphics/Picture;

    move-result-object v0

    goto :goto_80

    :cond_58
    iget-object v1, v1, Lo3/g$e0;->s:Lo3/g$o;

    if-eqz v1, :cond_7a

    if-eqz v2, :cond_7a

    invoke-virtual {v1}, Lo3/g$o;->c()F

    move-result v1

    iget v3, v2, Lo3/g$a;->c:F

    mul-float v3, v3, v1

    iget v2, v2, Lo3/g$a;->d:F

    div-float/2addr v3, v2

    float-to-double v2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v1, v3

    invoke-virtual {v0, v2, v1}, Lo3/g;->c(II)Landroid/graphics/Picture;

    move-result-object v0

    goto :goto_80

    :cond_7a
    const/16 v1, 0x200

    invoke-virtual {v0, v1, v1}, Lo3/g;->c(II)Landroid/graphics/Picture;

    move-result-object v0

    :goto_80
    sget-object v1, Lcom/caverock/androidsvg/SVGImageView;->b:Ljava/lang/reflect/Method;

    if-nez v1, :cond_85

    goto :goto_b4

    :cond_85
    :try_start_85
    const-class v2, Landroid/view/View;

    const-string v3, "LAYER_TYPE_SOFTWARE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    new-instance v3, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v2, 0x1

    const/4 v4, 0x0

    aput-object v4, v3, v2

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_ab} :catch_ac

    goto :goto_b4

    :catch_ac
    move-exception v1

    const-string v2, "SVGImageView"

    const-string v3, "Unexpected failure calling setLayerType"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_b4
    new-instance v1, Landroid/graphics/drawable/PictureDrawable;

    invoke-direct {v1, v0}, Landroid/graphics/drawable/PictureDrawable;-><init>(Landroid/graphics/Picture;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setCSS(Ljava/lang/String;)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setImageAsset(Ljava/lang/String;)V
    .registers 6

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Lcom/caverock/androidsvg/SVGImageView$b;

    invoke-direct {v1, p0}, Lcom/caverock/androidsvg/SVGImageView$b;-><init>(Lcom/caverock/androidsvg/SVGImageView;)V

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/io/InputStream;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SVGImageView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setImageResource(I)V
    .registers 4

    new-instance v0, Lcom/caverock/androidsvg/SVGImageView$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/caverock/androidsvg/SVGImageView$a;-><init>(Lcom/caverock/androidsvg/SVGImageView;Landroid/content/Context;I)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Integer;

    invoke-virtual {v0, p1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
    .registers 6

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Lcom/caverock/androidsvg/SVGImageView$b;

    invoke-direct {v1, p0}, Lcom/caverock/androidsvg/SVGImageView$b;-><init>(Lcom/caverock/androidsvg/SVGImageView;)V

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/io/InputStream;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_1a
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SVGImageView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setSVG(Lo3/g;)V
    .registers 3

    if-eqz p1, :cond_8

    iput-object p1, p0, Lcom/caverock/androidsvg/SVGImageView;->a:Lo3/g;

    invoke-virtual {p0}, Lcom/caverock/androidsvg/SVGImageView;->a()V

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null value passed to setSVG()"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.caverock.androidsvg.SVGImageView.a (com.caverock.androidsvg.SVGImageView$a)
.class public final Lcom/caverock/androidsvg/SVGImageView$a;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "Lo3/g;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I

.field public final synthetic c:Lcom/caverock/androidsvg/SVGImageView;


# direct methods
.method public constructor <init>(Lcom/caverock/androidsvg/SVGImageView;Landroid/content/Context;I)V
    .registers 4

    iput-object p1, p0, Lcom/caverock/androidsvg/SVGImageView$a;->c:Lcom/caverock/androidsvg/SVGImageView;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p2, p0, Lcom/caverock/androidsvg/SVGImageView$a;->a:Landroid/content/Context;

    iput p3, p0, Lcom/caverock/androidsvg/SVGImageView$a;->b:I

    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, [Ljava/lang/Integer;

    iget p1, p0, Lcom/caverock/androidsvg/SVGImageView$a;->b:I

    :try_start_4
    iget-object v0, p0, Lcom/caverock/androidsvg/SVGImageView$a;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Lo3/j;

    invoke-direct {v1}, Lo3/j;-><init>()V

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0
    :try_end_13
    .catch Lo3/i; {:try_start_4 .. :try_end_13} :catch_20

    :try_start_13
    invoke-virtual {v1, v0}, Lo3/j;->f(Ljava/io/InputStream;)Lo3/g;

    move-result-object v1
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_1b

    :try_start_17
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_3e
    .catch Lo3/i; {:try_start_17 .. :try_end_1a} :catch_20

    goto :goto_3e

    :catchall_1b
    move-exception v1

    :try_start_1c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1f} :catch_1f
    .catch Lo3/i; {:try_start_1c .. :try_end_1f} :catch_20

    :catch_1f
    :try_start_1f
    throw v1
    :try_end_20
    .catch Lo3/i; {:try_start_1f .. :try_end_20} :catch_20

    :catch_20
    move-exception v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object v0, v1, p1

    const-string p1, "Error loading resource 0x%x: %s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "SVGImageView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    :catch_3e
    :goto_3e
    return-object v1
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lo3/g;

    iget-object v0, p0, Lcom/caverock/androidsvg/SVGImageView$a;->c:Lcom/caverock/androidsvg/SVGImageView;

    iput-object p1, v0, Lcom/caverock/androidsvg/SVGImageView;->a:Lo3/g;

    invoke-virtual {v0}, Lcom/caverock/androidsvg/SVGImageView;->a()V

    return-void
.end method

###### Class com.caverock.androidsvg.SVGImageView.b (com.caverock.androidsvg.SVGImageView$b)
.class public final Lcom/caverock/androidsvg/SVGImageView$b;
.super Landroid/os/AsyncTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/io/InputStream;",
        "Ljava/lang/Integer;",
        "Lo3/g;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lcom/caverock/androidsvg/SVGImageView;


# direct methods
.method public constructor <init>(Lcom/caverock/androidsvg/SVGImageView;)V
    .registers 2

    iput-object p1, p0, Lcom/caverock/androidsvg/SVGImageView$b;->a:Lcom/caverock/androidsvg/SVGImageView;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, [Ljava/io/InputStream;

    const-string v0, "Parse error loading URI: "

    const/4 v1, 0x0

    :try_start_5
    aget-object v2, p1, v1

    new-instance v3, Lo3/j;

    invoke-direct {v3}, Lo3/j;-><init>()V

    invoke-virtual {v3, v2}, Lo3/j;->f(Ljava/io/InputStream;)Lo3/g;

    move-result-object v0
    :try_end_10
    .catch Lo3/i; {:try_start_5 .. :try_end_10} :catch_18
    .catchall {:try_start_5 .. :try_end_10} :catchall_16

    :try_start_10
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_15} :catch_34

    return-object v0

    :catchall_16
    move-exception v0

    goto :goto_35

    :catch_18
    move-exception v2

    :try_start_19
    const-string v3, "SVGImageView"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_19 .. :try_end_2e} :catchall_16

    :try_start_2e
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_33} :catch_33

    :catch_33
    const/4 v0, 0x0

    :catch_34
    return-object v0

    :goto_35
    :try_start_35
    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3a} :catch_3a

    :catch_3a
    throw v0
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lo3/g;

    iget-object v0, p0, Lcom/caverock/androidsvg/SVGImageView$b;->a:Lcom/caverock/androidsvg/SVGImageView;

    iput-object p1, v0, Lcom/caverock/androidsvg/SVGImageView;->a:Lo3/g;

    invoke-virtual {v0}, Lcom/caverock/androidsvg/SVGImageView;->a()V

    return-void
.end method
