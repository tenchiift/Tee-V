###### Class cb.i (cb.i)
.class public final Lcb/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lab/c;

.field public b:I


# direct methods
.method public constructor <init>(Lab/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/i;->a:Lab/c;

    const/4 p1, -0x1

    iput p1, p0, Lcb/i;->b:I

    return-void
.end method

.method public static b(IIZ)Z
    .registers 3

    if-le p0, p1, :cond_4

    if-nez p2, :cond_8

    :cond_4
    if-gez p0, :cond_a

    if-nez p2, :cond_a

    :cond_8
    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a(ILza/h;ZIZ)I
    .registers 16

    iget-object v0, p0, Lcb/i;->a:Lab/c;

    iget v1, v0, Lab/c;->b:I

    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_a

    goto/16 :goto_87

    :cond_a
    if-eqz p3, :cond_e

    const/4 v4, 0x1

    goto :goto_f

    :cond_e
    const/4 v4, -0x1

    :goto_f
    sget-object v5, Lza/h;->e:Lza/h$a;

    if-ne p2, v5, :cond_31

    invoke-virtual {p2, p1, v1}, Lza/h;->b(II)I

    move-result p3

    iget p5, v0, Lab/c;->b:I

    invoke-virtual {p2, p4, p5}, Lza/h;->b(II)I

    move-result p2

    if-ne p3, p2, :cond_21

    goto/16 :goto_87

    :cond_21
    iget p2, v0, Lab/c;->b:I

    mul-int p2, p2, v4

    add-int/2addr p2, p1

    if-lt p2, p4, :cond_2b

    if-gez v4, :cond_2b

    goto :goto_2f

    :cond_2b
    if-gt p2, p4, :cond_30

    if-lez v4, :cond_30

    :goto_2f
    return p2

    :cond_30
    return p4

    :cond_31
    invoke-virtual {p2, p1, v1}, Lza/h;->a(II)I

    move-result v1

    if-eq p3, p5, :cond_39

    const/4 v5, 0x1

    goto :goto_3a

    :cond_39
    const/4 v5, -0x1

    :goto_3a
    if-nez p5, :cond_42

    if-lez v5, :cond_40

    :cond_3e
    const/4 v5, 0x1

    goto :goto_45

    :cond_40
    :goto_40
    const/4 v5, -0x1

    goto :goto_45

    :cond_42
    if-lez v5, :cond_3e

    goto :goto_40

    :goto_45
    if-nez p5, :cond_49

    const/4 v6, 0x0

    goto :goto_4c

    :cond_49
    iget v6, v0, Lab/c;->b:I

    sub-int/2addr v6, v3

    :goto_4c
    move v7, p1

    :goto_4d
    add-int/2addr v7, v4

    invoke-static {v7, p4, p3}, Lcb/i;->b(IIZ)Z

    move-result v8

    if-nez v8, :cond_5d

    add-int/2addr v1, v5

    if-ltz v1, :cond_5d

    iget v8, v0, Lab/c;->b:I

    sub-int/2addr v8, v3

    if-gt v1, v8, :cond_5d

    goto :goto_4d

    :cond_5d
    invoke-static {v7, p4, p3}, Lcb/i;->b(IIZ)Z

    move-result v1

    if-eqz v1, :cond_65

    :goto_63
    const/4 v7, -0x1

    goto :goto_85

    :cond_65
    iget v1, v0, Lab/c;->b:I

    invoke-virtual {p2, v7, v1}, Lza/h;->a(II)I

    move-result v1

    :goto_6b
    if-eq v1, v6, :cond_7e

    if-lez v1, :cond_7e

    iget v8, v0, Lab/c;->b:I

    if-ge v1, v8, :cond_7e

    add-int v8, v7, v4

    invoke-static {v8, p4, p3}, Lcb/i;->b(IIZ)Z

    move-result v9

    if-nez v9, :cond_7e

    add-int/2addr v1, v5

    move v7, v8

    goto :goto_6b

    :cond_7e
    invoke-static {v7, p4, p3}, Lcb/i;->b(IIZ)Z

    move-result v1

    if-eqz v1, :cond_85

    goto :goto_63

    :cond_85
    :goto_85
    if-ne v7, v2, :cond_88

    :goto_87
    return v2

    :cond_88
    iget v1, p0, Lcb/i;->b:I

    if-eq v1, v2, :cond_b5

    iget v1, v0, Lab/c;->b:I

    if-ne v3, v1, :cond_91

    goto :goto_b5

    :cond_91
    if-nez p3, :cond_98

    if-eqz p5, :cond_96

    goto :goto_98

    :cond_96
    mul-int/lit8 v4, v4, -0x1

    :cond_98
    :goto_98
    move v1, v7

    :goto_99
    invoke-static {v1, p4, p3}, Lcb/i;->b(IIZ)Z

    move-result v2

    if-nez v2, :cond_b5

    if-eq v1, p1, :cond_b5

    iget v2, v0, Lab/c;->b:I

    invoke-virtual {p2, v1, v2}, Lza/h;->a(II)I

    move-result v2

    if-nez p5, :cond_ae

    iget v3, p0, Lcb/i;->b:I

    if-lt v2, v3, :cond_b3

    goto :goto_b2

    :cond_ae
    iget v3, p0, Lcb/i;->b:I

    if-gt v2, v3, :cond_b3

    :goto_b2
    return v1

    :cond_b3
    add-int/2addr v1, v4

    goto :goto_99

    :cond_b5
    :goto_b5
    return v7
.end method

.method public final c(ILza/h;)V
    .registers 7

    iget-object v0, p0, Lcb/i;->a:Lab/c;

    iget v1, v0, Lab/c;->b:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_17

    sget-object v3, Lza/h;->e:Lza/h$a;

    if-ne p2, v3, :cond_c

    goto :goto_17

    :cond_c
    invoke-virtual {p2, p1, v1}, Lza/h;->a(II)I

    move-result p1

    iget p2, v0, Lab/c;->b:I

    if-ne v2, p2, :cond_15

    goto :goto_17

    :cond_15
    iput p1, p0, Lcb/i;->b:I

    :cond_17
    :goto_17
    return-void
.end method
