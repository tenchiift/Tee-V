###### Class com.huawei.hms.ads.template.downloadbuttonstyle.e (com.huawei.hms.ads.template.downloadbuttonstyle.e)
.class public Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;
.super Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;


# instance fields
.field private Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/AppDownloadButton;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    iput-object p3, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    return-void
.end method

.method private Code(I)Z
    .registers 3

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public Code()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Code(I)Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->f(Landroid/content/Context;)Z

    move-result v1

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v3, v4, v2

    const-string v2, "RemoteButtonStyle"

    const-string v3, "emui9DarkMode %s, isNight %s"

    invoke-static {v2, v3, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_34
    if-nez v0, :cond_48

    if-eqz v1, :cond_39

    goto :goto_48

    :cond_39
    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e$b;

    iget-object v2, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-direct {v1, v2, v3}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e$b;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V

    :goto_44
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/views/a;)V

    return-void

    :cond_48
    :goto_48
    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e$a;

    iget-object v2, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-direct {v1, v2, v3}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e$a;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V

    goto :goto_44
.end method

.method public Code(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->h()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setMinWidth(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->l()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->n()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->m()I

    move-result v3

    iget-object v4, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v4}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->o()I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setPaddingRelative(IIII)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->f()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setResetWidth(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->e()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setFixedWidth(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setFontFamily(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setTextSize(F)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->V()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setTextColor(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->Code()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_89

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code:Landroid/content/Context;

    sget v1, Lcom/huawei/hms/ads/nativead/R$string;->hiad_detail:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_89
    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public V(Landroid/content/Context;)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->h()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setMinWidth(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->l()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->n()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->m()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->o()I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setPaddingRelative(IIII)V

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setMaxWidth(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->k()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setFontFamily(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;->Z:Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setTextSize(F)V

    iget-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    const v0, 0x8

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setVisibility(I)V

    return-void
.end method

###### Class com.huawei.hms.ads.template.downloadbuttonstyle.e.a (com.huawei.hms.ads.template.downloadbuttonstyle.e$a)
.class public Lcom/huawei/hms/ads/template/downloadbuttonstyle/e$a;
.super Lcom/huawei/openalliance/ad/views/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/c;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->F()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->D()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->L()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->b()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->c()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->d()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_68

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_cancel_btn_dark:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_6c

    :cond_68
    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->d()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_6c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->B:Landroid/graphics/drawable/Drawable;

    return-void
.end method

###### Class com.huawei.hms.ads.template.downloadbuttonstyle.e.b (com.huawei.hms.ads.template.downloadbuttonstyle.e$b)
.class public Lcom/huawei/hms/ads/template/downloadbuttonstyle/e$b;
.super Lcom/huawei/openalliance/ad/views/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/c;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->Code()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->V:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->V()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->I()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->I:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->Z()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->B()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->j()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->V(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/a;->Z:Lcom/huawei/openalliance/ad/views/a$a;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->C()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/a$a;->Code(I)V

    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->S()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_68

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/huawei/hms/ads/nativead/R$drawable;->hiad_app_down_cancel_btn:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_6c

    :cond_68
    invoke-virtual {p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->S()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    :goto_6c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/a;->B:Landroid/graphics/drawable/Drawable;

    return-void
.end method
