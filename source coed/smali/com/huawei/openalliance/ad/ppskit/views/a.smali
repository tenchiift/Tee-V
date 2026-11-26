###### Class com.huawei.openalliance.ad.ppskit.views.a (com.huawei.openalliance.ad.ppskit.views.a)
.class public Lcom/huawei/openalliance/ad/ppskit/views/a;
.super Ljava/lang/Object;


# static fields
.field private static final f:I = 0x12

.field private static final g:I = 0x1c


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

.field protected b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

.field protected c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

.field protected d:Landroid/graphics/drawable/Drawable;

.field protected e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

.field private h:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->h:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080177

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600e7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->b:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    const v1, 0x7f080179

    invoke-virtual {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600c7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080175

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600c3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0801d4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600f5

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f08017b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->d:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .registers 4

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p2, v0, :cond_1c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1c

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setLayoutDirection(I)Z

    :cond_1c
    return-object p1
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/views/a$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-object v0
.end method

.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Lcom/huawei/openalliance/ad/ppskit/views/a$a;
    .registers 3

    if-nez p2, :cond_7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a()Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object p1

    return-object p1

    :cond_7
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    if-eq p1, p2, :cond_20

    const/4 p2, 0x2

    if-eq p1, p2, :cond_20

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a()Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object p1

    return-object p1

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-object p1

    :cond_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-object p1
.end method

.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;I)Lcom/huawei/openalliance/ad/ppskit/views/a$a;
    .registers 5

    if-nez p2, :cond_7

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a()Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object p1

    return-object p1

    :cond_7
    const/16 v0, 0xb

    if-ne p3, v0, :cond_27

    sget-object p3, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget p3, p3, v0

    const/4 v0, 0x1

    if-eq p3, v0, :cond_22

    const/4 v0, 0x2

    if-eq p3, v0, :cond_22

    const/4 v0, 0x3

    if-eq p3, v0, :cond_1d

    goto :goto_27

    :cond_1d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/a;->d()Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object p3

    goto :goto_28

    :cond_22
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a()Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object p3

    goto :goto_28

    :cond_27
    :goto_27
    const/4 p3, 0x0

    :goto_28
    if-nez p3, :cond_2f

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object p1

    return-object p1

    :cond_2f
    return-object p3
.end method

.method public a(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->d:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/a$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->a:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-void
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/views/a$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-object v0
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/views/a$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->b:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-void
.end method

.method public c()Lcom/huawei/openalliance/ad/ppskit/views/a$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-object v0
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/views/a$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->e:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-void
.end method

.method public d()Lcom/huawei/openalliance/ad/ppskit/views/a$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->c:Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    return-object v0
.end method

.method public e()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->d:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public f()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a;->h:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x1c

    return v0

    :cond_b
    const/16 v0, 0x12

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.a$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/views/a$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->values()[Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/a$1;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.a.C0174a (com.huawei.openalliance.ad.ppskit.views.a$a)
.class public Lcom/huawei/openalliance/ad/ppskit/views/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field protected a:Landroid/graphics/drawable/Drawable;

.field protected b:I

.field protected c:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->c:I

    return-void
.end method


# virtual methods
.method public a()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->b:I

    return-void
.end method

.method public a(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->b:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->c:I

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->c:I

    return v0
.end method
