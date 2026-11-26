###### Class sh.m4 (sh.m4)
.class public final Lsh/m4;
.super Lmh/a;


# instance fields
.field public final synthetic c:Landroidx/fragment/app/FragmentActivity;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Landroid/widget/TextView;Ljava/lang/String;Log/t;)V
    .registers 5

    iput-object p1, p0, Lsh/m4;->c:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Lsh/m4;->d:Landroid/widget/TextView;

    iput-object p3, p0, Lsh/m4;->e:Ljava/lang/String;

    const p1, 0x7f0d01d5

    invoke-direct {p0, p1, p4}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 16

    check-cast p1, Loh/p1$b;

    check-cast p2, Ljh/j;

    const-wide v0, 0x7c7400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x7c7600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "bdi"

    invoke-virtual {p2, v0}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_22

    iget-object v0, p2, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->p:Ljava/lang/String;

    :cond_22
    const/16 v1, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_50

    iget-object v4, p1, Loh/p1$b;->c:Landroid/widget/ImageView;

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v4, p1, Loh/p1$b;->c:Landroid/widget/ImageView;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v5

    new-instance v6, Lh3/g$a;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v6, v4}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Lh3/g$a;->b(Z)V

    invoke-virtual {v6}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v5, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_55

    :cond_50
    iget-object v0, p1, Loh/p1$b;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_55
    iget-object v0, p1, Loh/p1$b;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v4, p1, Loh/p1$b;->d:Landroid/widget/TextView;

    iget-object v5, p1, Loh/p1$b;->e:Landroid/view/View;

    invoke-virtual {p2}, Ljh/j;->f()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v6}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p2, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->k:I

    const/4 v6, 0x0

    if-lez v0, :cond_77

    const-string v7, "."

    invoke-static {v0, v7}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_78

    :cond_77
    move-object v0, v6

    :goto_78
    iget-object v7, p2, Ljh/j;->c:Lfg/c;

    iget-object v7, v7, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p2, Ljh/j;->c:Lfg/c;

    iget v8, v8, Lfg/c;->m:I

    if-lez v8, :cond_8f

    const-string v9, "["

    const-string v10, "]"

    invoke-static {v8, v9, v10}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_90

    :cond_8f
    move-object v8, v6

    :goto_90
    filled-new-array {v0, v7, v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v7

    const-wide v8, 0x7c7b00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x0

    const/16 v12, 0x3e

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    invoke-static {p2, v6, v0}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_b5

    const/4 v1, 0x0

    :cond_b5
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz v0, :cond_dc

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p2, Ljh/j;->c:Lfg/c;

    iget-wide v3, v2, Lfg/c;->h:J

    iget-wide v6, v2, Lfg/c;->g:J

    sub-long/2addr v3, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const/16 v4, 0x3e8

    int-to-long v6, v4

    div-long/2addr v2, v6

    long-to-float v2, v2

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v3

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_dc

    invoke-virtual {v5, v3}, Landroid/view/View;->setAlpha(F)V

    goto :goto_e4

    :cond_dc
    if-eqz v0, :cond_e4

    const v0, 0x3ecccccd    # 0.4f

    invoke-virtual {v5, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_e4
    :goto_e4
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Loh/c4;

    iget-object v2, p0, Lsh/m4;->c:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v1, v2, p2}, Loh/c4;-><init>(Landroidx/fragment/app/FragmentActivity;Ljh/j;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Lsh/k4;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p2, v3}, Lsh/k4;-><init>(Ljava/lang/Object;Ljava/lang/Comparable;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getOnFocusChangeListener()Landroid/view/View$OnFocusChangeListener;

    move-result-object p2

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v0, Lsh/l4;

    iget-object v1, p0, Lsh/m4;->d:Landroid/widget/TextView;

    iget-object v2, p0, Lsh/m4;->e:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p2}, Lsh/l4;-><init>(Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View$OnFocusChangeListener;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

###### Class sh.l4 (sh.l4)
.class public final synthetic Lsh/l4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic a:Landroid/widget/TextView;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/view/View$OnFocusChangeListener;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Landroid/view/View$OnFocusChangeListener;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/l4;->a:Landroid/widget/TextView;

    iput-object p2, p0, Lsh/l4;->b:Ljava/lang/String;

    iput-object p3, p0, Lsh/l4;->c:Landroid/view/View$OnFocusChangeListener;

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .registers 10

    if-eqz p2, :cond_4d

    iget-object v0, p0, Lsh/l4;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_48

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v3, :cond_2d

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-wide v5, 0x7c7d00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_31

    :cond_2d
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_31
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x7c8d00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_48
    iget-object v1, p0, Lsh/l4;->a:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4d
    iget-object v0, p0, Lsh/l4;->c:Landroid/view/View$OnFocusChangeListener;

    if-eqz v0, :cond_54

    invoke-interface {v0, p1, p2}, Landroid/view/View$OnFocusChangeListener;->onFocusChange(Landroid/view/View;Z)V

    :cond_54
    return-void
.end method
