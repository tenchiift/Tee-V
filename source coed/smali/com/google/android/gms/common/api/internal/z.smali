###### Class com.google.android.gms.common.api.internal.z (com.google.android.gms.common.api.internal.z)
.class public final Lcom/google/android/gms/common/api/internal/z;
.super Ljava/lang/Object;

# interfaces
.implements Lj2/t;
.implements Ll7/a;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    const/4 v7, 0x0

    const-wide v3, 0x7fffffffffffffffL

    const/4 v0, -0x1

    const-wide/16 v1, -0x1

    const/4 v5, 0x0

    const-string v6, "application/eia-608"

    invoke-static/range {v0 .. v7}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    invoke-interface {p1, v0}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static c(Ld7/x;)Lcom/google/android/gms/common/api/internal/z;
    .registers 4

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ld7/x;->B(I)V

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v0

    shr-int/lit8 v1, v0, 0x1

    and-int/lit8 v0, v0, 0x1

    const/4 v2, 0x5

    shl-int/2addr v0, v2

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result p0

    shr-int/lit8 p0, p0, 0x3

    and-int/lit8 p0, p0, 0x1f

    or-int/2addr p0, v0

    const/4 v0, 0x4

    if-eq v1, v0, :cond_30

    if-eq v1, v2, :cond_30

    const/4 v0, 0x7

    if-ne v1, v0, :cond_20

    goto :goto_30

    :cond_20
    const/16 v0, 0x8

    if-ne v1, v0, :cond_27

    const-string v0, "hev1"

    goto :goto_32

    :cond_27
    const/16 v0, 0x9

    if-ne v1, v0, :cond_2e

    const-string v0, "avc3"

    goto :goto_32

    :cond_2e
    const/4 p0, 0x0

    return-object p0

    :cond_30
    :goto_30
    const-string v0, "dvhe"

    :goto_32
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".0"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    if-ge p0, v1, :cond_47

    goto :goto_49

    :cond_47
    const-string v0, "."

    :goto_49
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/google/android/gms/common/api/internal/z;

    invoke-direct {v0, p0}, Lcom/google/android/gms/common/api/internal/z;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public a()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;

    invoke-interface {v0}, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;->getSupportedFeatures()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public b(JLb5/m;)V
    .registers 15

    :goto_0
    invoke-virtual {p3}, Lb5/m;->a()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_63

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_9
    invoke-virtual {p3}, Lb5/m;->n()I

    move-result v2

    add-int/2addr v1, v2

    const/16 v3, 0xff

    if-eq v2, v3, :cond_9

    :goto_12
    invoke-virtual {p3}, Lb5/m;->n()I

    move-result v2

    add-int v8, v0, v2

    if-eq v2, v3, :cond_61

    const/4 v0, 0x4

    if-ne v1, v0, :cond_5b

    const/16 v0, 0x8

    if-ge v8, v0, :cond_22

    goto :goto_5b

    :cond_22
    iget v0, p3, Lb5/m;->b:I

    invoke-virtual {p3}, Lb5/m;->n()I

    move-result v1

    invoke-virtual {p3}, Lb5/m;->s()I

    move-result v2

    invoke-virtual {p3}, Lb5/m;->e()I

    move-result v3

    invoke-virtual {p3}, Lb5/m;->n()I

    move-result v4

    invoke-virtual {p3, v0}, Lb5/m;->w(I)V

    const/16 v0, 0xb5

    if-ne v1, v0, :cond_5b

    const/16 v0, 0x31

    if-ne v2, v0, :cond_5b

    const v0, 0x47413934

    if-ne v3, v0, :cond_5b

    const/4 v0, 0x3

    if-ne v4, v0, :cond_5b

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Li4/m;

    invoke-interface {v0, v8, p3}, Li4/m;->i(ILb5/m;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Li4/m;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x1

    move-wide v5, p1

    invoke-interface/range {v4 .. v10}, Li4/m;->g(JIII[B)V

    goto :goto_5f

    :cond_5b
    :goto_5b
    move-wide v5, p1

    invoke-virtual {p3, v8}, Lb5/m;->x(I)V

    :goto_5f
    move-wide p1, v5

    goto :goto_0

    :cond_61
    move v0, v8

    goto :goto_12

    :cond_63
    return-void
.end method

.method public createWebView(Landroid/webkit/WebView;)Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;

    invoke-interface {v0, p1}, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;->createWebView(Landroid/webkit/WebView;)Ljava/lang/reflect/InvocationHandler;

    move-result-object p1

    const-class v0, Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;

    invoke-static {v0, p1}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/chromium/support_lib_boundary/WebViewProviderBoundaryInterface;

    return-object p1
.end method

.method public f(Landroid/graphics/Bitmap;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Ll7/i;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Ll7/i;->i(Landroid/graphics/Bitmap;I)V

    return-void
.end method

.method public getDropDataProvider()Lorg/chromium/support_lib_boundary/DropDataContentProviderBoundaryInterface;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;

    invoke-interface {v0}, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;->getDropDataProvider()Ljava/lang/reflect/InvocationHandler;

    move-result-object v0

    const-class v1, Lorg/chromium/support_lib_boundary/DropDataContentProviderBoundaryInterface;

    invoke-static {v1, v0}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/chromium/support_lib_boundary/DropDataContentProviderBoundaryInterface;

    return-object v0
.end method

.method public getWebkitToCompatConverter()Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    check-cast v0, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;

    invoke-interface {v0}, Lorg/chromium/support_lib_boundary/WebViewProviderFactoryBoundaryInterface;->getWebkitToCompatConverter()Ljava/lang/reflect/InvocationHandler;

    move-result-object v0

    const-class v1, Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;

    invoke-static {v1, v0}, Lxd/a;->a(Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/chromium/support_lib_boundary/WebkitToCompatConverterBoundaryInterface;

    return-object v0
.end method
