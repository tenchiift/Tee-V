###### Class androidx.appcompat.view.menu.r (androidx.appcompat.view.menu.r)
.class public final synthetic Landroidx/appcompat/view/menu/r;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unity3d/services/core/webview/bridge/IInvocationCallbackInvoker;
.implements Ld7/o$a;
.implements Lx5/i$f;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Landroidx/appcompat/view/menu/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;I)V
    .registers 3

    const/4 p1, 0x7

    iput p1, p0, Landroidx/appcompat/view/menu/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/Exception;)V
    .registers 3

    const/16 p1, 0x8

    iput p1, p0, Landroidx/appcompat/view/menu/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/String;JJ)V
    .registers 7

    const/4 p1, 0x6

    iput p1, p0, Landroidx/appcompat/view/menu/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic b(I)Z
    .registers 3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_11

    const/4 v1, 0x2

    if-eq p0, v1, :cond_11

    const/4 v0, 0x3

    const/4 v1, 0x0

    if-eq p0, v0, :cond_10

    const/4 v0, 0x4

    if-ne p0, v0, :cond_e

    return v1

    :cond_e
    const/4 p0, 0x0

    throw p0

    :cond_10
    return v1

    :cond_11
    return v0
.end method

.method public static synthetic c(I)Z
    .registers 4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p0, v1, :cond_11

    const/4 v1, 0x3

    if-eq p0, v1, :cond_10

    const/4 v0, 0x4

    if-ne p0, v0, :cond_e

    return v2

    :cond_e
    const/4 p0, 0x0

    throw p0

    :cond_10
    return v0

    :cond_11
    return v2

    :cond_12
    return v0
.end method

.method public static d(FFFF)F
    .registers 4

    sub-float/2addr p0, p1

    mul-float p0, p0, p2

    add-float/2addr p0, p3

    return p0
.end method

.method public static bridge synthetic e(Ljava/lang/Object;)Landroid/view/Display$Mode;
    .registers 1

    check-cast p0, Landroid/view/Display$Mode;

    return-object p0
.end method

.method public static f(ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(JLjava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    new-instance v0, Lcc/j;

    invoke-direct {v0, p0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lx5/e;

    iget-object p1, p1, Lx5/e;->a:Ljava/lang/String;

    const-string v0, "OMX.google"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Landroidx/appcompat/view/menu/r;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_1a

    invoke-interface {p1}, Ld5/b;->B()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->H()V

    return-void

    :pswitch_f
    invoke-interface {p1}, Ld5/b;->b0()V

    invoke-interface {p1}, Ld5/b;->g0()V

    invoke-interface {p1}, Ld5/b;->m0()V

    return-void

    nop

    :pswitch_data_1a
    .packed-switch 0x6
        :pswitch_f
        :pswitch_b
    .end packed-switch
.end method

.method public invokeCallback(Lcom/unity3d/services/core/webview/bridge/Invocation;)V
    .registers 2

    invoke-static {p1}, Lcom/unity3d/services/core/webview/bridge/SharedInstances;->a(Lcom/unity3d/services/core/webview/bridge/Invocation;)V

    return-void
.end method
