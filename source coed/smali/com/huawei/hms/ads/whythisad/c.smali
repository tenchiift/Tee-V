###### Class com.huawei.hms.ads.whythisad.c (com.huawei.hms.ads.whythisad.c)
.class public Lcom/huawei/hms/ads/whythisad/c;
.super Ljava/lang/Object;


# instance fields
.field Code:Landroid/widget/LinearLayout;

.field private I:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

.field private Z:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;Landroid/widget/LinearLayout;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/c;->Z:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/hms/ads/whythisad/c;->I:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    iput-object p3, p0, Lcom/huawei/hms/ads/whythisad/c;->Code:Landroid/widget/LinearLayout;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/whythisad/c;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/whythisad/c;->I:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    return-object p0
.end method


# virtual methods
.method public Code(Ljava/util/List;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/whythisad/d;",
            ">;Z)V"
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ScrollAdapter"

    const-string v3, "setData and isHorizontal = %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/whythisad/c;->Code:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Lcom/huawei/hms/ads/whythisad/c;->Z:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    :goto_1c
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_dc

    iget-object v3, p0, Lcom/huawei/hms/ads/whythisad/c;->Z:Landroid/content/Context;

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_choices_item:I

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    sget v4, Lcom/huawei/hms/ads/nativead/R$id;->scroll_view_text_view:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-nez p2, :cond_49

    new-instance v5, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xd

    invoke-virtual {v5, v6}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_49
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {v5}, Lcom/huawei/hms/ads/whythisad/d;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {v5}, Lcom/huawei/hms/ads/whythisad/d;->V()Lcom/huawei/hms/ads/whythisad/a;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {v5}, Lcom/huawei/hms/ads/whythisad/d;->V()Lcom/huawei/hms/ads/whythisad/a;

    move-result-object v5

    sget-object v6, Lcom/huawei/hms/ads/whythisad/a;->Code:Lcom/huawei/hms/ads/whythisad/a;

    if-ne v5, v6, :cond_80

    sget v5, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_choices_feedback_focus:I

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    sget v5, Lcom/huawei/hms/ads/nativead/R$color;->hiad_whythisad_btn_hide_text_color:I

    :goto_78
    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_cb

    :cond_80
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {v5}, Lcom/huawei/hms/ads/whythisad/d;->V()Lcom/huawei/hms/ads/whythisad/a;

    move-result-object v5

    sget-object v6, Lcom/huawei/hms/ads/whythisad/a;->V:Lcom/huawei/hms/ads/whythisad/a;

    if-ne v5, v6, :cond_96

    sget v5, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_choices_feedback_normal:I

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    sget v5, Lcom/huawei/hms/ads/nativead/R$color;->hiad_whythisad_btn_why_text_color:I

    goto :goto_78

    :cond_96
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {v5}, Lcom/huawei/hms/ads/whythisad/d;->V()Lcom/huawei/hms/ads/whythisad/a;

    move-result-object v5

    sget-object v6, Lcom/huawei/hms/ads/whythisad/a;->Z:Lcom/huawei/hms/ads/whythisad/a;

    if-ne v5, v6, :cond_ac

    sget v5, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_choices_feedback_normal:I

    :goto_a6
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundResource(I)V

    sget v5, Lcom/huawei/hms/ads/nativead/R$color;->hiad_whythisad_btn_fb_text_color:I

    goto :goto_78

    :cond_ac
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/hms/ads/whythisad/d;

    invoke-virtual {v5}, Lcom/huawei/hms/ads/whythisad/d;->V()Lcom/huawei/hms/ads/whythisad/a;

    move-result-object v5

    sget-object v6, Lcom/huawei/hms/ads/whythisad/a;->I:Lcom/huawei/hms/ads/whythisad/a;

    if-ne v5, v6, :cond_bd

    sget v5, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_choices_feedback_special:I

    goto :goto_a6

    :cond_bd
    sget v5, Lcom/huawei/hms/ads/nativead/R$color;->hiad_whythisad_btn_fb_text_color:I

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v5, "SDK-banner do-nothing settings."

    invoke-static {v0, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :goto_cb
    new-instance v5, Lcom/huawei/hms/ads/whythisad/c$1;

    invoke-direct {v5, p0}, Lcom/huawei/hms/ads/whythisad/c$1;-><init>(Lcom/huawei/hms/ads/whythisad/c;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lcom/huawei/hms/ads/whythisad/c;->Code:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1c

    :cond_dc
    return-void
.end method

###### Class com.huawei.hms.ads.whythisad.c.AnonymousClass1 (com.huawei.hms.ads.whythisad.c$1)
.class Lcom/huawei/hms/ads/whythisad/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/whythisad/c;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/whythisad/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/whythisad/c$1;->Code:Lcom/huawei/hms/ads/whythisad/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/whythisad/a;->Code:Lcom/huawei/hms/ads/whythisad/a;

    const-string v2, "ScrollAdapter"

    if-ne v0, v1, :cond_19

    const-string p1, "SDK-banner tag is HIDE_AD"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/c$1;->Code:Lcom/huawei/hms/ads/whythisad/c;

    invoke-static {p1}, Lcom/huawei/hms/ads/whythisad/c;->Code(Lcom/huawei/hms/ads/whythisad/c;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->B()V

    return-void

    :cond_19
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/whythisad/a;->V:Lcom/huawei/hms/ads/whythisad/a;

    if-ne v0, v1, :cond_2b

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/c$1;->Code:Lcom/huawei/hms/ads/whythisad/c;

    invoke-static {p1}, Lcom/huawei/hms/ads/whythisad/c;->Code(Lcom/huawei/hms/ads/whythisad/c;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->I()V

    return-void

    :cond_2b
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/whythisad/a;->Z:Lcom/huawei/hms/ads/whythisad/a;

    if-ne v0, v1, :cond_47

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/whythisad/c$1;->Code:Lcom/huawei/hms/ads/whythisad/c;

    invoke-static {v0}, Lcom/huawei/hms/ads/whythisad/c;->Code(Lcom/huawei/hms/ads/whythisad/c;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code(Ljava/lang/String;)V

    return-void

    :cond_47
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lcom/huawei/hms/ads/whythisad/a;->I:Lcom/huawei/hms/ads/whythisad/a;

    if-ne p1, v0, :cond_5b

    iget-object p1, p0, Lcom/huawei/hms/ads/whythisad/c$1;->Code:Lcom/huawei/hms/ads/whythisad/c;

    invoke-static {p1}, Lcom/huawei/hms/ads/whythisad/c;->Code(Lcom/huawei/hms/ads/whythisad/c;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code(Ljava/lang/String;)V

    return-void

    :cond_5b
    const-string p1, "sdk onclick do-nothing"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
