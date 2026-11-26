###### Class com.ctc.wstx.shaded.msv_core.util.LightStack (com.ctc.wstx.shaded.msv_core.util.LightStack)
.class public final Lcom/ctc/wstx/shaded/msv_core/util/LightStack;
.super Ljava/lang/Object;


# instance fields
.field private buf:[Ljava/lang/Object;

.field private len:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    if-ge v1, v2, :cond_11

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    return v0
.end method

.method public pop()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public push(Ljava/lang/Object;)V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I
    :try_end_a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    aput-object p1, v1, v0

    return-void
.end method

.method public size()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    return v0
.end method

.method public top()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->buf:[Ljava/lang/Object;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/util/LightStack;->len:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method
