###### Class e5.c (e5.c)
.class public final Le5/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0xe

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Le5/c;->a:[I

    return-void

    :array_a
    .array-data 4
        0x7d2
        0x7d0
        0x780
        0x641
        0x640
        0x3e9
        0x3e8
        0x3c0
        0x320
        0x320
        0x1e0
        0x190
        0x190
        0x800
    .end array-data
.end method

.method public static a(ILd7/x;)V
    .registers 4

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Ld7/x;->x(I)V

    iget-object p1, p1, Ld7/x;->a:[B

    const/4 v0, 0x0

    const/16 v1, -0x54

    aput-byte v1, p1, v0

    const/4 v0, 0x1

    const/16 v1, 0x40

    aput-byte v1, p1, v0

    const/4 v0, 0x2

    const/4 v1, -0x1

    aput-byte v1, p1, v0

    const/4 v0, 0x3

    aput-byte v1, p1, v0

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x4

    aput-byte v0, p1, v1

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x5

    aput-byte v0, p1, v1

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v0, 0x6

    aput-byte p0, p1, v0

    return-void
.end method

.method public static b(Ld7/w;)Le5/c$a;
    .registers 10

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Ld7/w;->f(I)I

    move-result v1

    invoke-virtual {p0, v0}, Ld7/w;->f(I)I

    move-result v0

    const v2, 0xffff

    const/4 v3, 0x4

    if-ne v0, v2, :cond_18

    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Ld7/w;->f(I)I

    move-result v0

    const/4 v2, 0x7

    goto :goto_19

    :cond_18
    const/4 v2, 0x4

    :goto_19
    add-int/2addr v0, v2

    const v2, 0xac41

    if-ne v1, v2, :cond_21

    add-int/lit8 v0, v0, 0x2

    :cond_21
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ld7/w;->f(I)I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_32

    :cond_29
    invoke-virtual {p0, v1}, Ld7/w;->f(I)I

    invoke-virtual {p0}, Ld7/w;->e()Z

    move-result v2

    if-nez v2, :cond_29

    :cond_32
    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {p0}, Ld7/w;->e()Z

    move-result v5

    if-eqz v5, :cond_47

    invoke-virtual {p0, v4}, Ld7/w;->f(I)I

    move-result v5

    if-lez v5, :cond_47

    invoke-virtual {p0, v1}, Ld7/w;->l(I)V

    :cond_47
    invoke-virtual {p0}, Ld7/w;->e()Z

    move-result v5

    const v6, 0xac44

    const v7, 0xbb80

    if-eqz v5, :cond_57

    const v5, 0xbb80

    goto :goto_5a

    :cond_57
    const v5, 0xac44

    :goto_5a
    invoke-virtual {p0, v3}, Ld7/w;->f(I)I

    move-result p0

    sget-object v8, Le5/c;->a:[I

    if-ne v5, v6, :cond_69

    const/16 v6, 0xd

    if-ne p0, v6, :cond_69

    aget p0, v8, p0

    goto :goto_97

    :cond_69
    if-ne v5, v7, :cond_96

    const/16 v6, 0xe

    if-ge p0, v6, :cond_96

    aget v6, v8, p0

    rem-int/lit8 v2, v2, 0x5

    const/16 v7, 0x8

    const/4 v8, 0x1

    if-eq v2, v8, :cond_8f

    const/16 v8, 0xb

    if-eq v2, v1, :cond_8a

    if-eq v2, v4, :cond_8f

    if-eq v2, v3, :cond_81

    goto :goto_94

    :cond_81
    if-eq p0, v4, :cond_87

    if-eq p0, v7, :cond_87

    if-ne p0, v8, :cond_94

    :cond_87
    :goto_87
    add-int/lit8 p0, v6, 0x1

    goto :goto_97

    :cond_8a
    if-eq p0, v7, :cond_87

    if-ne p0, v8, :cond_94

    goto :goto_87

    :cond_8f
    if-eq p0, v4, :cond_87

    if-ne p0, v7, :cond_94

    goto :goto_87

    :cond_94
    :goto_94
    move p0, v6

    goto :goto_97

    :cond_96
    const/4 p0, 0x0

    :goto_97
    new-instance v1, Le5/c$a;

    invoke-direct {v1, v5, v0, p0}, Le5/c$a;-><init>(III)V

    return-object v1
.end method

###### Class e5.c.a (e5.c$a)
.class public final Le5/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le5/c$a;->a:I

    iput p2, p0, Le5/c$a;->b:I

    iput p3, p0, Le5/c$a;->c:I

    return-void
.end method
