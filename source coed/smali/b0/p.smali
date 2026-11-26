###### Class b0.p (b0.p)
.class public abstract Lb0/p;
.super Ljava/lang/Object;

# interfaces
.implements Lb0/d;


# instance fields
.field public a:I

.field public b:La0/h;

.field public c:Lb0/m;

.field public d:La0/h$a;

.field public final e:Lb0/g;

.field public f:I

.field public g:Z

.field public final h:Lb0/f;

.field public final i:Lb0/f;

.field public j:Lb0/p$a;


# direct methods
.method public constructor <init>(La0/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb0/g;

    invoke-direct {v0, p0}, Lb0/g;-><init>(Lb0/p;)V

    iput-object v0, p0, Lb0/p;->e:Lb0/g;

    const/4 v0, 0x0

    iput v0, p0, Lb0/p;->f:I

    iput-boolean v0, p0, Lb0/p;->g:Z

    new-instance v0, Lb0/f;

    invoke-direct {v0, p0}, Lb0/f;-><init>(Lb0/p;)V

    iput-object v0, p0, Lb0/p;->h:Lb0/f;

    new-instance v0, Lb0/f;

    invoke-direct {v0, p0}, Lb0/f;-><init>(Lb0/p;)V

    iput-object v0, p0, Lb0/p;->i:Lb0/f;

    sget-object v0, Lb0/p$a;->a:Lb0/p$a;

    iput-object v0, p0, Lb0/p;->j:Lb0/p$a;

    iput-object p1, p0, Lb0/p;->b:La0/h;

    return-void
.end method

.method public static b(Lb0/f;Lb0/f;I)V
    .registers 4

    iget-object v0, p0, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput p2, p0, Lb0/f;->f:I

    iget-object p1, p1, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static h(La0/e;)Lb0/f;
    .registers 3

    iget-object p0, p0, La0/e;->f:La0/e;

    if-nez p0, :cond_5

    goto :goto_1c

    :cond_5
    iget-object v0, p0, La0/e;->d:La0/h;

    iget-object p0, p0, La0/e;->e:La0/e$a;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_32

    const/4 v1, 0x2

    if-eq p0, v1, :cond_2d

    const/4 v1, 0x3

    if-eq p0, v1, :cond_28

    const/4 v1, 0x4

    if-eq p0, v1, :cond_23

    const/4 v1, 0x5

    if-eq p0, v1, :cond_1e

    :goto_1c
    const/4 p0, 0x0

    return-object p0

    :cond_1e
    iget-object p0, v0, La0/h;->e:Lb0/n;

    iget-object p0, p0, Lb0/n;->k:Lb0/f;

    return-object p0

    :cond_23
    iget-object p0, v0, La0/h;->e:Lb0/n;

    iget-object p0, p0, Lb0/p;->i:Lb0/f;

    return-object p0

    :cond_28
    iget-object p0, v0, La0/h;->d:Lb0/l;

    iget-object p0, p0, Lb0/p;->i:Lb0/f;

    return-object p0

    :cond_2d
    iget-object p0, v0, La0/h;->e:Lb0/n;

    iget-object p0, p0, Lb0/p;->h:Lb0/f;

    return-object p0

    :cond_32
    iget-object p0, v0, La0/h;->d:Lb0/l;

    iget-object p0, p0, Lb0/p;->h:Lb0/f;

    return-object p0
.end method

.method public static i(La0/e;I)Lb0/f;
    .registers 3

    iget-object p0, p0, La0/e;->f:La0/e;

    if-nez p0, :cond_5

    goto :goto_20

    :cond_5
    iget-object v0, p0, La0/e;->d:La0/h;

    if-nez p1, :cond_c

    iget-object p1, v0, La0/h;->d:Lb0/l;

    goto :goto_e

    :cond_c
    iget-object p1, v0, La0/h;->e:Lb0/n;

    :goto_e
    iget-object p0, p0, La0/e;->e:La0/e$a;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_25

    const/4 v0, 0x2

    if-eq p0, v0, :cond_25

    const/4 v0, 0x3

    if-eq p0, v0, :cond_22

    const/4 v0, 0x4

    if-eq p0, v0, :cond_22

    :goto_20
    const/4 p0, 0x0

    return-object p0

    :cond_22
    iget-object p0, p1, Lb0/p;->i:Lb0/f;

    return-object p0

    :cond_25
    iget-object p0, p1, Lb0/p;->h:Lb0/f;

    return-object p0
.end method


# virtual methods
.method public a(Lb0/d;)V
    .registers 2

    return-void
.end method

.method public final c(Lb0/f;Lb0/f;ILb0/g;)V
    .registers 7

    iget-object v0, p1, Lb0/f;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p1, Lb0/f;->l:Ljava/util/ArrayList;

    iget-object v1, p0, Lb0/p;->e:Lb0/g;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput p3, p1, Lb0/f;->h:I

    iput-object p4, p1, Lb0/f;->i:Lb0/g;

    iget-object p2, p2, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p4, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public abstract d()V
.end method

.method public abstract e()V
.end method

.method public abstract f()V
.end method

.method public final g(II)I
    .registers 4

    if-nez p2, :cond_15

    iget-object p2, p0, Lb0/p;->b:La0/h;

    iget v0, p2, La0/h;->v:I

    iget p2, p2, La0/h;->u:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-lez v0, :cond_12

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p2

    :cond_12
    if-eq p2, p1, :cond_28

    return p2

    :cond_15
    iget-object p2, p0, Lb0/p;->b:La0/h;

    iget v0, p2, La0/h;->y:I

    iget p2, p2, La0/h;->x:I

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-lez v0, :cond_25

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p2

    :cond_25
    if-eq p2, p1, :cond_28

    return p2

    :cond_28
    return p1
.end method

.method public j()J
    .registers 3

    iget-object v0, p0, Lb0/p;->e:Lb0/g;

    iget-boolean v1, v0, Lb0/f;->j:Z

    if-eqz v1, :cond_a

    iget v0, v0, Lb0/f;->g:I

    int-to-long v0, v0

    return-wide v0

    :cond_a
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public abstract k()Z
.end method

.method public final l(La0/e;La0/e;I)V
    .registers 16

    invoke-static {p1}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v0

    invoke-static {p2}, Lb0/p;->h(La0/e;)Lb0/f;

    move-result-object v1

    iget-boolean v2, v0, Lb0/f;->j:Z

    if-eqz v2, :cond_ef

    iget-boolean v2, v1, Lb0/f;->j:Z

    if-nez v2, :cond_12

    goto/16 :goto_ef

    :cond_12
    iget v2, v0, Lb0/f;->g:I

    invoke-virtual {p1}, La0/e;->e()I

    move-result p1

    add-int/2addr p1, v2

    iget v2, v1, Lb0/f;->g:I

    invoke-virtual {p2}, La0/e;->e()I

    move-result p2

    sub-int/2addr v2, p2

    sub-int p2, v2, p1

    iget-object v3, p0, Lb0/p;->e:Lb0/g;

    iget-boolean v4, v3, Lb0/f;->j:Z

    const/high16 v5, 0x3f000000    # 0.5f

    if-nez v4, :cond_b4

    iget-object v4, p0, Lb0/p;->d:La0/h$a;

    sget-object v6, La0/h$a;->c:La0/h$a;

    if-ne v4, v6, :cond_b4

    iget v4, p0, Lb0/p;->a:I

    if-eqz v4, :cond_ad

    const/4 v7, 0x1

    if-eq v4, v7, :cond_9f

    const/4 v8, 0x2

    if-eq v4, v8, :cond_76

    const/4 v8, 0x3

    if-eq v4, v8, :cond_3f

    goto/16 :goto_b4

    :cond_3f
    iget-object v4, p0, Lb0/p;->b:La0/h;

    iget-object v9, v4, La0/h;->d:Lb0/l;

    iget-object v10, v9, Lb0/p;->d:La0/h$a;

    if-ne v10, v6, :cond_56

    iget v10, v9, Lb0/p;->a:I

    if-ne v10, v8, :cond_56

    iget-object v10, v4, La0/h;->e:Lb0/n;

    iget-object v11, v10, Lb0/p;->d:La0/h$a;

    if-ne v11, v6, :cond_56

    iget v6, v10, Lb0/p;->a:I

    if-ne v6, v8, :cond_56

    goto :goto_b4

    :cond_56
    if-nez p3, :cond_5a

    iget-object v9, v4, La0/h;->e:Lb0/n;

    :cond_5a
    iget-object v6, v9, Lb0/p;->e:Lb0/g;

    iget-boolean v8, v6, Lb0/f;->j:Z

    if-eqz v8, :cond_b4

    iget v4, v4, La0/h;->Y:F

    if-ne p3, v7, :cond_6b

    iget v6, v6, Lb0/f;->g:I

    int-to-float v6, v6

    div-float/2addr v6, v4

    add-float/2addr v6, v5

    float-to-int v4, v6

    goto :goto_72

    :cond_6b
    iget v6, v6, Lb0/f;->g:I

    int-to-float v6, v6

    mul-float v4, v4, v6

    add-float/2addr v4, v5

    float-to-int v4, v4

    :goto_72
    invoke-virtual {v3, v4}, Lb0/g;->d(I)V

    goto :goto_b4

    :cond_76
    iget-object v4, p0, Lb0/p;->b:La0/h;

    iget-object v6, v4, La0/h;->V:La0/h;

    if-eqz v6, :cond_b4

    if-nez p3, :cond_81

    iget-object v6, v6, La0/h;->d:Lb0/l;

    goto :goto_83

    :cond_81
    iget-object v6, v6, La0/h;->e:Lb0/n;

    :goto_83
    iget-object v6, v6, Lb0/p;->e:Lb0/g;

    iget-boolean v7, v6, Lb0/f;->j:Z

    if-eqz v7, :cond_b4

    if-nez p3, :cond_8e

    iget v4, v4, La0/h;->w:F

    goto :goto_90

    :cond_8e
    iget v4, v4, La0/h;->z:F

    :goto_90
    iget v6, v6, Lb0/f;->g:I

    int-to-float v6, v6

    mul-float v6, v6, v4

    add-float/2addr v6, v5

    float-to-int v4, v6

    invoke-virtual {p0, v4, p3}, Lb0/p;->g(II)I

    move-result v4

    invoke-virtual {v3, v4}, Lb0/g;->d(I)V

    goto :goto_b4

    :cond_9f
    iget v4, v3, Lb0/g;->m:I

    invoke-virtual {p0, v4, p3}, Lb0/p;->g(II)I

    move-result v4

    invoke-static {v4, p2}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v3, v4}, Lb0/g;->d(I)V

    goto :goto_b4

    :cond_ad
    invoke-virtual {p0, p2, p3}, Lb0/p;->g(II)I

    move-result v4

    invoke-virtual {v3, v4}, Lb0/g;->d(I)V

    :cond_b4
    :goto_b4
    iget-boolean v4, v3, Lb0/f;->j:Z

    if-nez v4, :cond_b9

    goto :goto_ef

    :cond_b9
    iget v4, v3, Lb0/f;->g:I

    iget-object v6, p0, Lb0/p;->i:Lb0/f;

    iget-object v7, p0, Lb0/p;->h:Lb0/f;

    if-ne v4, p2, :cond_c8

    invoke-virtual {v7, p1}, Lb0/f;->d(I)V

    invoke-virtual {v6, v2}, Lb0/f;->d(I)V

    return-void

    :cond_c8
    if-nez p3, :cond_cf

    iget-object p2, p0, Lb0/p;->b:La0/h;

    iget p2, p2, La0/h;->f0:F

    goto :goto_d3

    :cond_cf
    iget-object p2, p0, Lb0/p;->b:La0/h;

    iget p2, p2, La0/h;->g0:F

    :goto_d3
    if-ne v0, v1, :cond_db

    iget p1, v0, Lb0/f;->g:I

    iget v2, v1, Lb0/f;->g:I

    const/high16 p2, 0x3f000000    # 0.5f

    :cond_db
    sub-int/2addr v2, p1

    sub-int/2addr v2, v4

    int-to-float p1, p1

    add-float/2addr p1, v5

    int-to-float p3, v2

    mul-float p3, p3, p2

    add-float/2addr p3, p1

    float-to-int p1, p3

    invoke-virtual {v7, p1}, Lb0/f;->d(I)V

    iget p1, v7, Lb0/f;->g:I

    iget p2, v3, Lb0/f;->g:I

    add-int/2addr p1, p2

    invoke-virtual {v6, p1}, Lb0/f;->d(I)V

    :cond_ef
    :goto_ef
    return-void
.end method

###### Class b0.p.a (b0.p$a)
.class public final enum Lb0/p$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lb0/p$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lb0/p$a;

.field public static final enum b:Lb0/p$a;

.field public static final synthetic c:[Lb0/p$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lb0/p$a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lb0/p$a;->a:Lb0/p$a;

    new-instance v1, Lb0/p$a;

    const-string v3, "START"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lb0/p$a;

    const-string v5, "END"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lb0/p$a;

    const-string v7, "CENTER"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lb0/p$a;->b:Lb0/p$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lb0/p$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lb0/p$a;->c:[Lb0/p$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lb0/p$a;
    .registers 2

    const-class v0, Lb0/p$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lb0/p$a;

    return-object p0
.end method

.method public static values()[Lb0/p$a;
    .registers 1

    sget-object v0, Lb0/p$a;->c:[Lb0/p$a;

    invoke-virtual {v0}, [Lb0/p$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lb0/p$a;

    return-object v0
.end method
