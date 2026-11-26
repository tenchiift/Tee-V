###### Class oh.p3 (oh.p3)
.class public final Loh/p3;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/widget/FrameLayout;

.field public final d:Loh/q;

.field public final e:Lsh/d4;

.field public final f:Ljg/t;

.field public g:J

.field public h:J

.field public final i:Landroid/view/LayoutInflater;

.field public j:Lng/c;

.field public final k:Lcc/n;

.field public final l:Lcc/n;

.field public final m:Lcc/n;

.field public final n:Loh/p3$c;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;Landroid/widget/FrameLayout;Landroid/view/View;Lng/c;Loh/q;Lsh/d4;Ljg/t;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/p3;->a:Landroid/app/Activity;

    iput-object p3, p0, Loh/p3;->b:Landroid/widget/TextView;

    iput-object p4, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    iput-object p7, p0, Loh/p3;->d:Loh/q;

    iput-object p8, p0, Loh/p3;->e:Lsh/d4;

    iput-object p9, p0, Loh/p3;->f:Ljg/t;

    sget-object p4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p7

    sget-wide v0, Lag/g0;->a:J

    add-long/2addr p7, v0

    const/4 p4, 0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p9

    invoke-static {p9}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v0

    div-long/2addr p7, v0

    invoke-static {p9}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v0

    mul-long v0, v0, p7

    iput-wide v0, p0, Loh/p3;->g:J

    const/4 p7, 0x6

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    invoke-static {p7}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide p7

    add-long/2addr p7, v0

    iput-wide p7, p0, Loh/p3;->h:J

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p7

    iput-object p7, p0, Loh/p3;->i:Landroid/view/LayoutInflater;

    new-instance p7, Lah/r1;

    const/16 p8, 0xd

    invoke-direct {p7, p8}, Lah/r1;-><init>(I)V

    new-instance p8, Lcc/n;

    invoke-direct {p8, p7}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p8, p0, Loh/p3;->k:Lcc/n;

    new-instance p7, Lah/w;

    const/16 p8, 0xf

    invoke-direct {p7, p8}, Lah/w;-><init>(I)V

    new-instance p8, Lcc/n;

    invoke-direct {p8, p7}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p8, p0, Loh/p3;->l:Lcc/n;

    new-instance p7, Lah/u1;

    const/16 p8, 0x9

    invoke-direct {p7, p0, p8}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    new-instance p8, Lcc/n;

    invoke-direct {p8, p7}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p8, p0, Loh/p3;->m:Lcc/n;

    const p7, 0x7f0a12a2

    invoke-virtual {p5, p7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    new-instance p7, Lcom/google/android/material/datepicker/p;

    invoke-direct {p7, p0, p4}, Lcom/google/android/material/datepicker/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p5, p7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p5, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p5, p4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    invoke-virtual {p2, p5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    new-instance p5, Loh/p3$c;

    invoke-direct {p5, p0}, Loh/p3$c;-><init>(Loh/p3;)V

    iput-object p5, p0, Loh/p3;->n:Loh/p3$c;

    invoke-virtual {p2, p5}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    new-instance p2, Lsh/x;

    invoke-direct {p2, p1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance p1, Loh/m3;

    invoke-direct {p1, p6, p2, p0, p4}, Loh/m3;-><init>(Lng/c;Lsh/x;Loh/p3;Z)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    new-instance p1, Lcom/google/android/material/datepicker/q;

    invoke-direct {p1, p0, p4}, Lcom/google/android/material/datepicker/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p4}, Loh/p3;->a(IZ)V

    return-void
.end method


# virtual methods
.method public final a(IZ)V
    .registers 16

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    const-string v4, "dynamic"

    if-ge v3, v1, :cond_27

    iget-object v5, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_27
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_2c
    if-ge v3, v1, :cond_3c

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Landroid/view/View;

    iget-object v6, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_2c

    :cond_3c
    iget-wide v0, p0, Loh/p3;->g:J

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v0

    iput-wide v5, p0, Loh/p3;->g:J

    iget-wide v0, p0, Loh/p3;->h:J

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v0

    iput-wide v5, p0, Loh/p3;->h:J

    :goto_56
    const/4 p1, 0x7

    const/4 v0, 0x1

    const v1, 0x3f4ccccd    # 0.8f

    const/4 v3, -0x1

    if-ge v2, p1, :cond_fd

    new-instance p1, Landroid/view/View;

    iget-object v5, p0, Loh/p3;->a:Landroid/app/Activity;

    invoke-direct {p1, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v0, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Loh/p3;->k:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iget-object v6, p0, Loh/p3;->l:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    mul-int v6, v6, v2

    add-int/2addr v6, v3

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v3, p0, Loh/p3;->m:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    const v3, 0x3e4ccccd    # 0.2f

    invoke-virtual {p1, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v3, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v3, p1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/TextView;

    iget-object v3, p0, Loh/p3;->a:Landroid/app/Activity;

    invoke-direct {p1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v5, p0, Loh/p3;->k:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget-object v6, p0, Loh/p3;->l:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    mul-int v6, v6, v2

    add-int/2addr v6, v5

    add-int/lit8 v6, v6, 0xa

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextScaleX(F)V

    iget-wide v5, p0, Loh/p3;->g:J

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    add-long/2addr v7, v5

    sget-boolean v1, Lvh/j1;->a:Z

    invoke-static {v7, v8, v1}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_56

    :cond_fd
    iget-wide v5, p0, Loh/p3;->g:J

    iget-wide v7, p0, Loh/p3;->h:J

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    cmp-long p1, v5, v9

    if-gtz p1, :cond_16b

    cmp-long p1, v9, v7

    if-gtz p1, :cond_16b

    new-instance p1, Landroid/view/View;

    iget-object v2, p0, Loh/p3;->a:Landroid/app/Activity;

    invoke-direct {p1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, 0x3

    invoke-direct {v2, v5, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Loh/p3;->k:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    iget-wide v9, p0, Loh/p3;->g:J

    sub-long/2addr v7, v9

    iget-object v3, p0, Loh/p3;->l:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    mul-long v9, v9, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    div-long/2addr v9, v7

    add-long/2addr v9, v5

    long-to-int v0, v9

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object v0, p0, Loh/p3;->m:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Loh/p3;->c:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_16b
    sget-object p1, Ldc/u;->a:Ldc/u;

    iget-object v0, p0, Loh/p3;->n:Loh/p3$c;

    iput-object p1, v0, Loh/p3$c;->i:Ljava/util/List;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    if-nez p2, :cond_186

    new-instance p1, Lsh/x;

    iget-object p2, p0, Loh/p3;->a:Landroid/app/Activity;

    invoke-direct {p1, p2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance p2, Lah/b1;

    const/4 v0, 0x5

    invoke-direct {p2, v0, p0, p1}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p2}, Lag/g0;->d(Lpc/a;)V

    :cond_186
    return-void
.end method

###### Class oh.p3.a (oh.p3$a)
.class public final Loh/p3$a;
.super Landroidx/recyclerview/widget/RecyclerView$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$f<",
        "Loh/p3$b;",
        ">;"
    }
.end annotation


# instance fields
.field public final i:Landroid/app/Activity;

.field public j:J

.field public final k:Loh/q;

.field public final l:Lsh/d4;

.field public final m:Ljg/t;

.field public final n:Landroid/view/LayoutInflater;

.field public final o:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lng/h;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic p:Loh/p3;


# direct methods
.method public constructor <init>(Loh/p3;Landroid/app/Activity;JLoh/q;Lsh/d4;Ljg/t;Landroid/view/LayoutInflater;)V
    .registers 9

    iput-object p1, p0, Loh/p3$a;->p:Loh/p3;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$f;-><init>()V

    iput-object p2, p0, Loh/p3$a;->i:Landroid/app/Activity;

    iput-wide p3, p0, Loh/p3$a;->j:J

    iput-object p5, p0, Loh/p3$a;->k:Loh/q;

    iput-object p6, p0, Loh/p3$a;->l:Lsh/d4;

    iput-object p7, p0, Loh/p3$a;->m:Ljg/t;

    iput-object p8, p0, Loh/p3$a;->n:Landroid/view/LayoutInflater;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Loh/p3$a;->o:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .registers 2

    iget-object v0, p0, Loh/p3$a;->o:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p1

    check-cast v2, Loh/p3$b;

    iget-object v3, v0, Loh/p3$a;->p:Loh/p3;

    iget-object v4, v3, Loh/p3;->l:Lcc/n;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v7, v0, Loh/p3$a;->o:Ljava/util/ArrayList;

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/h;

    iget-object v8, v2, Loh/p3$b;->b:Landroid/view/View;

    iget-object v9, v2, Loh/p3$b;->d:Landroid/widget/TextView;

    iget-object v2, v2, Loh/p3$b;->c:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    check-cast v10, Landroidx/recyclerview/widget/RecyclerView$p;

    if-nez v1, :cond_4e

    iget-wide v11, v0, Loh/p3$a;->j:J

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v13

    cmp-long v15, v11, v13

    if-lez v15, :cond_4e

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v11

    iget-wide v13, v0, Loh/p3$a;->j:J

    sub-long/2addr v11, v13

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    mul-long v13, v13, v11

    invoke-static {v6}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    div-long/2addr v13, v11

    long-to-int v1, v13

    iput v1, v10, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    move-object v1, v6

    goto :goto_95

    :cond_4e
    if-nez v1, :cond_7c

    iget-wide v11, v0, Loh/p3$a;->j:J

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v13

    cmp-long v1, v11, v13

    if-gez v1, :cond_7c

    invoke-virtual {v7}, Lng/h;->p()J

    move-result-wide v11

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v13

    move-object v1, v6

    iget-wide v5, v0, Loh/p3$a;->j:J

    sub-long/2addr v13, v5

    add-long/2addr v13, v11

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    mul-long v5, v5, v13

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    div-long/2addr v5, v11

    long-to-int v6, v5

    iput v6, v10, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    goto :goto_95

    :cond_7c
    move-object v1, v6

    invoke-virtual {v7}, Lng/h;->p()J

    move-result-wide v5

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    mul-long v11, v11, v5

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    div-long/2addr v11, v5

    long-to-int v5, v11

    iput v5, v10, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    :goto_95
    invoke-virtual {v8, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v5

    sget-object v11, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    const/4 v13, 0x0

    cmp-long v14, v5, v11

    if-gez v14, :cond_c3

    iget-wide v5, v0, Loh/p3$a;->j:J

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v16, Lag/g0;->a:J

    add-long v14, v14, v16

    cmp-long v16, v5, v14

    if-gtz v16, :cond_c3

    cmp-long v5, v14, v11

    if-gtz v5, :cond_c3

    const/4 v5, 0x1

    goto :goto_c4

    :cond_c3
    const/4 v5, 0x0

    :goto_c4
    if-eqz v5, :cond_cc

    const-string v6, ""

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d3

    :cond_cc
    invoke-virtual {v7}, Lng/h;->k()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_d3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v11, v14

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v14

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v16

    cmp-long v6, v11, v16

    if-gtz v6, :cond_119

    cmp-long v6, v14, v11

    if-gtz v6, :cond_119

    invoke-virtual {v2, v13}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iget v9, v10, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v16, Lag/g0;->a:J

    add-long v14, v14, v16

    sub-long/2addr v10, v14

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    mul-long v14, v14, v10

    invoke-static {v1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v10

    div-long/2addr v14, v10

    long-to-int v1, v14

    sub-int/2addr v9, v1

    iput v9, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v2, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_11e

    :cond_119
    const/16 v1, 0x8

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_11e
    if-nez v5, :cond_130

    new-instance v1, Loh/n3;

    invoke-direct {v1, v7, v0, v3}, Loh/n3;-><init>(Lng/h;Loh/p3$a;Loh/p3;)V

    invoke-virtual {v8, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Loh/o3;

    invoke-direct {v1, v13, v7, v0}, Loh/o3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :cond_130
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 6

    new-instance p2, Loh/p3$b;

    const v0, 0x7f0d01c9

    const/4 v1, 0x0

    iget-object v2, p0, Loh/p3$a;->n:Landroid/view/LayoutInflater;

    invoke-virtual {v2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Loh/p3$b;-><init>(Landroid/view/View;)V

    return-object p2
.end method

###### Class oh.n3 (oh.n3)
.class public final synthetic Loh/n3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lng/h;

.field public final synthetic b:Loh/p3$a;

.field public final synthetic c:Loh/p3;


# direct methods
.method public synthetic constructor <init>(Lng/h;Loh/p3$a;Loh/p3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/n3;->a:Lng/h;

    iput-object p2, p0, Loh/n3;->b:Loh/p3$a;

    iput-object p3, p0, Loh/n3;->c:Loh/p3;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 14

    iget-object p1, p0, Loh/n3;->b:Loh/p3$a;

    iget-object v0, p1, Loh/p3$a;->i:Landroid/app/Activity;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v2, p0, Loh/n3;->a:Lng/h;

    iget-object v3, v2, Lng/h;->a:Ljava/lang/String;

    invoke-static {v1, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-nez v1, :cond_16

    return-void

    :cond_16
    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v3

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v5

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    iget-object v9, p0, Loh/n3;->c:Loh/p3;

    const/4 v10, 0x0

    cmp-long v11, v3, v7

    if-gtz v11, :cond_3e

    cmp-long v3, v7, v5

    if-gtz v3, :cond_3e

    iget-object p1, p1, Loh/p3$a;->k:Loh/q;

    iget-object v0, v9, Loh/p3;->j:Lng/c;

    if-nez v0, :cond_39

    goto :goto_3a

    :cond_39
    move-object v10, v0

    :goto_3a
    invoke-virtual {p1, v1, v10}, Loh/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_3e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    invoke-virtual {v2}, Lng/h;->v()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_7f

    iget-boolean v3, v1, Lng/e;->k:Z

    if-nez v3, :cond_5c

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f130193

    invoke-static {p1, v0, v10}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void

    :cond_5c
    invoke-virtual {v1}, Lng/e;->p()J

    move-result-wide v3

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_73

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f13018c

    invoke-static {p1, v0, v10}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void

    :cond_73
    iget-object p1, p1, Loh/p3$a;->l:Lsh/d4;

    iget-object v0, v9, Loh/p3;->j:Lng/c;

    if-nez v0, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object v10, v0

    :goto_7b
    invoke-virtual {p1, v2, v1, v10}, Lsh/d4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_7f
    iget-object p1, p1, Loh/p3$a;->m:Ljg/t;

    invoke-virtual {p1, v2}, Ljg/t;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class oh.p3.b (oh.p3$b)
.class public final Loh/p3$b;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Landroid/view/View;

.field public final c:Landroid/view/View;

.field public final d:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Loh/p3$b;->b:Landroid/view/View;

    const v0, 0x7f0a129a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Loh/p3$b;->c:Landroid/view/View;

    const v0, 0x7f0a129b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/p3$b;->d:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.p3.c (oh.p3$c)
.class public final Loh/p3$c;
.super Landroidx/recyclerview/widget/RecyclerView$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$f<",
        "Loh/p3$d;",
        ">;"
    }
.end annotation


# instance fields
.field public i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic j:Loh/p3;


# direct methods
.method public constructor <init>(Loh/p3;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Loh/p3$c;->j:Loh/p3;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$f;-><init>()V

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Loh/p3$c;->i:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final getItemCount()I
    .registers 2

    iget-object v0, p0, Loh/p3$c;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$d0;I)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    check-cast v5, Loh/p3$d;

    iget-object v1, v0, Loh/p3$c;->i:Ljava/util/List;

    move/from16 v2, p2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lng/e;

    iget-object v1, v5, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v3, v5, Loh/p3$d;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2e

    const/16 v4, 0xa

    invoke-static {v4, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2f

    :cond_2e
    const/4 v1, 0x0

    :goto_2f
    add-int/lit8 v4, v1, 0x1

    iget-object v1, v5, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v1, v5, Loh/p3$d;->b:Landroid/view/View;

    new-instance v6, Loh/q3;

    const/4 v7, 0x0

    iget-object v9, v0, Loh/p3$c;->j:Loh/p3;

    invoke-direct {v6, v7, v2, v9}, Loh/q3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v5, Loh/p3$d;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    iget-object v1, v5, Loh/p3$d;->d:Landroid/widget/TextView;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v5, Loh/p3$d;->f:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    iget-object v6, v9, Loh/p3;->a:Landroid/app/Activity;

    invoke-static {v1, v2, v6}, Lcom/google/android/gms/common/api/internal/n;->g(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Lng/e;Landroid/app/Activity;)V

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$f;

    move-result-object v1

    instance-of v6, v1, Loh/p3$a;

    if-eqz v6, :cond_67

    check-cast v1, Loh/p3$a;

    goto :goto_68

    :cond_67
    const/4 v1, 0x0

    :goto_68
    if-nez v1, :cond_82

    iget-object v10, v9, Loh/p3;->a:Landroid/app/Activity;

    iget-wide v11, v9, Loh/p3;->g:J

    iget-object v13, v9, Loh/p3;->d:Loh/q;

    iget-object v1, v9, Loh/p3;->i:Landroid/view/LayoutInflater;

    iget-object v14, v9, Loh/p3;->e:Lsh/d4;

    iget-object v15, v9, Loh/p3;->f:Ljg/t;

    new-instance v8, Loh/p3$a;

    move-object/from16 v16, v1

    invoke-direct/range {v8 .. v16}, Loh/p3$a;-><init>(Loh/p3;Landroid/app/Activity;JLoh/q;Lsh/d4;Ljg/t;Landroid/view/LayoutInflater;)V

    invoke-virtual {v3, v8}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$f;)V

    move-object v6, v8

    goto :goto_83

    :cond_82
    move-object v6, v1

    :goto_83
    iget-wide v7, v9, Loh/p3;->g:J

    iput-wide v7, v6, Loh/p3$a;->j:J

    iget-object v1, v6, Loh/p3$a;->o:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    sget-object v7, Lah/e2;->a:Lah/e2;

    new-instance v1, Loh/r3;

    move-object v3, v9

    invoke-direct/range {v1 .. v6}, Loh/r3;-><init>(Lng/e;Loh/p3;ILoh/p3$d;Loh/p3$a;)V

    invoke-static {v7, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 6

    new-instance p2, Loh/p3$d;

    iget-object v0, p0, Loh/p3$c;->j:Loh/p3;

    iget-object v0, v0, Loh/p3;->i:Landroid/view/LayoutInflater;

    const v1, 0x7f0d01c8

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Loh/p3$d;-><init>(Landroid/view/View;)V

    new-instance p1, Lstudio/scillarium/ottnavigator/ui/LinearHorLMNoScroll;

    invoke-direct {p1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    iget-object v0, p2, Loh/p3$d;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$o;)V

    return-object p2
.end method

###### Class oh.r3 (oh.r3)
.class public final synthetic Loh/r3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Loh/p3;

.field public final synthetic c:I

.field public final synthetic d:Loh/p3$d;

.field public final synthetic e:Loh/p3$a;


# direct methods
.method public synthetic constructor <init>(Lng/e;Loh/p3;ILoh/p3$d;Loh/p3$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/r3;->a:Lng/e;

    iput-object p2, p0, Loh/r3;->b:Loh/p3;

    iput p3, p0, Loh/r3;->c:I

    iput-object p4, p0, Loh/r3;->d:Loh/p3$d;

    iput-object p5, p0, Loh/r3;->e:Loh/p3$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Loh/r3;->b:Loh/p3;

    iget-wide v1, v0, Loh/p3;->g:J

    iget-wide v3, v0, Loh/p3;->h:J

    iget-object v0, p0, Loh/r3;->a:Lng/e;

    invoke-static {v0, v1, v2, v3, v4}, Luh/h;->a(Lng/e;JJ)Ljava/util/List;

    move-result-object v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Loh/s3;

    iget v4, p0, Loh/r3;->c:I

    iget-object v5, p0, Loh/r3;->d:Loh/p3$d;

    iget-object v6, p0, Loh/r3;->e:Loh/p3$a;

    invoke-direct {v3, v4, v5, v6, v0}, Loh/s3;-><init>(ILoh/p3$d;Loh/p3$a;Ljava/util/List;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_34

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3f

    :cond_34
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.p3.d (oh.p3$d)
.class public final Loh/p3$d;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final b:Landroid/view/View;

.field public final c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroidx/recyclerview/widget/RecyclerView;

.field public final f:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a129e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Loh/p3$d;->b:Landroid/view/View;

    const v0, 0x7f0a129c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Loh/p3$d;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a129f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Loh/p3$d;->d:Landroid/widget/TextView;

    const v0, 0x7f0a129d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Loh/p3$d;->e:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f0a0ab7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    iput-object p1, p0, Loh/p3$d;->f:Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    invoke-static {p1}, Lcom/google/android/gms/common/api/internal/n;->e(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;)V

    return-void
.end method

###### Class oh.p3.e (oh.p3$e)
.class public final Loh/p3$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Loh/p3;

.field public final synthetic c:Ljava/util/List;


# direct methods
.method public constructor <init>(Lsh/x;Loh/p3;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/p3$e;->a:Lsh/x;

    iput-object p2, p0, Loh/p3$e;->b:Loh/p3;

    iput-object p3, p0, Loh/p3$e;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/p3$e;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    iget-object v0, p0, Loh/p3$e;->b:Loh/p3;

    iget-object v1, p0, Loh/p3$e;->c:Ljava/util/List;

    iget-object v0, v0, Loh/p3;->n:Loh/p3$c;

    iput-object v1, v0, Loh/p3$c;->i:Ljava/util/List;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
