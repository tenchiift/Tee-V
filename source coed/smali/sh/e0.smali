###### Class sh.e0 (sh.e0)
.class public final Lsh/e0;
.super Lsh/d;


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Lpc/l;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/e0;->e:Ljava/lang/String;

    iput-object p2, p0, Lsh/e0;->f:Lpc/l;

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d0176

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 11

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    const v2, 0x7f0a04ec

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x3

    if-eqz v0, :cond_1c

    new-instance v3, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;

    invoke-direct {v3, p0, v2}, Lcom/applovin/impl/mediation/debugger/ui/testmode/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1c
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    move-object v0, v1

    :goto_22
    const v3, 0x7f0a05b3

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget-object v3, Lkg/f3;->A:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->a()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_37

    if-eqz v0, :cond_37

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_37
    iget-object v3, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v3, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v3, v1

    :goto_3d
    const v5, 0x7f0a121a

    invoke-virtual {v3, v5}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iget-object v5, p0, Lsh/e0;->e:Ljava/lang/String;

    if-nez v5, :cond_50

    const/16 v5, 0x8

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_53

    :cond_50
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_53
    const/4 v3, 0x4

    new-array v5, v3, [Landroid/widget/NumberPicker;

    iget-object v6, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_5b

    goto :goto_5c

    :cond_5b
    move-object v6, v1

    :goto_5c
    const v7, 0x7f0a0660

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    aput-object v6, v5, v4

    iget-object v6, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_6a

    goto :goto_6b

    :cond_6a
    move-object v6, v1

    :goto_6b
    const v7, 0x7f0a0661

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v5, v7

    iget-object v6, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object v6, v1

    :goto_7b
    const v8, 0x7f0a0662

    invoke-virtual {v6, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x2

    aput-object v6, v5, v8

    iget-object v6, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_8a

    goto :goto_8b

    :cond_8a
    move-object v6, v1

    :goto_8b
    const v8, 0x7f0a0663

    invoke-virtual {v6, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v6

    aput-object v6, v5, v2

    const/4 v2, 0x0

    :goto_95
    if-ge v2, v3, :cond_b5

    aget-object v6, v5, v2

    invoke-virtual {v6, v4}, Landroid/widget/NumberPicker;->setMinValue(I)V

    aget-object v6, v5, v2

    const/16 v8, 0x9

    invoke-virtual {v6, v8}, Landroid/widget/NumberPicker;->setMaxValue(I)V

    aget-object v6, v5, v2

    new-instance v8, Lsh/c0;

    invoke-direct {v8, p0, v5}, Lsh/c0;-><init>(Lsh/e0;[Landroid/widget/NumberPicker;)V

    invoke-virtual {v6, v8}, Landroid/widget/NumberPicker;->setOnValueChangedListener(Landroid/widget/NumberPicker$OnValueChangeListener;)V

    aget-object v6, v5, v2

    invoke-virtual {v6, v7}, Landroid/widget/NumberPicker;->setWrapSelectorWheel(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_95

    :cond_b5
    iget-object v2, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_ba

    goto :goto_bb

    :cond_ba
    move-object v2, v1

    :goto_bb
    new-instance v3, Lsh/d0;

    invoke-direct {v3, v0, v5, p0}, Lsh/d0;-><init>(Landroid/view/View;[Landroid/widget/NumberPicker;Lsh/e0;)V

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    invoke-static {v1}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_f8

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1302f2

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f1304fb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : \ud83c\udd97 OK : "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_f8
    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_fd

    move-object v1, p1

    :cond_fd
    invoke-virtual {v1}, Lsh/w4;->show()V

    return-void
.end method

.method public final o([Landroid/widget/NumberPicker;)V
    .registers 8

    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_1b

    aget-object v3, p1, v2

    invoke-virtual {v3}, Landroid/widget/NumberPicker;->getValue()I

    move-result v3

    int-to-short v3, v3

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1b
    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, ""

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lsh/e0;->f:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3d

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_39

    goto :goto_3a

    :cond_39
    const/4 p1, 0x0

    :goto_3a
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_3d
    return-void
.end method

###### Class sh.e0.a (sh.e0$a)
.class public final Lsh/e0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/e0;

.field public final synthetic b:[Landroid/widget/NumberPicker;


# direct methods
.method public constructor <init>(Lsh/e0;[Landroid/widget/NumberPicker;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/e0$a;->a:Lsh/e0;

    iput-object p2, p0, Lsh/e0$a;->b:[Landroid/widget/NumberPicker;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/e0$a;->a:Lsh/e0;

    iget-object v1, p0, Lsh/e0$a;->b:[Landroid/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lsh/e0;->o([Landroid/widget/NumberPicker;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.e0.b (sh.e0$b)
.class public final Lsh/e0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/e0;

.field public final synthetic b:[Landroid/widget/NumberPicker;


# direct methods
.method public constructor <init>(Lsh/e0;[Landroid/widget/NumberPicker;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/e0$b;->a:Lsh/e0;

    iput-object p2, p0, Lsh/e0$b;->b:[Landroid/widget/NumberPicker;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/e0$b;->a:Lsh/e0;

    iget-object v1, p0, Lsh/e0$b;->b:[Landroid/widget/NumberPicker;

    invoke-virtual {v0, v1}, Lsh/e0;->o([Landroid/widget/NumberPicker;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.c0 (sh.c0)
.class public final synthetic Lsh/c0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/NumberPicker$OnValueChangeListener;


# instance fields
.field public final synthetic a:Lsh/e0;

.field public final synthetic b:[Landroid/widget/NumberPicker;


# direct methods
.method public synthetic constructor <init>(Lsh/e0;[Landroid/widget/NumberPicker;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/c0;->a:Lsh/e0;

    iput-object p2, p0, Lsh/c0;->b:[Landroid/widget/NumberPicker;

    return-void
.end method


# virtual methods
.method public final onValueChange(Landroid/widget/NumberPicker;II)V
    .registers 4

    iget-object p1, p0, Lsh/c0;->a:Lsh/e0;

    iget-object p2, p0, Lsh/c0;->b:[Landroid/widget/NumberPicker;

    invoke-virtual {p1, p2}, Lsh/e0;->o([Landroid/widget/NumberPicker;)V

    return-void
.end method

###### Class sh.d0 (sh.d0)
.class public final synthetic Lsh/d0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:[Landroid/widget/NumberPicker;

.field public final synthetic c:Lsh/e0;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;[Landroid/widget/NumberPicker;Lsh/e0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/d0;->a:Landroid/view/View;

    iput-object p2, p0, Lsh/d0;->b:[Landroid/widget/NumberPicker;

    iput-object p3, p0, Lsh/d0;->c:Lsh/e0;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 13

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_31

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ne p1, v2, :cond_c1

    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c1

    iget-object p1, p0, Lsh/d0;->a:Landroid/view/View;

    if-eqz p1, :cond_c1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p2

    if-nez p2, :cond_2c

    const/16 p2, 0x8

    goto :goto_2d

    :cond_2c
    const/4 p2, 0x0

    :goto_2d
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return v1

    :cond_31
    iget-object p3, p0, Lsh/d0;->b:[Landroid/widget/NumberPicker;

    iget-object v0, p0, Lsh/d0;->c:Lsh/e0;

    const-wide/16 v3, 0x0

    const/4 v5, 0x7

    const/4 v6, 0x3

    if-gt v5, p2, :cond_7c

    const/16 v7, 0x11

    if-ge p2, v7, :cond_7c

    :goto_3f
    if-ge v1, v6, :cond_4f

    aget-object v7, p3, v1

    add-int/lit8 v1, v1, 0x1

    aget-object v8, p3, v1

    invoke-virtual {v8}, Landroid/widget/NumberPicker;->getValue()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/NumberPicker;->setValue(I)V

    goto :goto_3f

    :cond_4f
    aget-object v1, p3, v6

    sub-int/2addr p2, v5

    invoke-virtual {v1, p2}, Landroid/widget/NumberPicker;->setValue(I)V

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v1, Lsh/e0$a;

    invoke-direct {v1, v0, p3}, Lsh/e0$a;-><init>(Lsh/e0;[Landroid/widget/NumberPicker;)V

    cmp-long p3, p1, v3

    if-gtz p3, :cond_70

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v2

    :cond_70
    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/Handler;

    invoke-virtual {p3, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v2

    :cond_7c
    const/16 v5, 0x90

    if-gt v5, p2, :cond_c1

    const/16 v7, 0x9a

    if-ge p2, v7, :cond_c1

    :goto_84
    if-ge v1, v6, :cond_94

    aget-object v7, p3, v1

    add-int/lit8 v1, v1, 0x1

    aget-object v8, p3, v1

    invoke-virtual {v8}, Landroid/widget/NumberPicker;->getValue()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/NumberPicker;->setValue(I)V

    goto :goto_84

    :cond_94
    aget-object v1, p3, v6

    sub-int/2addr p2, v5

    invoke-virtual {v1, p2}, Landroid/widget/NumberPicker;->setValue(I)V

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v1, Lsh/e0$b;

    invoke-direct {v1, v0, p3}, Lsh/e0$b;-><init>(Lsh/e0;[Landroid/widget/NumberPicker;)V

    cmp-long p3, p1, v3

    if-gtz p3, :cond_b5

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v2

    :cond_b5
    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/Handler;

    invoke-virtual {p3, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v2

    :cond_c1
    return v1
.end method
