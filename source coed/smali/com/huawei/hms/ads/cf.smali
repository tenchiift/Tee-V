###### Class com.huawei.hms.ads.cf (com.huawei.hms.ads.cf)
.class public Lcom/huawei/hms/ads/cf;
.super Lcom/huawei/hms/ads/uiengine/c$b;


# instance fields
.field private m:Landroid/content/Context;

.field private n:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private o:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSNativeView;",
            ">;"
        }
    .end annotation
.end field

.field private p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private q:Lcom/huawei/openalliance/ad/inter/data/m;

.field private r:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/PPSNativeView;Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/uiengine/c$b;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/cf;->n:Ljava/lang/ref/WeakReference;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p3, :cond_20

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    iput-object p1, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method private Code(Landroid/os/Bundle;)Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;
    .registers 5

    const-string v0, "button_style_json"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    if-eqz v0, :cond_ab

    const-string v1, "normal_bg_drawable"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_26

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->Code(Landroid/graphics/drawable/Drawable;)V

    :cond_26
    const-string v1, "process_bg_drawable"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_39

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->V(Landroid/graphics/drawable/Drawable;)V

    :cond_39
    const-string v1, "install_bg_drawable"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_4c

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->I(Landroid/graphics/drawable/Drawable;)V

    :cond_4c
    const-string v1, "cancel_btn"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_5f

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->Z(Landroid/graphics/drawable/Drawable;)V

    :cond_5f
    const-string v1, "normal_bg_drawable_dark"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_72

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->B(Landroid/graphics/drawable/Drawable;)V

    :cond_72
    const-string v1, "process_bg_drawable_dark"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_85

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->C(Landroid/graphics/drawable/Drawable;)V

    :cond_85
    const-string v1, "install_bg_drawable_dark"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_98

    check-cast v1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->S(Landroid/graphics/drawable/Drawable;)V

    :cond_98
    const-string v1, "cancel_btn_dark"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_ab

    check-cast p1, Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->F(Landroid/graphics/drawable/Drawable;)V

    :cond_ab
    return-object v0
.end method

