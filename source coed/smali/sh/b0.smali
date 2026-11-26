###### Class sh.b0 (sh.b0)
.class public final Lsh/b0;
.super Ljava/lang/Object;


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:I

.field public c:I

.field public d:I

.field public e:Landroid/widget/TextView;

.field public f:Landroid/widget/TextView;

.field public g:Landroid/widget/TextView;

.field public h:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lkg/f3;->a:Lcg/z;

    sget-object v0, Lkg/f3;->h0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    iput v0, p0, Lsh/b0;->c:I

    sget-object v0, Lkg/f3;->i0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    iput v0, p0, Lsh/b0;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 9
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    iget-object v0, p0, Lsh/b0;->e:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    sget-object v2, Lvh/n;->a:Lag/x;

    iget v2, p0, Lsh/b0;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v2, v2

    invoke-static {v2, v3}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\u2013 "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2190"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/b0;->g:Landroid/widget/TextView;

    if-nez v0, :cond_37

    move-object v0, v1

    :cond_37
    iget v2, p0, Lsh/b0;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    mul-double v2, v2, v4

    double-to-long v2, v2

    invoke-static {v2, v3}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "+ "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/b0;->f:Landroid/widget/TextView;

    if-nez v0, :cond_63

    move-object v0, v1

    :cond_63
    iget v2, p0, Lsh/b0;->d:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    mul-double v2, v2, v4

    double-to-long v2, v2

    invoke-static {v2, v3}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2193"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/b0;->h:Landroid/widget/TextView;

    if-nez v0, :cond_8d

    goto :goto_8e

    :cond_8d
    move-object v1, v0

    :goto_8e
    iget v0, p0, Lsh/b0;->d:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    mul-double v2, v2, v4

    double-to-long v2, v2

    invoke-static {v2, v3}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2191"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final b(Landroid/app/Activity;Lpc/l;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/l<",
            "-",
            "Ljava/lang/Integer;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Landroidx/appcompat/app/w;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    sget-object v1, Lkg/g3;->d4:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    const/4 v3, 0x2

    if-eqz v1, :cond_19

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {v1, v3}, Landroid/view/Window;->clearFlags(I)V

    :cond_19
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    const v1, 0x7f0d0114

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->setContentView(I)V

    const v1, 0x7f0a0c6d

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/b0;->e:Landroid/widget/TextView;

    const v1, 0x7f0a0c6e

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/b0;->f:Landroid/widget/TextView;

    const v1, 0x7f0a0e91

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/b0;->g:Landroid/widget/TextView;

    const v1, 0x7f0a0e92

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/b0;->h:Landroid/widget/TextView;

    const v1, 0x7f0a1131

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lsh/b0;->a:Landroid/widget/TextView;

    const v1, 0x7f0a0d95

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0}, Lsh/b0;->a()V

    invoke-virtual {p0}, Lsh/b0;->d()V

    iget-object v4, p0, Lsh/b0;->e:Landroid/widget/TextView;

    const/4 v5, 0x0

    if-nez v4, :cond_6f

    move-object v4, v5

    :cond_6f
    new-instance v6, Loh/s1;

    invoke-direct {v6, p0, v3}, Loh/s1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, p0, Lsh/b0;->f:Landroid/widget/TextView;

    if-nez v3, :cond_7c

    move-object v3, v5

    :cond_7c
    new-instance v4, Lcom/applovin/impl/dc;

    invoke-direct {v4, p0, v2}, Lcom/applovin/impl/dc;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lsh/b0;->g:Landroid/widget/TextView;

    if-nez v2, :cond_89

    move-object v2, v5

    :cond_89
    new-instance v3, Ljg/f1;

    const/4 v4, 0x3

    invoke-direct {v3, p0, v4}, Ljg/f1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, p0, Lsh/b0;->h:Landroid/widget/TextView;

    if-nez v2, :cond_97

    goto :goto_98

    :cond_97
    move-object v5, v2

    :goto_98
    new-instance v2, Lcom/google/android/material/datepicker/o;

    invoke-direct {v2, p0, v4}, Lcom/google/android/material/datepicker/o;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lsh/y;

    invoke-direct {v2, p0, p2, v0}, Lsh/y;-><init>(Lsh/b0;Lpc/l;Landroidx/appcompat/app/w;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Lsh/z;

    invoke-direct {p2, p0, p1}, Lsh/z;-><init>(Lsh/b0;Landroid/app/Activity;)V

    invoke-virtual {v1, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance p2, Lsh/a0;

    invoke-direct {p2, p0, p1}, Lsh/a0;-><init>(Lsh/b0;Landroid/app/Activity;)V

    invoke-virtual {v1, p2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    new-instance p2, Lah/r2;

    const/16 v1, 0xf

    invoke-direct {p2, v0, v1}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    invoke-static {p2}, Lvh/e;->b(Lpc/a;)V

    sget-object p2, Lkg/f3;->O:Lcg/z;

    invoke-virtual {p2}, Lcg/z;->a()Z

    move-result p2

    if-nez p2, :cond_f6

    sget-boolean p2, Lvh/m1;->a:Z

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v0, 0x7f1302c8

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_f6
    return-void
.end method

.method public final c(Landroid/app/Activity;)V
    .registers 31

    move-object/from16 v0, p0

    new-instance v1, Lkg/z0;

    new-instance v3, Log/p;

    const/16 v2, 0x8

    invoke-direct {v3, v2}, Log/p;-><init>(I)V

    new-instance v4, Lkg/z0;

    new-instance v6, Log/y;

    const/4 v2, 0x4

    invoke-direct {v6, v2}, Log/y;-><init>(I)V

    sget-object v13, Lkg/f3;->h0:Lcg/z;

    new-instance v14, Lkg/b2;

    const/16 v2, 0x1c

    invoke-direct {v14, v2}, Lkg/b2;-><init>(I)V

    new-instance v2, Lch/h;

    const/4 v5, 0x5

    invoke-direct {v2, v0, v5}, Lch/h;-><init>(Ljava/lang/Object;I)V

    const/16 v26, 0x0

    const v27, 0x7fbcfd

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v19, v2

    invoke-direct/range {v4 .. v27}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v5, Lkg/z0;

    new-instance v7, Log/w;

    const/4 v2, 0x2

    invoke-direct {v7, v2}, Log/w;-><init>(I)V

    sget-object v14, Lkg/f3;->i0:Lcg/z;

    new-instance v15, Lkg/j2;

    const/16 v6, 0x1b

    invoke-direct {v15, v6}, Lkg/j2;-><init>(I)V

    new-instance v6, Lah/r4;

    const/4 v8, 0x7

    invoke-direct {v6, v0, v8}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    const/16 v27, 0x0

    const v28, 0x7fbcfd

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-direct/range {v5 .. v28}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-array v2, v2, [Lkg/z0;

    aput-object v4, v2, v6

    const/4 v4, 0x1

    aput-object v5, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    const/16 v23, 0x0

    const v24, 0x7fdffd

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v14, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v1 .. v24}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v2, 0x0

    move-object/from16 v3, p1

    invoke-virtual {v1, v3, v2}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    return-void
.end method

.method public final d()V
    .registers 6

    iget-object v0, p0, Lsh/b0;->a:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    sget-object v1, Lvh/n;->a:Lag/x;

    iget v1, p0, Lsh/b0;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    invoke-static {v1, v2}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class sh.a0 (sh.a0)
.class public final synthetic Lsh/a0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Lsh/b0;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lsh/b0;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/a0;->a:Lsh/b0;

    iput-object p2, p0, Lsh/a0;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 6

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_8

    goto :goto_32

    :cond_8
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isTracking()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_32

    :cond_f
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    iget-object v1, p0, Lsh/a0;->a:Lsh/b0;

    if-lez p1, :cond_2f

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ne p1, v0, :cond_32

    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_32

    iget-object p1, p0, Lsh/a0;->b:Landroid/app/Activity;

    invoke-virtual {v1, p1}, Lsh/b0;->c(Landroid/app/Activity;)V

    return v0

    :cond_2f
    packed-switch p2, :pswitch_data_60

    :cond_32
    :goto_32
    const/4 p1, 0x0

    return p1

    :pswitch_34
    iget p1, v1, Lsh/b0;->b:I

    iget p2, v1, Lsh/b0;->c:I

    add-int/2addr p1, p2

    iput p1, v1, Lsh/b0;->b:I

    invoke-virtual {v1}, Lsh/b0;->d()V

    return v0

    :pswitch_3f
    iget p1, v1, Lsh/b0;->b:I

    iget p2, v1, Lsh/b0;->c:I

    sub-int/2addr p1, p2

    iput p1, v1, Lsh/b0;->b:I

    invoke-virtual {v1}, Lsh/b0;->d()V

    return v0

    :pswitch_4a
    iget p1, v1, Lsh/b0;->b:I

    iget p2, v1, Lsh/b0;->d:I

    sub-int/2addr p1, p2

    iput p1, v1, Lsh/b0;->b:I

    invoke-virtual {v1}, Lsh/b0;->d()V

    return v0

    :pswitch_55
    iget p1, v1, Lsh/b0;->b:I

    iget p2, v1, Lsh/b0;->d:I

    add-int/2addr p1, p2

    iput p1, v1, Lsh/b0;->b:I

    invoke-virtual {v1}, Lsh/b0;->d()V

    return v0

    :pswitch_data_60
    .packed-switch 0x13
        :pswitch_55
        :pswitch_4a
        :pswitch_3f
        :pswitch_34
    .end packed-switch
.end method

###### Class sh.y (sh.y)
.class public final synthetic Lsh/y;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/b0;

.field public final synthetic b:Lpc/l;

.field public final synthetic c:Landroidx/appcompat/app/w;


# direct methods
.method public synthetic constructor <init>(Lsh/b0;Lpc/l;Landroidx/appcompat/app/w;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/y;->a:Lsh/b0;

    iput-object p2, p0, Lsh/y;->b:Lpc/l;

    iput-object p3, p0, Lsh/y;->c:Landroidx/appcompat/app/w;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lsh/y;->a:Lsh/b0;

    iget p1, p1, Lsh/b0;->b:I

    if-eqz p1, :cond_f

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lsh/y;->b:Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    iget-object p1, p0, Lsh/y;->c:Landroidx/appcompat/app/w;

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void
.end method

###### Class sh.z (sh.z)
.class public final synthetic Lsh/z;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lsh/b0;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lsh/b0;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/z;->a:Lsh/b0;

    iput-object p2, p0, Lsh/z;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 3

    iget-object p1, p0, Lsh/z;->a:Lsh/b0;

    iget-object v0, p0, Lsh/z;->b:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lsh/b0;->c(Landroid/app/Activity;)V

    const/4 p1, 0x1

    return p1
.end method
