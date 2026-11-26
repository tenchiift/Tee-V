###### Class com.huawei.openalliance.ad.ppskit.qg (com.huawei.openalliance.ad.ppskit.qg)
.class public Lcom/huawei/openalliance/ad/ppskit/qg;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0x0

.field public static final b:I = 0x19

.field public static final c:I = 0x32

.field public static final d:I = 0x4b

.field public static final e:I = 0x64


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(FF)I
    .registers 4

    const/high16 v0, 0x42960000    # 75.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_d

    cmpg-float v0, p0, v0

    if-gez v0, :cond_d

    const/16 p0, 0x4b

    return p0

    :cond_d
    const/high16 v0, 0x42480000    # 50.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_1a

    cmpg-float v0, p0, v0

    if-gez v0, :cond_1a

    const/16 p0, 0x32

    return p0

    :cond_1a
    const/high16 v0, 0x41c80000    # 25.0f

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_27

    cmpg-float p0, p0, v0

    if-gez p0, :cond_27

    const/16 p0, 0x19

    return p0

    :cond_27
    const/4 p0, 0x0

    return p0
.end method
