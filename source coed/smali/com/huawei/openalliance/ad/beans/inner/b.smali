###### Class com.huawei.openalliance.ad.beans.inner.b (com.huawei.openalliance.ad.beans.inner.b)
.class public Lcom/huawei/openalliance/ad/beans/inner/b;
.super Ljava/lang/Object;


# static fields
.field public static final Code:I = 0x1

.field public static final V:I


# instance fields
.field private B:I

.field private C:Z

.field private I:I

.field private S:Z

.field private Z:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public B()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->S:Z

    return v0
.end method

.method public Code()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->I:I

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->I:I

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->C:Z

    return-void
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->B:I

    return v0
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->B:I

    return-void
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->Z:I

    return v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->Z:I

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->S:Z

    return-void
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/beans/inner/b;->C:Z

    return v0
.end method
