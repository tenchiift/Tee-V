###### Class sh.d (sh.d)
.class public abstract Lsh/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public b:Lsh/w4;

.field public final c:Lvh/m1$a;

.field public d:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lsh/d;->a:I

    new-instance p1, Lvh/m1$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/d;->c:Lvh/m1$a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/app/Activity;)V
    .registers 7

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    sget-object v2, Llh/q;->b:Ljava/lang/Float;

    const/4 v3, -0x1

    if-eqz v2, :cond_2c

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v4, v2, v4

    if-ltz v4, :cond_17

    goto :goto_2c

    :cond_17
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x1000000

    invoke-virtual {v4, p1}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setAlpha(F)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, p1}, Landroid/app/Dialog;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2c
    :goto_2c
    invoke-virtual {p0}, Lsh/d;->g()Z

    move-result p1

    if-eqz p1, :cond_41

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_37

    goto :goto_38

    :cond_37
    move-object p1, v1

    :goto_38
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_41

    invoke-virtual {p1, v3, v3}, Landroid/view/Window;->setLayout(II)V

    :cond_41
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_46

    goto :goto_47

    :cond_46
    move-object p1, v1

    :goto_47
    new-instance v0, Lsh/b;

    invoke-direct {v0, p0}, Lsh/b;-><init>(Lsh/d;)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_54

    move-object v1, p1

    :cond_54
    invoke-virtual {p0}, Lsh/d;->k()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_61

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void

    :cond_61
    instance-of v0, p0, Lsh/w;

    if-eqz v0, :cond_6e

    const-string v0, "#d0000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_6e
    invoke-virtual {p0}, Lsh/d;->b()Z

    move-result v0

    if-eqz v0, :cond_7e

    new-instance v0, Lah/v2;

    const/16 v1, 0xa

    invoke-direct {v0, p1, v1}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lvh/e;->b(Lpc/a;)V

    :cond_7e
    return-void
.end method

.method public b()Z
    .registers 2

    instance-of v0, p0, Loh/h3;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public d()V
    .registers 3

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_12

    move-object v1, v0

    :cond_12
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_15
    return-void
.end method

.method public final e(Landroid/app/Activity;)V
    .registers 5

    new-instance v0, Lsh/w4;

    new-instance v1, Lch/f;

    const/16 v2, 0xc

    invoke-direct {v1, p0, v2}, Lch/f;-><init>(Ljava/lang/Object;I)V

    iget v2, p0, Lsh/d;->a:I

    invoke-direct {v0, p1, v2, v1}, Lsh/w4;-><init>(Landroid/app/Activity;ILch/f;)V

    iput-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 p1, 0x0

    :try_start_11
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1e

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_1e

    :catch_1c
    move-exception v0

    goto :goto_59

    :cond_1e
    :goto_1e
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_23

    goto :goto_24

    :cond_23
    move-object v0, p1

    :goto_24
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_33

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_33
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_38

    goto :goto_39

    :cond_38
    move-object v0, p1

    :goto_39
    instance-of v1, p0, Lsh/a;

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_45

    goto :goto_46

    :cond_45
    move-object v0, p1

    :goto_46
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_50

    goto :goto_51

    :cond_50
    move-object v0, p1

    :goto_51
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->b(Landroid/view/Window;)V
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_58} :catch_1c

    return-void

    :goto_59
    invoke-static {v0, p1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public f(Lkg/e3;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public g()Z
    .registers 2

    instance-of v0, p0, Lsh/a;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public abstract h()I
.end method

.method public i()V
    .registers 1

    return-void
.end method

.method public j(ILandroid/view/KeyEvent;)V
    .registers 3

    return-void
.end method

.method public k()I
    .registers 2

    const v0, 0x7f0a05a1

    return v0
.end method

.method public final l(Ljava/lang/Integer;)V
    .registers 6

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-lez v0, :cond_26

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_b

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_26

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/z0;

    const/16 v3, 0xc

    invoke-direct {v2, v3, v0, p1}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v2}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    :cond_26
    return-void
.end method

.method public m(Landroid/app/Activity;)V
    .registers 4

    invoke-virtual {p0, p1}, Lsh/d;->e(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p0}, Lsh/d;->n()I

    move-result v1

    goto :goto_1a

    :cond_16
    invoke-virtual {p0}, Lsh/d;->h()I

    move-result v1

    :goto_1a
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(I)V

    invoke-virtual {p0, p1}, Lsh/d;->a(Landroid/app/Activity;)V

    return-void
.end method

.method public n()I
    .registers 2

    invoke-virtual {p0}, Lsh/d;->h()I

    move-result v0

    return v0
.end method

###### Class sh.b (sh.b)
.class public final synthetic Lsh/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic a:Lsh/d;


# direct methods
.method public synthetic constructor <init>(Lsh/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/b;->a:Lsh/d;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 8

    iget-object p1, p0, Lsh/b;->a:Lsh/d;

    iget-object v0, p1, Lsh/d;->c:Lvh/m1$a;

    invoke-virtual {v0, p2, p3}, Lvh/m1$a;->a(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    return v1

    :cond_c
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_4f

    sget-object v0, Lvh/k0;->b:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_4f

    :cond_2b
    iget-object v0, p1, Lsh/d;->b:Lsh/w4;

    const/4 v2, 0x0

    if-eqz v0, :cond_31

    goto :goto_32

    :cond_31
    move-object v0, v2

    :goto_32
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-static {p2, v2}, Lvh/h0;->d(ILnh/u;)Lkg/e3;

    move-result-object v0

    sget-object v3, Lkg/e3;->h:Lkg/e3;

    if-eq v0, v3, :cond_4f

    invoke-virtual {p1, v0}, Lsh/d;->f(Lkg/e3;)Z

    move-result v0

    if-eqz v0, :cond_4f

    iget-object p1, p1, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_4b

    move-object v2, p1

    :cond_4b
    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    return v1

    :cond_4f
    :goto_4f
    invoke-virtual {p1, p2, p3}, Lsh/d;->j(ILandroid/view/KeyEvent;)V

    const/4 p1, 0x0

    return p1
.end method