.method private Code(ILcom/huawei/openalliance/ad/views/AppDownloadButton;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;
    .registers 8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "NativeProxy"

    const-string v3, "btnStyle: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v1, p1, :cond_1b

    new-instance p1, Lcom/huawei/hms/ads/template/downloadbuttonstyle/d;

    iget-object p3, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-direct {p1, p3, p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/d;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    return-object p1

    :cond_1b
    const/4 v0, 0x2

    if-ne v0, p1, :cond_26

    new-instance p1, Lcom/huawei/hms/ads/template/downloadbuttonstyle/c;

    iget-object p3, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-direct {p1, p3, p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/c;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    return-object p1

    :cond_26
    const/4 v0, 0x3

    if-ne v0, p1, :cond_31

    new-instance p1, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-direct {p1, v0, p2, p3}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/e;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/AppDownloadButton;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V

    return-object p1

    :cond_31
    new-instance p1, Lcom/huawei/hms/ads/template/downloadbuttonstyle/b;

    iget-object p3, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-direct {p1, p3, p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/cf;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method

.method private Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;ILcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V
    .registers 9

    if-eqz p1, :cond_6e

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    instance-of v0, p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    if-eqz v0, :cond_6e

    const-string v0, "registerDownloadBtn"

    const-string v1, "NativeProxy"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v2, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p3, v0, p4}, Lcom/huawei/hms/ads/cf;->Code(ILcom/huawei/openalliance/ad/views/AppDownloadButton;Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;

    move-result-object p3

    if-eqz v2, :cond_6e

    invoke-direct {p0}, Lcom/huawei/hms/ads/cf;->Z()Z

    move-result p4

    const/16 v3, 0x8

    if-eqz p4, :cond_51

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/hms/ads/js;)Z

    move-result p4

    if-eqz p4, :cond_4d

    const-string p1, "register succ"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/cf;->V(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_40

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAfDlBtnText(Ljava/lang/String;)V

    :cond_40
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setNeedAppendProgress(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-virtual {p3, p1}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code(Landroid/content/Context;)V

    :goto_49
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    return-void

    :cond_4d
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_51
    iget-object p4, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result p4

    if-nez p4, :cond_5d

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_5d
    const-string p1, "show btn"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/hms/ads/cf$2;

    invoke-direct {p1, p0, v2, v0}, Lcom/huawei/hms/ads/cf$2;-><init>(Lcom/huawei/hms/ads/cf;Lcom/huawei/openalliance/ad/views/PPSNativeView;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p3, p2}, Lcom/huawei/hms/ads/template/downloadbuttonstyle/a;->Code(Ljava/lang/String;)V

    goto :goto_49

    :cond_6e
    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/cf;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    return-object p0
.end method

.method private V(Ljava/lang/String;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1b

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_23

    :cond_1b
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_23

    const/4 p1, 0x1

    return p1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

.method private Z()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_28

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_28

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_28

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->j_()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_26

    goto :goto_28

    :cond_26
    const/4 v0, 0x0

    return v0

    :cond_28
    :goto_28
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public Code(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_79

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_79

    const-string v0, "NativeProxy"

    if-eqz p1, :cond_5f

    const/4 v1, 0x1

    if-eq p1, v1, :cond_4e

    const/4 v1, 0x2

    if-eq p1, v1, :cond_15

    goto :goto_79

    :cond_15
    const-string p1, " decouple\'s AIDL: onAdClickSixElementsBtn: Permission"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_36

    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Landroid/content/Context;)V

    return-void

    :cond_36
    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz p1, :cond_79

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/download/app/j;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void

    :cond_4e
    const-string p1, " decouple\'s AIDL: onAdClickSixElementsBtn: Privacy"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code(Landroid/content/Context;)V

    return-void

    :cond_5f
    const-string p1, " decouple\'s AIDL: onAdClickSixElementsBtn: DESC"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->n:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    if-nez p1, :cond_74

    const-string p1, "jump context is null."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_74
    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Landroid/content/Context;)V

    :cond_79
    :goto_79
    return-void
.end method

.method public Code(J)V
    .registers 6

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "NativeProxy"

    const-string v2, "updateStartShowTime: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_18

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(J)V

    :cond_18
    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_1d

    return-void

    :cond_1d
    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z(J)V

    return-void
.end method

.method public Code(JJ)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-wide v2, p1

    move-wide v4, p3

    invoke-static/range {v0 .. v5}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JJ)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V
    .registers 3

    if-eqz p1, :cond_17

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz p1, :cond_17

    if-eqz v0, :cond_17

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->showFeedback(Landroid/view/View;)V

    :cond_17
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;I)V
    .registers 4

    if-eqz p1, :cond_15

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;I)V

    :cond_15
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Landroid/os/Bundle;)V
    .registers 7

    if-eqz p1, :cond_2f

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    const-string v1, "imp_source"

    invoke-virtual {p2, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "click_info"

    invoke-virtual {p2, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    const-class v3, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-static {p2, v3, v2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    if-eqz v0, :cond_2f

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setMaterialClickInfo(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;I)V

    :cond_2f
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;ILcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 6

    const-string v0, "download_button_style"

    invoke-virtual {p3, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v1, v0, :cond_14

    invoke-direct {p0, p3}, Lcom/huawei/hms/ads/cf;->Code(Landroid/os/Bundle;)Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;

    move-result-object p3

    if-eqz p3, :cond_13

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;ILcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V

    return-void

    :cond_13
    const/4 v0, 0x2

    :cond_14
    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;ILcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/cf;->r:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "NativeProxy"

    const-string v2, "updateContent: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_14

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Ljava/lang/String;)V

    :cond_14
    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_19

    return-void

    :cond_19
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;I)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    const-string v1, "interactImp"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_5f

    new-instance p1, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {p1}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Lcom/huawei/hms/ads/gb;)Ljava/lang/String;

    move-result-object p2

    iget-object v3, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v3, :cond_41

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->n()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v2

    const/4 v2, 0x1

    aput-object v4, v5, v2

    const/4 v2, 0x2

    aput-object p2, v5, v2

    const-string v2, "NativeProxy"

    const-string v3, "slotId: %s, contentId: %s, slot pos: %s"

    invoke-static {v2, v3, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_41
    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4a

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    :cond_4a
    if-eqz v0, :cond_53

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    :cond_53
    iget-object p2, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p1

    invoke-static {p2, v0, p1, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;Ljava/lang/String;)V

    return-void

    :cond_5f
    if-eqz v0, :cond_68

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1, v2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Integer;Z)V

    :cond_68
    return-void
.end method

.method public Code(Ljava/lang/String;JJII)V
    .registers 15

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_41

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_92

    goto :goto_3e

    :sswitch_13
    const-string v0, "playResume"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    goto :goto_3e

    :cond_1c
    const/4 v1, 0x3

    goto :goto_3e

    :sswitch_1e
    const-string v0, "playEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_27

    goto :goto_3e

    :cond_27
    const/4 v1, 0x2

    goto :goto_3e

    :sswitch_29
    const-string v0, "playStart"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_3e

    :cond_32
    const/4 v1, 0x1

    goto :goto_3e

    :sswitch_34
    const-string v0, "playPause"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v1, 0x0

    :goto_3e
    packed-switch v1, :pswitch_data_a4

    :goto_41
    return-void

    :pswitch_42
    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 p6, 0x0

    const/4 p7, 0x0

    const-string p3, "playResume"

    const/4 p4, 0x0

    const/4 p5, 0x0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void

    :pswitch_50
    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v2, "playEnd"

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void

    :pswitch_6a
    iget-object p1, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 p6, 0x0

    const/4 p7, 0x0

    const-string p3, "playStart"

    const/4 p4, 0x0

    const/4 p5, 0x0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void

    :pswitch_78
    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v2, "playPause"

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void

    :sswitch_data_92
    .sparse-switch
        -0x70c474de -> :sswitch_34
        -0x7091d672 -> :sswitch_29
        -0x1d6bb6f9 -> :sswitch_1e
        0x5bd70881 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_78
        :pswitch_6a
        :pswitch_50
        :pswitch_42
    .end packed-switch
.end method

.method public Code(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->r:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    const-string v1, "NativeProxy"

    if-nez v0, :cond_c

    const-string p1, "on call back, call back is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v4, "onCallback, method: %s"

    invoke-static {v1, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_17
    iget-object v2, p0, Lcom/huawei/hms/ads/cf;->r:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    invoke-interface {v2, p1, p2}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;->onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_1d

    return-void

    :catchall_1d
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "onCallback ex: %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public Code(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->q:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->aa()Z

    move-result v0

    return v0
.end method

.method public V(Ljava/lang/String;JJII)V
    .registers 16

    iget-object v0, p0, Lcom/huawei/hms/ads/cf;->m:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cf;->p:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v2, "interactEnd"

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void
.end method

.method public V()Z
    .registers 8

    const-string v0, "NativeProxy"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Lcom/huawei/hms/ads/cf$1;

    invoke-direct {v3, p0}, Lcom/huawei/hms/ads/cf$1;-><init>(Lcom/huawei/hms/ads/cf;)V

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    const-string v5, "result = %s"

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v3, v6, v2

    invoke-static {v0, v5, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1f

    return v4

    :catchall_1f
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    const-string v3, "downloadVideos err: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

###### Class com.huawei.hms.ads.cf.AnonymousClass1 (com.huawei.hms.ads.cf$1)
.class Lcom/huawei/hms/ads/cf$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/cf;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/cf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/Boolean;
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-static {v0}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/cf;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    if-nez v0, :cond_b

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0

    :cond_b
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_10
    const-string v1, "apiVer"

    iget-object v2, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-static {v2}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/cf;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "content_id"

    iget-object v2, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-static {v2}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/cf;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "templateId"

    iget-object v2, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-static {v2}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/cf;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "slotid"

    iget-object v2, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-static {v2}, Lcom/huawei/hms/ads/cf;->Code(Lcom/huawei/hms/ads/cf;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4c
    .catchall {:try_start_10 .. :try_end_4c} :catchall_4d

    goto :goto_63

    :catchall_4d
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "NativeProxy"

    const-string v3, "construct json err: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_63
    iget-object v1, p0, Lcom/huawei/hms/ads/cf$1;->Code:Lcom/huawei/hms/ads/cf;

    invoke-static {v1}, Lcom/huawei/hms/ads/cf;->V(Lcom/huawei/hms/ads/cf;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-class v2, Ljava/lang/String;

    const-string v3, "downTContent"

    invoke-virtual {v1, v3, v0, v2}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/cf$1;->Code()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.cf.AnonymousClass2 (com.huawei.hms.ads.cf$2)
.class Lcom/huawei/hms/ads/cf$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

.field final synthetic I:Lcom/huawei/hms/ads/cf;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/cf;Lcom/huawei/openalliance/ad/views/PPSNativeView;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/cf$2;->I:Lcom/huawei/hms/ads/cf;

    iput-object p2, p0, Lcom/huawei/hms/ads/cf$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    iput-object p3, p0, Lcom/huawei/hms/ads/cf$2;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/hms/ads/cf$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/huawei/hms/ads/cf$2;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;I)V

    :cond_a
    return-void
.end method
