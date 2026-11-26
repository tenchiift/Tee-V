###### Class sh.m (sh.m)
.class public final Lsh/m;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lng/c;

.field public c:I

.field public final d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/view/View;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final j:Landroid/os/Handler;

.field public k:Lsh/m$a;

.field public final l:Landroidx/appcompat/app/w;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lng/c;ILpc/l;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lng/c;",
            "I",
            "Lpc/l<",
            "-",
            "Lng/e;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/m;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/m;->b:Lng/c;

    iput p3, p0, Lsh/m;->c:I

    iput-object p4, p0, Lsh/m;->d:Lpc/l;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lsh/m;->j:Landroid/os/Handler;

    new-instance p2, Landroidx/appcompat/app/w;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lsh/m;->l:Landroidx/appcompat/app/w;

    new-instance p1, Lsh/l;

    invoke-direct {p1, p0}, Lsh/l;-><init>(Lsh/m;)V

    invoke-virtual {p2, p1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    sget-object p1, Lkg/g3;->d4:Lkg/g3;

    const/4 p3, 0x1

    invoke-virtual {p1, p3}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_39

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_39

    const/4 p4, 0x2

    invoke-virtual {p1, p4}, Landroid/view/Window;->clearFlags(I)V

    :cond_39
    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_45

    const p4, 0x106000d

    invoke-virtual {p1, p4}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_45
    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_51

    const p4, 0x800005

    invoke-virtual {p1, p4}, Landroid/view/Window;->setGravity(I)V

    :cond_51
    invoke-virtual {p2, p3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {p2, p3}, Landroid/app/Dialog;->setCancelable(Z)V

    const p1, 0x7f0d0064

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/w;->setContentView(I)V

    const p1, 0x7f0a0d4d

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/m;->e:Landroid/widget/TextView;

    const p1, 0x7f0a046e

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lsh/m;->f:Landroid/view/View;

    const p1, 0x7f0a0477

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/m;->g:Landroid/widget/TextView;

    const p1, 0x7f0a106a

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/m;->h:Landroid/widget/TextView;

    const p1, 0x7f0a0a84

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object p1, p0, Lsh/m;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {p0}, Lsh/m;->b()V

    invoke-virtual {p2}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lsh/m;->k:Lsh/m$a;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lsh/m;->j:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lsh/m;->k:Lsh/m$a;

    :cond_c
    return-void
.end method

.method public final b()V
    .registers 3

    iget v0, p0, Lsh/m;->c:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lsh/m;->e:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lah/c1;

    const/16 v1, 0xd

    invoke-direct {v0, p0, v1}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

###### Class sh.m.a (sh.m$a)
.class public final Lsh/m$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/m;

.field public final synthetic b:Lng/e;


# direct methods
.method public constructor <init>(Lng/e;Lsh/m;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lsh/m$a;->a:Lsh/m;

    iput-object p1, p0, Lsh/m$a;->b:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lsh/m$a;->a:Lsh/m;

    iget-object v1, v0, Lsh/m;->l:Landroidx/appcompat/app/w;

    iget-object v2, v0, Lsh/m;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_27

    :cond_d
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_1e

    sget-object v2, Lag/g0;->c:Lcc/n;

    :try_start_15
    invoke-virtual {v1}, Landroidx/appcompat/app/w;->dismiss()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_18} :catch_19

    goto :goto_1e

    :catch_19
    move-exception v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1e
    :goto_1e
    iget-object v1, p0, Lsh/m$a;->b:Lng/e;

    if-eqz v1, :cond_27

    iget-object v0, v0, Lsh/m;->d:Lpc/l;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    :goto_27
    return-void
.end method

###### Class sh.m.b (sh.m$b)
.class public final Lsh/m$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lsh/m;


# direct methods
.method public constructor <init>(Lng/e;Lsh/m;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/m$b;->a:Lng/e;

    iput-object p2, p0, Lsh/m$b;->b:Lsh/m;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget-object v0, p0, Lsh/m$b;->b:Lsh/m;

    iget-object v1, v0, Lsh/m;->f:Landroid/view/View;

    iget-object v2, p0, Lsh/m$b;->a:Lng/e;

    if-eqz v2, :cond_3b

    const/4 v3, 0x0

    :try_start_9
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lsh/m;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    iget-object v1, v0, Lsh/m;->g:Landroid/widget/TextView;

    sget-boolean v3, Lvh/m1;->a:Z

    iget-object v3, v0, Lsh/m;->b:Lng/c;

    invoke-static {v3, v2}, Lvh/m1;->g(Lng/c;Lng/e;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lsh/m;->h:Landroid/widget/TextView;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v5, p0, Lsh/m$b;->a:Lng/e;

    const-wide/16 v7, 0x0

    const/4 v9, 0x6

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v3

    invoke-virtual {v3}, Lng/h;->r()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3f

    :catch_39
    move-exception v0

    goto :goto_9f

    :cond_3b
    const/4 v3, 0x4

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_3f
    new-instance v1, Lsh/m$a;

    invoke-direct {v1, v2, v0}, Lsh/m$a;-><init>(Lng/e;Lsh/m;)V

    iget-object v2, v0, Lsh/m;->j:Landroid/os/Handler;

    sget-object v3, Lkg/g3;->e3:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->t(Z)J

    move-result-wide v5

    const-string v3, "Huge"

    const-string v7, "Giant"

    filled-new-array {v3, v7}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    sget-object v7, Lkg/g3;->V0:Lkg/g3;

    invoke-virtual {v7, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v8, 0x3e8

    if-eqz v3, :cond_77

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    :goto_72
    long-to-double v7, v8

    mul-double v3, v3, v7

    double-to-long v3, v3

    goto :goto_95

    :cond_77
    const-string v3, "Large"

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-virtual {v7, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8c

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    goto :goto_72

    :cond_8c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    goto :goto_72

    :goto_95
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object v1, v0, Lsh/m;->k:Lsh/m$a;
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9e} :catch_39

    return-void

    :goto_9f
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.l (sh.l)
.class public final synthetic Lsh/l;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic a:Lsh/m;


# direct methods
.method public synthetic constructor <init>(Lsh/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/l;->a:Lsh/m;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 9

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    const/16 v0, 0x11

    const/4 v1, 0x7

    const/4 v2, 0x1

    if-eqz p3, :cond_7f

    if-eq p3, v2, :cond_e

    goto/16 :goto_90

    :cond_e
    sget-object p3, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p3, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    iget-object v3, p0, Lsh/l;->a:Lsh/m;

    if-eqz p3, :cond_23

    invoke-virtual {v3}, Lsh/m;->a()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return v2

    :cond_23
    const/16 p3, 0x43

    if-ne p2, p3, :cond_34

    invoke-virtual {v3}, Lsh/m;->a()V

    iget p1, v3, Lsh/m;->c:I

    div-int/lit8 p1, p1, 0xa

    iput p1, v3, Lsh/m;->c:I

    invoke-virtual {v3}, Lsh/m;->b()V

    return v2

    :cond_34
    sget-object p3, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_60

    invoke-virtual {v3}, Lsh/m;->a()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    iget p2, v3, Lsh/m;->c:I

    iget-object p3, v3, Lsh/m;->b:Lng/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, v2, p3}, Lah/v1;->e(IZLng/c;)Lng/e;

    move-result-object p1

    if-eqz p1, :cond_8f

    iget-object p2, v3, Lsh/m;->d:Lpc/l;

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v2

    :cond_60
    if-gt v1, p2, :cond_90

    if-ge p2, v0, :cond_90

    invoke-virtual {v3}, Lsh/m;->a()V

    iget p1, v3, Lsh/m;->c:I

    if-nez p1, :cond_6d

    sub-int/2addr p2, v1

    goto :goto_71

    :cond_6d
    mul-int/lit8 p1, p1, 0xa

    sub-int/2addr p2, v1

    add-int/2addr p2, p1

    :goto_71
    iput p2, v3, Lsh/m;->c:I

    const/16 p1, 0x270f

    if-le p2, p1, :cond_7b

    rem-int/lit8 p2, p2, 0xa

    iput p2, v3, Lsh/m;->c:I

    :cond_7b
    invoke-virtual {v3}, Lsh/m;->b()V

    return v2

    :cond_7f
    if-gt v1, p2, :cond_90

    if-ge p2, v0, :cond_90

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-eqz p1, :cond_90

    :cond_8f
    return v2

    :cond_90
    :goto_90
    const/4 p1, 0x0

    return p1
.end method
