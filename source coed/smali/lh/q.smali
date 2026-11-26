###### Class lh.q (lh.q)
.class public final Llh/q;
.super Ljava/lang/Object;


# static fields
.field public static a:Z

.field public static b:Ljava/lang/Float;

.field public static c:Ljava/lang/Float;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Landroid/widget/FrameLayout;Landroid/app/Activity;)V
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    const-string v4, "MBRN"

    const/4 v5, 0x0

    if-eqz v2, :cond_2c

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_24

    goto :goto_2d

    :cond_24
    move v1, v2

    goto :goto_2

    :cond_26
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_2c
    move-object v1, v5

    :goto_2d
    const/4 v2, -0x1

    if-nez v1, :cond_46

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, 0x40ffbb88

    invoke-virtual {v1, v6}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_46
    const/4 v4, 0x0

    :goto_47
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v4, v6, :cond_4f

    const/4 v6, 0x1

    goto :goto_50

    :cond_4f
    const/4 v6, 0x0

    :goto_50
    const-string v7, "MBRN2"

    if-eqz v6, :cond_6f

    add-int/lit8 v6, v4, 0x1

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_69

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_67

    goto :goto_70

    :cond_67
    move v4, v6

    goto :goto_47

    :cond_69
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_6f
    move-object v4, v5

    :goto_70
    if-nez v4, :cond_ad

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v6}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string p0, "grain2"

    invoke-static {p0}, Lvh/f1;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v2

    new-instance v6, Lh3/g$a;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object p0, v6, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v6, v4}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v6, v3}, Lh3/g$a;->b(Z)V

    invoke-virtual {v6}, Lh3/g$a;->a()Lh3/g;

    move-result-object p0

    invoke-interface {v2, p0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    :cond_ad
    sget-boolean p0, Llh/q;->a:Z

    if-eqz p0, :cond_cd

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    instance-of p0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz p0, :cond_ea

    check-cast p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p0, :cond_c2

    move-object v5, p0

    :cond_c2
    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getCurrent_time_overlay()Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x3e7cfcfd

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void

    :cond_cd
    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, p0}, Landroid/view/View;->setVisibility(I)V

    instance-of p0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz p0, :cond_ea

    check-cast p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p0, :cond_e0

    move-object v5, p0

    :cond_e0
    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getCurrent_time_overlay()Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x3f333333    # 0.7f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_ea
    return-void
.end method

.method public static b(Landroid/app/Activity;Landroid/widget/FrameLayout;F)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_a

    const/4 v2, 0x1

    goto :goto_b

    :cond_a
    const/4 v2, 0x0

    :goto_b
    const-string v3, "MBR"

    if-eqz v2, :cond_2a

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_24

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    goto :goto_2b

    :cond_22
    move v1, v2

    goto :goto_2

    :cond_24
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_2a
    const/4 v1, 0x0

    :goto_2b
    if-nez v1, :cond_43

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x1000000

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_43
    invoke-virtual {v1, p2}, Landroid/view/View;->setAlpha(F)V

    sget-boolean p2, Llh/q;->a:Z

    if-eqz p2, :cond_4d

    invoke-static {p1, p0}, Llh/q;->a(Landroid/widget/FrameLayout;Landroid/app/Activity;)V

    :cond_4d
    return-void
.end method

.method public static c(Landroid/app/Activity;Landroid/widget/FrameLayout;I)V
    .registers 4

    int-to-float p2, p2

    const/16 v0, 0xff

    int-to-float v0, v0

    div-float/2addr p2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    sput-object p2, Llh/q;->b:Ljava/lang/Float;

    invoke-static {p0, p1, v0}, Llh/q;->b(Landroid/app/Activity;Landroid/widget/FrameLayout;F)V

    return-void
.end method

