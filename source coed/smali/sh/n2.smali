###### Class sh.n2 (sh.n2)
.class public final Lsh/n2;
.super Lsh/d;


# instance fields
.field public final e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/lang/Object;

.field public final g:Lsh/o3;

.field public h:I

.field public i:Landroid/view/LayoutInflater;

.field public j:Landroid/widget/LinearLayout;

.field public k:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Ljava/lang/Object;Lsh/o3;)V
    .registers 5

    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/n2;->e:Ljava/util/ArrayList;

    iput-object p2, p0, Lsh/n2;->f:Ljava/lang/Object;

    iput-object p3, p0, Lsh/n2;->g:Lsh/o3;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lsh/n2;->h:I

    return-void
.end method

.method public static q(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    const-string v0, ". "

    invoke-static {p1, v0}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_11

    :cond_f
    const-string p1, ""

    :goto_11
    instance-of v0, p0, Lng/e;

    if-eqz v0, :cond_1a

    check-cast p0, Lng/e;

    iget-object p0, p0, Lng/e;->c:Ljava/lang/String;

    goto :goto_25

    :cond_1a
    instance-of v0, p0, Lng/c;

    if-eqz v0, :cond_23

    check-cast p0, Lng/c;

    iget-object p0, p0, Lng/c;->b:Ljava/lang/String;

    goto :goto_25

    :cond_23
    const-string p0, "??"

    :goto_25
    invoke-static {p1, p0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d01af

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 6

    iget-object v0, p0, Lsh/n2;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_de

    iget v1, p0, Lsh/n2;->h:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_f

    goto/16 :goto_de

    :cond_f
    iget-object v1, p0, Lsh/n2;->f:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lsh/n2;->i:Landroid/view/LayoutInflater;

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    goto :goto_29

    :cond_28
    move-object p1, v0

    :goto_29
    const v2, 0x7f0a0ba3

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lsh/n2;->j:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_39

    goto :goto_3a

    :cond_39
    move-object p1, v0

    :goto_3a
    const v2, 0x7f0a0f50

    invoke-virtual {p1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-static {v1, v0}, Lsh/n2;->q(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_4f

    goto :goto_50

    :cond_4f
    move-object p1, v0

    :goto_50
    const v1, 0x7f0a0ba2

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lsh/n2;->k:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lsh/n2;->o()V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_63

    goto :goto_64

    :cond_63
    move-object p1, v0

    :goto_64
    const v1, 0x7f0a0372

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_79

    goto :goto_7a

    :cond_79
    move-object p1, v0

    :goto_7a
    const v1, 0x7f0a0371

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;

    const/4 v3, 0x5

    invoke-direct {v1, p0, v3}, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_8f

    goto :goto_90

    :cond_8f
    move-object p1, v0

    :goto_90
    const v1, 0x7f0a036e

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;

    const/4 v3, 0x4

    invoke-direct {v1, p0, v3}, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_a5

    goto :goto_a6

    :cond_a5
    move-object p1, v0

    :goto_a6
    const v1, 0x7f0a036f

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Loh/q2;

    const/4 v3, 0x1

    invoke-direct {v1, p0, v3}, Loh/q2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_bb

    goto :goto_bc

    :cond_bb
    move-object p1, v0

    :goto_bc
    const v1, 0x7f0a0370

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Loh/r2;

    invoke-direct {v1, p0, v2}, Loh/r2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lsh/m2;

    invoke-direct {v1, p0}, Lsh/m2;-><init>(Lsh/n2;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_db

    move-object v0, p1

    :cond_db
    invoke-virtual {v0}, Lsh/w4;->show()V

    :cond_de
    :goto_de
    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0x7f0d01b0

    return v0
.end method

.method public final o()V
    .registers 6

    iget-object v0, p0, Lsh/n2;->j:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lsh/n2;->k:Landroid/widget/LinearLayout;

    if-nez v0, :cond_e

    move-object v0, v1

    :cond_e
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget v0, p0, Lsh/n2;->h:I

    add-int/lit8 v0, v0, -0x3

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lsh/n2;->h:I

    :goto_1c
    if-ge v0, v2, :cond_2d

    iget-object v3, p0, Lsh/n2;->j:Landroid/widget/LinearLayout;

    if-nez v3, :cond_23

    move-object v3, v1

    :cond_23
    invoke-virtual {p0, v0}, Lsh/n2;->r(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    :cond_2d
    iget v0, p0, Lsh/n2;->h:I

    add-int/lit8 v2, v0, 0x3

    iget-object v3, p0, Lsh/n2;->e:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_3b
    if-ge v0, v2, :cond_4c

    iget-object v3, p0, Lsh/n2;->k:Landroid/widget/LinearLayout;

    if-nez v3, :cond_42

    move-object v3, v1

    :cond_42
    invoke-virtual {p0, v0}, Lsh/n2;->r(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_4c
    return-void
.end method

.method public final p()V
    .registers 3

    iget v0, p0, Lsh/n2;->h:I

    iget-object v1, p0, Lsh/n2;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_13

    iget v0, p0, Lsh/n2;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lsh/n2;->h:I

    invoke-virtual {p0}, Lsh/n2;->o()V

    :cond_13
    return-void
.end method

.method public final r(I)Landroid/view/View;
    .registers 6

    iget-object v0, p0, Lsh/n2;->i:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    iget-object v2, p0, Lsh/n2;->j:Landroid/widget/LinearLayout;

    if-nez v2, :cond_b

    goto :goto_c

    :cond_b
    move-object v1, v2

    :goto_c
    const/4 v2, 0x0

    const v3, 0x7f0d01ae

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a0f4f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v2, p0, Lsh/n2;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v2, p1}, Lsh/n2;->q(Ljava/lang/Object;Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

###### Class sh.m2 (sh.m2)
.class public final synthetic Lsh/m2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Lsh/n2;


# direct methods
.method public synthetic constructor <init>(Lsh/n2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/m2;->a:Lsh/n2;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 7

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_8

    goto :goto_2a

    :cond_8
    const/16 p1, 0x5c

    iget-object v0, p0, Lsh/m2;->a:Lsh/n2;

    const/4 v1, 0x5

    const/4 v2, 0x1

    if-eq p2, p1, :cond_61

    const/16 p1, 0x5d

    if-eq p2, p1, :cond_59

    const/16 p1, 0xa6

    if-eq p2, p1, :cond_61

    const/16 p1, 0xa7

    if-eq p2, p1, :cond_59

    const/16 p1, 0x112

    if-eq p2, p1, :cond_59

    const/16 p1, 0x113

    if-eq p2, p1, :cond_61

    packed-switch p2, :pswitch_data_72

    packed-switch p2, :pswitch_data_7e

    :goto_2a
    return p3

    :pswitch_2b
    iget p1, v0, Lsh/n2;->h:I

    iget-object p2, v0, Lsh/n2;->e:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_71

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, v0, Lsh/n2;->h:I

    invoke-virtual {v0}, Lsh/n2;->o()V

    return v2

    :pswitch_3f
    iget p1, v0, Lsh/n2;->h:I

    if-lez p1, :cond_71

    iput p3, v0, Lsh/n2;->h:I

    invoke-virtual {v0}, Lsh/n2;->o()V

    return v2

    :pswitch_49
    invoke-virtual {v0}, Lsh/n2;->p()V

    return v2

    :pswitch_4d
    iget p1, v0, Lsh/n2;->h:I

    if-lez p1, :cond_71

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lsh/n2;->h:I

    invoke-virtual {v0}, Lsh/n2;->o()V

    return v2

    :cond_59
    :goto_59
    :pswitch_59
    if-ge p3, v1, :cond_71

    invoke-virtual {v0}, Lsh/n2;->p()V

    add-int/lit8 p3, p3, 0x1

    goto :goto_59

    :cond_61
    :goto_61
    :pswitch_61
    if-ge p3, v1, :cond_71

    iget p1, v0, Lsh/n2;->h:I

    if-lez p1, :cond_6e

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lsh/n2;->h:I

    invoke-virtual {v0}, Lsh/n2;->o()V

    :cond_6e
    add-int/lit8 p3, p3, 0x1

    goto :goto_61

    :cond_71
    return v2

    :pswitch_data_72
    .packed-switch 0x13
        :pswitch_4d
        :pswitch_49
        :pswitch_3f
        :pswitch_2b
    .end packed-switch

    :pswitch_data_7e
    .packed-switch 0x57
        :pswitch_59
        :pswitch_61
        :pswitch_61
        :pswitch_59
    .end packed-switch
.end method
