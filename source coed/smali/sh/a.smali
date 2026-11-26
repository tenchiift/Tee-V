###### Class sh.a (sh.a)
.class public final Lsh/a;
.super Lsh/d;


# instance fields
.field public final e:Log/a0$a;

.field public final f:Z

.field public final g:Log/v;

.field public final h:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public i:Landroid/widget/TextView;

.field public j:Landroid/view/View;


# direct methods
.method public constructor <init>(Log/a0$a;Log/v;Lpc/a;I)V
    .registers 8

    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_7

    :cond_6
    const/4 v0, 0x1

    :goto_7
    and-int/lit8 v1, p4, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    iget-object p2, p1, Log/a0$a;->l:Log/v;

    if-eqz p2, :cond_11

    goto :goto_12

    :cond_11
    move-object p2, v2

    :cond_12
    :goto_12
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_17

    move-object p3, v2

    :cond_17
    const/4 p4, 0x6

    invoke-direct {p0, p4}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/a;->e:Log/a0$a;

    iput-boolean v0, p0, Lsh/a;->f:Z

    iput-object p2, p0, Lsh/a;->g:Log/v;

    iput-object p3, p0, Lsh/a;->h:Lpc/a;

    return-void
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d0020

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 6

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    const v2, 0x7f0a018f

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v2, 0x8

    if-eqz v0, :cond_29

    iget-boolean v3, p0, Lsh/a;->f:Z

    if-nez v3, :cond_1d

    const/4 v3, 0x0

    goto :goto_1f

    :cond_1d
    const/16 v3, 0x8

    :goto_1f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lsh/a;->e:Log/a0$a;

    iget-object v3, v3, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_29
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, v1

    :goto_2f
    const v3, 0x7f0a018d

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Landroid/text/method/ScrollingMovementMethod;

    invoke-direct {v3}, Landroid/text/method/ScrollingMovementMethod;-><init>()V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    iput-object v0, p0, Lsh/a;->i:Landroid/widget/TextView;

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_51

    goto :goto_52

    :cond_51
    move-object v0, v1

    :goto_52
    const v3, 0x7f0a018c

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsh/a;->j:Landroid/view/View;

    if-nez v0, :cond_5e

    move-object v0, v1

    :cond_5e
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lsh/a;->j:Landroid/view/View;

    if-nez v0, :cond_66

    move-object v0, v1

    :cond_66
    new-instance v2, Loh/y3;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Loh/y3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Llh/r;

    const/4 v3, 0x5

    invoke-direct {v2, v3, p0, p1}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_7f

    move-object v1, p1

    :cond_7f
    invoke-virtual {v1}, Lsh/w4;->show()V

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0x7f0d0021

    return v0
.end method

.method public final o(Z)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lsh/a;->i:Landroid/widget/TextView;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    :cond_7
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v0, Lsh/a$a;

    invoke-direct {v0, v3, p0, p1}, Lsh/a$a;-><init>(Ljava/lang/ref/WeakReference;Lsh/a;Z)V

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-gtz p1, :cond_2c

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2c
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final p(Ljava/lang/String;)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lsh/a;->i:Landroid/widget/TextView;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    :cond_7
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v0, Lsh/a$b;

    invoke-direct {v0, v3, p0, p1}, Lsh/a$b;-><init>(Ljava/lang/ref/WeakReference;Lsh/a;Ljava/lang/String;)V

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-gtz p1, :cond_2c

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2c
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class sh.a.RunnableC0343a (sh.a$a)
.class public final Lsh/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/a;

.field public final synthetic c:Z


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/a;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/a$a;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/a$a;->b:Lsh/a;

    iput-boolean p3, p0, Lsh/a$a;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/a$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_c

    goto :goto_12

    :cond_c
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_13

    :goto_12
    return-void

    :cond_13
    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v1, :cond_2a

    sget-object v1, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Loh/h3;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Loh/h3;->r()V

    goto :goto_2a

    :catch_27
    move-exception v1

    goto/16 :goto_e2

    :cond_2a
    :goto_2a
    iget-object v1, p0, Lsh/a$a;->b:Lsh/a;

    iget-object v1, v1, Lsh/a;->i:Landroid/widget/TextView;

    if-nez v1, :cond_32

    move-object v2, v0

    goto :goto_33

    :cond_32
    move-object v2, v1

    :goto_33
    if-nez v1, :cond_36

    move-object v1, v0

    :cond_36
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Lvh/j1;->k(J)J

    move-result-wide v3

    sget-object v5, Lvh/j1;->m:Lvh/j1$c;

    invoke-virtual {v5}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/text/SimpleDateFormat;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    iget-boolean v5, p0, Lsh/a$a;->c:Z
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_66} :catch_27

    const-string v6, "\n"

    if-eqz v5, :cond_78

    :try_start_6a
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f1304bb

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_a2

    :cond_78
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f1304ba

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f13032b

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_a2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]  "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lsh/a$a;->b:Lsh/a;

    iget-object v1, v1, Lsh/a;->j:Landroid/view/View;

    if-nez v1, :cond_d3

    move-object v1, v0

    :cond_d3
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lsh/a$a;->b:Lsh/a;

    iget-object v1, v1, Lsh/a;->j:Landroid/view/View;

    if-nez v1, :cond_de

    move-object v1, v0

    :cond_de
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z
    :try_end_e1
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_e1} :catch_27

    return-void

    :goto_e2
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.a.b (sh.a$b)
.class public final Lsh/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/a;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/a;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/a$b;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/a$b;->b:Lsh/a;

    iput-object p3, p0, Lsh/a$b;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/a$b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_c

    goto :goto_12

    :cond_c
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_13

    :goto_12
    return-void

    :cond_13
    iget-object v1, p0, Lsh/a$b;->b:Lsh/a;

    iget-object v1, v1, Lsh/a;->i:Landroid/widget/TextView;

    if-nez v1, :cond_1b

    move-object v2, v0

    goto :goto_1c

    :cond_1b
    move-object v2, v1

    :goto_1c
    if-nez v1, :cond_1f

    move-object v1, v0

    :cond_1f
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    iget-object v3, p0, Lsh/a$b;->c:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3c} :catch_3d

    return-void

    :catch_3d
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