.method public static d(Landroid/app/Activity;Landroid/widget/FrameLayout;Lpc/a;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1302d1

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    invoke-direct {v3, v4, v2, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/16 v21, 0x0

    const/4 v4, 0x0

    :goto_1c
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_3f

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_39

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    const-string v7, "MBR"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_37

    goto :goto_40

    :cond_37
    move v4, v5

    goto :goto_1c

    :cond_39
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_3f
    const/4 v4, 0x0

    :goto_40
    const/16 v5, 0xff

    if-nez v4, :cond_47

    const/16 v4, 0xff

    goto :goto_5b

    :cond_47
    sget-object v6, Llh/q;->b:Ljava/lang/Float;

    if-eqz v6, :cond_50

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v4

    goto :goto_54

    :cond_50
    invoke-virtual {v4}, Landroid/view/View;->getAlpha()F

    move-result v4

    :goto_54
    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v4

    int-to-float v4, v5

    mul-float v6, v6, v4

    float-to-int v4, v6

    :goto_5b
    const/16 v6, 0xf

    div-int/2addr v4, v6

    mul-int/lit8 v4, v4, 0xf

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f13039d

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    sget-boolean v15, Llh/q;->a:Z

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    new-instance v8, Lah/z0;

    const/4 v9, 0x3

    invoke-direct {v8, v9, v0, v1}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xf3ee

    const/16 v9, 0xff

    const/4 v5, 0x0

    const/16 v10, 0xf

    const/4 v6, 0x0

    move v11, v4

    move-object v4, v7

    const/4 v7, 0x0

    move-object/from16 v19, v8

    const/4 v8, 0x1

    const/16 v12, 0xff

    const/4 v9, 0x0

    const/16 v13, 0xf

    const/4 v10, 0x0

    move/from16 v16, v11

    const/4 v11, 0x0

    const/16 v17, 0xff

    const/4 v12, 0x0

    const/16 v18, 0xf

    const/4 v13, 0x0

    move/from16 v22, v16

    const/16 v16, 0x0

    const/16 v23, 0xff

    const/16 v17, 0x0

    const/16 v24, 0xf

    const/16 v18, 0x0

    move/from16 v0, v22

    const/16 v1, 0xff

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/16 v4, 0x14

    invoke-static {v1, v4}, Luc/j;->s(II)Luc/d;

    move-result-object v4

    const/16 v13, 0xf

    invoke-static {v4, v13}, Luc/j;->u(Luc/d;I)Luc/d;

    move-result-object v4

    invoke-virtual {v4}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_ba
    move-object/from16 v4, v22

    check-cast v4, Luc/e;

    iget-boolean v4, v4, Luc/e;->c:Z

    if-eqz v4, :cond_108

    move-object/from16 v4, v22

    check-cast v4, Luc/e;

    invoke-virtual {v4}, Luc/e;->nextInt()I

    move-result v4

    mul-int/lit8 v5, v4, 0x64

    div-int/2addr v5, v1

    const-string v6, "%"

    invoke-static {v5, v6}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    if-ne v4, v0, :cond_d8

    const/4 v7, 0x1

    goto :goto_d9

    :cond_d8
    const/4 v7, 0x0

    :goto_d9
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    if-ne v4, v0, :cond_e1

    const/4 v15, 0x1

    goto :goto_e2

    :cond_e1
    const/4 v15, 0x0

    :goto_e2
    new-instance v6, Llh/p;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-direct {v6, v7, v8, v4, v2}, Llh/p;-><init>(Landroid/app/Activity;Landroid/widget/FrameLayout;ILpc/a;)V

    const v20, 0xf3fe

    move-object v4, v5

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v1, p0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/16 v1, 0xff

    goto :goto_ba

    :cond_108
    move-object/from16 v1, p0

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class lh.p (lh.p)
.class public final synthetic Llh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Landroid/widget/FrameLayout;

.field public final synthetic c:I

.field public final synthetic d:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/widget/FrameLayout;ILpc/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/p;->a:Landroid/app/Activity;

    iput-object p2, p0, Llh/p;->b:Landroid/widget/FrameLayout;

    iput p3, p0, Llh/p;->c:I

    iput-object p4, p0, Llh/p;->d:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Llh/p;->a:Landroid/app/Activity;

    iget-object v1, p0, Llh/p;->b:Landroid/widget/FrameLayout;

    iget v2, p0, Llh/p;->c:I

    invoke-static {v0, v1, v2}, Llh/q;->c(Landroid/app/Activity;Landroid/widget/FrameLayout;I)V

    iget-object v2, p0, Llh/p;->d:Lpc/a;

    invoke-static {v0, v1, v2}, Llh/q;->d(Landroid/app/Activity;Landroid/widget/FrameLayout;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
