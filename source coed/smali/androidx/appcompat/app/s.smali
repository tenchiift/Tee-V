###### Class androidx.appcompat.app.s (androidx.appcompat.app.s)
.class public final synthetic Landroidx/appcompat/app/s;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/transition/g$g;
.implements Ld7/o$a;
.implements Lcom/google/android/exoplayer2/drm/e$b;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Landroidx/appcompat/app/s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lf5/e;)V
    .registers 3

    const/4 p1, 0x5

    iput p1, p0, Landroidx/appcompat/app/s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lg6/k;Lg6/n;)V
    .registers 4

    const/4 p1, 0x7

    iput p1, p0, Landroidx/appcompat/app/s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;ZI)V
    .registers 4

    const/4 p1, 0x6

    iput p1, p0, Landroidx/appcompat/app/s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(III)Li3/a;
    .registers 4

    const/4 v0, -0x2

    if-ne p0, v0, :cond_6

    sget-object p0, Li3/a$b;->a:Li3/a$b;

    return-object p0

    :cond_6
    sub-int/2addr p0, p2

    if-lez p0, :cond_f

    new-instance p1, Li3/a$a;

    invoke-direct {p1, p0}, Li3/a$a;-><init>(I)V

    return-object p1

    :cond_f
    sub-int/2addr p1, p2

    if-lez p1, :cond_18

    new-instance p0, Li3/a$a;

    invoke-direct {p0, p1}, Li3/a$a;-><init>(I)V

    return-object p0

    :cond_18
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(Li3/e;)Li3/g;
    .registers 6

    iget-object p0, p0, Li3/e;->a:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_c

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_d

    :cond_c
    const/4 v0, -0x1

    :goto_d
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    add-int/2addr v4, v3

    invoke-static {v0, v2, v4}, Landroidx/appcompat/app/s;->a(III)Li3/a;

    move-result-object v0

    if-nez v0, :cond_21

    goto :goto_3c

    :cond_21
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_29

    iget v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_29
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p0

    add-int/2addr p0, v3

    invoke-static {v1, v2, p0}, Landroidx/appcompat/app/s;->a(III)Li3/a;

    move-result-object p0

    if-nez p0, :cond_3e

    :goto_3c
    const/4 p0, 0x0

    return-object p0

    :cond_3e
    new-instance v1, Li3/g;

    invoke-direct {v1, v0, p0}, Li3/g;-><init>(Li3/a;Li3/a;)V

    return-object v1
.end method

.method public static bridge synthetic d()Landroid/graphics/Bitmap$Config;
    .registers 1

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGBA_F16:Landroid/graphics/Bitmap$Config;

    return-object v0
.end method

.method public static e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic g(Ljava/lang/CharSequence;)Lj$/util/stream/IntStream;
    .registers 1

    invoke-interface {p0}, Ljava/lang/CharSequence;->codePoints()Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-static {p0}, Lj$/util/stream/IntStream$VivifiedWrapper;->convert(Ljava/util/stream/IntStream;)Lj$/util/stream/IntStream;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public c(Landroidx/transition/g$f;Landroidx/transition/g;Z)V
    .registers 4

    invoke-interface {p1, p2}, Landroidx/transition/g$f;->c(Landroidx/transition/g;)V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Landroidx/appcompat/app/s;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_16

    invoke-interface {p1}, Ld5/b;->k0()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->h()V

    return-void

    :pswitch_f
    invoke-interface {p1}, Ld5/b;->g()V

    invoke-interface {p1}, Ld5/b;->j()V

    return-void

    :pswitch_data_16
    .packed-switch 0x5
        :pswitch_f
        :pswitch_b
    .end packed-switch
.end method

.method public release()V
    .registers 1

    return-void
.end method
