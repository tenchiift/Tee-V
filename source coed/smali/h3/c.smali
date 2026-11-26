###### Class h3.c (h3.c)
.class public final Lh3/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Li3/h;

.field public final b:Li3/f;

.field public final c:Ll3/c$a;

.field public final d:Ljava/lang/Boolean;

.field public final e:Ljava/lang/Boolean;

.field public final f:I

.field public final g:I


# direct methods
.method public constructor <init>(Li3/h;Li3/f;Ll3/c$a;Ljava/lang/Boolean;Ljava/lang/Boolean;II)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/c;->a:Li3/h;

    iput-object p2, p0, Lh3/c;->b:Li3/f;

    iput-object p3, p0, Lh3/c;->c:Ll3/c$a;

    iput-object p4, p0, Lh3/c;->d:Ljava/lang/Boolean;

    iput-object p5, p0, Lh3/c;->e:Ljava/lang/Boolean;

    iput p6, p0, Lh3/c;->f:I

    iput p7, p0, Lh3/c;->g:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lh3/c;

    if-eqz v1, :cond_45

    check-cast p1, Lh3/c;

    iget-object v1, p0, Lh3/c;->a:Li3/h;

    iget-object v2, p1, Lh3/c;->a:Li3/h;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lh3/c;->b:Li3/f;

    iget-object v2, p1, Lh3/c;->b:Li3/f;

    if-ne v1, v2, :cond_45

    iget-object v1, p0, Lh3/c;->c:Ll3/c$a;

    iget-object v2, p1, Lh3/c;->c:Ll3/c$a;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lh3/c;->d:Ljava/lang/Boolean;

    iget-object v2, p1, Lh3/c;->d:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lh3/c;->e:Ljava/lang/Boolean;

    iget-object v2, p1, Lh3/c;->e:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget v1, p0, Lh3/c;->f:I

    iget v2, p1, Lh3/c;->f:I

    if-ne v1, v2, :cond_45

    iget v1, p0, Lh3/c;->g:I

    iget p1, p1, Lh3/c;->g:I

    if-ne v1, p1, :cond_45

    return v0

    :cond_45
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 4

    const/4 v0, 0x0

    iget-object v1, p0, Lh3/c;->a:Li3/h;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/c;->b:Li3/f;

    if-eqz v2, :cond_16

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    add-int/2addr v1, v2

    const v2, 0x1b4d89f

    mul-int v1, v1, v2

    iget-object v2, p0, Lh3/c;->c:Ll3/c$a;

    if-eqz v2, :cond_26

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    add-int/2addr v1, v2

    mul-int/lit16 v1, v1, 0x745f

    iget-object v2, p0, Lh3/c;->d:Ljava/lang/Boolean;

    if-eqz v2, :cond_33

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    :goto_34
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget-object v2, p0, Lh3/c;->e:Ljava/lang/Boolean;

    if-eqz v2, :cond_40

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    goto :goto_41

    :cond_40
    const/4 v2, 0x0

    :goto_41
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lh3/c;->f:I

    if-eqz v2, :cond_4d

    invoke-static {v2}, Lt1/d;->a(I)I

    move-result v2

    goto :goto_4e

    :cond_4d
    const/4 v2, 0x0

    :goto_4e
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lh3/c;->g:I

    if-eqz v2, :cond_59

    invoke-static {v2}, Lt1/d;->a(I)I

    move-result v0

    :cond_59
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    return v1
.end method
