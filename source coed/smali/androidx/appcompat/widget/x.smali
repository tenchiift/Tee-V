###### Class androidx.appcompat.widget.x (androidx.appcompat.widget.x)
.class public final synthetic Landroidx/appcompat/widget/x;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Lcom/applovin/impl/sdk/m$d;
.implements Ld7/o$a;
.implements Lc6/a$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Landroidx/appcompat/widget/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;F)V
    .registers 3

    const/4 p1, 0x7

    iput p1, p0, Landroidx/appcompat/widget/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lf5/e;)V
    .registers 3

    const/4 p1, 0x6

    iput p1, p0, Landroidx/appcompat/widget/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic b(I)I
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_9

    const/4 v1, 0x2

    if-ne p0, v1, :cond_7

    return v0

    :cond_7
    const/4 p0, 0x0

    throw p0

    :cond_9
    const/4 p0, -0x1

    return p0
.end method

.method public static bridge synthetic c(Landroid/graphics/Insets;)I
    .registers 1

    iget p0, p0, Landroid/graphics/Insets;->left:I

    return p0
.end method

.method public static d(Lcom/applovin/shadow/okio/Path;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p4, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static h(Lcom/google/android/exoplayer2/drm/c;Lcom/google/android/exoplayer2/drm/c;)V
    .registers 3

    if-ne p0, p1, :cond_3

    goto :goto_e

    :cond_3
    const/4 v0, 0x0

    if-eqz p1, :cond_9

    invoke-interface {p1, v0}, Lcom/google/android/exoplayer2/drm/c;->a(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_9
    if-eqz p0, :cond_e

    invoke-interface {p0, v0}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_e
    :goto_e
    return-void
.end method


# virtual methods
.method public a(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p1, p2}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(IIIII)Z
    .registers 9

    const/16 v0, 0x43

    const/4 v1, 0x2

    const/16 v2, 0x4d

    if-ne p2, v0, :cond_11

    const/16 v0, 0x4f

    if-ne p3, v0, :cond_11

    if-ne p4, v2, :cond_11

    if-eq p5, v2, :cond_1f

    if-eq p1, v1, :cond_1f

    :cond_11
    if-ne p2, v2, :cond_21

    const/16 p2, 0x4c

    if-ne p3, p2, :cond_21

    if-ne p4, p2, :cond_21

    const/16 p2, 0x54

    if-eq p5, p2, :cond_1f

    if-ne p1, v1, :cond_21

    :cond_1f
    const/4 p1, 0x1

    return p1

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {p1}, Lcom/applovin/impl/a3;->y(Lcom/applovin/impl/j5;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Landroidx/appcompat/widget/x;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_12

    invoke-interface {p1}, Ld5/b;->E()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->C()V

    invoke-interface {p1}, Ld5/b;->t()V

    return-void

    :pswitch_data_12
    .packed-switch 0x6
        :pswitch_b
    .end packed-switch
.end method
