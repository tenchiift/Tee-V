###### Class com.huawei.hms.ads.template.downloadbuttonstyle.RemoteButtonStyleAttr (com.huawei.hms.ads.template.downloadbuttonstyle.RemoteButtonStyleAttr)
.class public Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;
.super Ljava/lang/Object;


# instance fields
.field protected cancelBtn:Landroid/graphics/drawable/Drawable;

.field protected cancelBtnDark:Landroid/graphics/drawable/Drawable;

.field protected installingBackground:Landroid/graphics/drawable/Drawable;

.field protected installingBackgroundDark:Landroid/graphics/drawable/Drawable;

.field protected installingTextColor:I

.field protected installingTextColorDark:I

.field private mFixedWidth:Z

.field mFontFamily:Ljava/lang/String;

.field private mMaxWidth:I

.field private mMinWidth:I

.field private mTextColor:I

.field private mTextSize:F

.field protected normalBackground:Landroid/graphics/drawable/Drawable;

.field protected normalBackgroundDark:Landroid/graphics/drawable/Drawable;

.field protected normalTextColor:I

.field protected normalTextColorDark:I

.field private paddingBottom:I

.field private paddingLeft:I

.field private paddingRight:I

.field private paddingTop:I

.field protected processingBackground:Landroid/graphics/drawable/Drawable;

.field protected processingBackgroundDark:Landroid/graphics/drawable/Drawable;

.field protected processingTextColor:I

.field protected processingTextColorDark:I

.field private resetWidth:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mFixedWidth:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->resetWidth:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mTextColor:I

    const/high16 v0, 0x41400000    # 12.0f

    iput v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mTextSize:F

    const-string v0, "HwChinese-medium"

    iput-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mFontFamily:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public B()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->installingBackground:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public B(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->normalBackgroundDark:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public C()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->installingTextColor:I

    return v0
.end method

.method public C(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->processingBackgroundDark:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public Code()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->normalBackground:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public Code(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->normalBackground:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public D()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->normalTextColorDark:I

    return v0
.end method

.method public F()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->normalBackgroundDark:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public F(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->cancelBtnDark:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public I()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->processingBackground:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public I(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->installingBackground:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public L()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->processingBackgroundDark:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public S()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->cancelBtn:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public S(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->installingBackgroundDark:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->normalTextColor:I

    return v0
.end method

.method public V(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->processingBackground:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public Z()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->processingTextColor:I

    return v0
.end method

.method public Z(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->cancelBtn:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->processingTextColorDark:I

    return v0
.end method

.method public b()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->installingBackgroundDark:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->installingTextColorDark:I

    return v0
.end method

.method public d()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->cancelBtnDark:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mFixedWidth:Z

    return v0
.end method

.method public f()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->resetWidth:Z

    return v0
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mMaxWidth:I

    return v0
.end method

.method public h()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mMinWidth:I

    return v0
.end method

.method public j()F
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mTextSize:F

    return v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->mFontFamily:Ljava/lang/String;

    return-object v0
.end method

.method public l()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->paddingLeft:I

    return v0
.end method

.method public m()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->paddingRight:I

    return v0
.end method

.method public n()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->paddingTop:I

    return v0
.end method

.method public o()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/template/downloadbuttonstyle/RemoteButtonStyleAttr;->paddingBottom:I

    return v0
.end method
