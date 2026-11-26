###### Class androidx.transition.j (androidx.transition.j)
.class public final synthetic Landroidx/transition/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/transition/g$g;
.implements Lq/a;
.implements Lg/a;
.implements Ld7/o$a;
.implements Ll5/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Landroidx/transition/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;II)V
    .registers 4

    const/16 p1, 0x8

    iput p1, p0, Landroidx/transition/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lcom/google/android/exoplayer2/Format;Lf5/h;)V
    .registers 4

    const/4 p1, 0x7

    iput p1, p0, Landroidx/transition/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(IIII)I
    .registers 4

    invoke-static {p0}, Lcom/google/android/gms/internal/cast/x5;->a(I)I

    move-result p0

    add-int/2addr p0, p1

    add-int/2addr p0, p2

    add-int/2addr p0, p3

    return p0
.end method

.method public static bridge synthetic e(Landroid/content/res/Configuration;)I
    .registers 1

    iget p0, p0, Landroid/content/res/Configuration;->fontWeightAdjustment:I

    return p0
.end method

.method public static bridge synthetic f()Ljava/lang/Class;
    .registers 1

    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    return-object v0
.end method

.method public static g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic h(Ljava/lang/Object;)Z
    .registers 1

    instance-of p0, p0, Landroid/media/AudioFocusRequest;

    return p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Landroidx/activity/result/ActivityResult;

    invoke-static {p1}, Lcom/unity3d/ads/adplayer/FullScreenWebViewDisplay;->g(Landroidx/activity/result/ActivityResult;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {p1}, Lcom/applovin/impl/sdk/ad/b;->p(Lcom/applovin/impl/j5;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/net/Uri;Ljava/util/Map;)[Ll5/h;
    .registers 6

    new-instance p1, Lv5/c0;

    new-instance p2, Ld7/g0;

    const-wide/16 v0, 0x0

    invoke-direct {p2, v0, v1}, Ld7/g0;-><init>(J)V

    new-instance v0, Lv5/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lv5/g;-><init>(I)V

    const/4 v2, 0x1

    invoke-direct {p1, v2, p2, v0}, Lv5/c0;-><init>(ILd7/g0;Lv5/g;)V

    new-array p2, v2, [Lv5/c0;

    aput-object p1, p2, v1

    check-cast p2, [Ll5/h;

    return-object p2
.end method

.method public c(Landroidx/transition/g$f;Landroidx/transition/g;Z)V
    .registers 4

    invoke-interface {p1}, Landroidx/transition/g$f;->d()V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Landroidx/transition/j;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_16

    invoke-interface {p1}, Ld5/b;->l()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->q0()V

    invoke-interface {p1}, Ld5/b;->W()V

    invoke-interface {p1}, Ld5/b;->p()V

    return-void

    nop

    :pswitch_data_16
    .packed-switch 0x7
        :pswitch_b
    .end packed-switch
.end method
