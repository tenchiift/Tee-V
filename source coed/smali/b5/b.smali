###### Class b5.b (b5.b)
.class public final Lb5/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:[B

.field public static final b:[I

.field public static final c:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_1c

    sput-object v0, Lb5/b;->a:[B

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_22

    sput-object v0, Lb5/b;->b:[I

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_40

    sput-object v0, Lb5/b;->c:[I

    return-void

    nop

    :array_1c
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
    .end array-data

    :array_22
    .array-data 4
        0x17700
        0x15888
        0xfa00
        0xbb80
        0xac44
        0x7d00
        0x5dc0
        0x5622
        0x3e80
        0x2ee0
        0x2b11
        0x1f40
        0x1cb6
    .end array-data

    :array_40
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x8
        -0x1
        -0x1
        -0x1
        0x7
        0x8
        -0x1
        0x8
        -0x1
    .end array-data
.end method

.method public static a([B)Landroid/util/Pair;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Lb5/l;

    array-length v1, p0

    invoke-direct {v0, p0, v1}, Lb5/l;-><init>([BI)V

    const/4 p0, 0x5

    invoke-virtual {v0, p0}, Lb5/l;->f(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Lb5/l;->f(I)I

    move-result v3

    sget-object v4, Lb5/b;->b:[I

    const/16 v5, 0xd

    const/16 v6, 0x18

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v9, 0xf

    if-ne v3, v9, :cond_21

    invoke-virtual {v0, v6}, Lb5/l;->f(I)I

    move-result v3

    goto :goto_2b

    :cond_21
    if-ge v3, v5, :cond_25

    const/4 v10, 0x1

    goto :goto_26

    :cond_25
    const/4 v10, 0x0

    :goto_26
    invoke-static {v10}, La1/h;->d(Z)V

    aget v3, v4, v3

    :goto_2b
    invoke-virtual {v0, v2}, Lb5/l;->f(I)I

    move-result v10

    if-eq v1, p0, :cond_35

    const/16 v11, 0x1d

    if-ne v1, v11, :cond_58

    :cond_35
    invoke-virtual {v0, v2}, Lb5/l;->f(I)I

    move-result v1

    if-ne v1, v9, :cond_41

    invoke-virtual {v0, v6}, Lb5/l;->f(I)I

    move-result v1

    :goto_3f
    move v3, v1

    goto :goto_4c

    :cond_41
    if-ge v1, v5, :cond_45

    const/4 v3, 0x1

    goto :goto_46

    :cond_45
    const/4 v3, 0x0

    :goto_46
    invoke-static {v3}, La1/h;->d(Z)V

    aget v1, v4, v1

    goto :goto_3f

    :goto_4c
    invoke-virtual {v0, p0}, Lb5/l;->f(I)I

    move-result p0

    const/16 v1, 0x16

    if-ne p0, v1, :cond_58

    invoke-virtual {v0, v2}, Lb5/l;->f(I)I

    move-result v10

    :cond_58
    sget-object p0, Lb5/b;->c:[I

    aget p0, p0, v10

    const/4 v0, -0x1

    if-eq p0, v0, :cond_60

    const/4 v7, 0x1

    :cond_60
    invoke-static {v7}, La1/h;->d(Z)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method
