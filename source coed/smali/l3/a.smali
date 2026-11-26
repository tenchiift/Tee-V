###### Class l3.a (l3.a)
.class public final Ll3/a;
.super Ljava/lang/Object;

# interfaces
.implements Ll3/c;


# instance fields
.field public final a:Lj3/a;

.field public final b:Lh3/h;

.field public final c:I


# direct methods
.method public constructor <init>(Lj3/a;Lh3/h;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll3/a;->a:Lj3/a;

    iput-object p2, p0, Ll3/a;->b:Lh3/h;

    iput p3, p0, Ll3/a;->c:I

    if-lez p3, :cond_c

    return-void

    :cond_c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "durationMillis must be > 0."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()V
    .registers 10

    new-instance v0, Lb3/a;

    iget-object v6, p0, Ll3/a;->a:Lj3/a;

    invoke-virtual {v6}, Lj3/a;->j()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v7, p0, Ll3/a;->b:Lh3/h;

    invoke-virtual {v7}, Lh3/h;->a()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v7}, Lh3/h;->b()Lh3/g;

    move-result-object v3

    iget-object v3, v3, Lh3/g;->u:Li3/f;

    instance-of v8, v7, Lh3/p;

    if-eqz v8, :cond_23

    move-object v4, v7

    check-cast v4, Lh3/p;

    iget-boolean v4, v4, Lh3/p;->g:Z

    if-nez v4, :cond_20

    goto :goto_23

    :cond_20
    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :goto_25

    :cond_23
    :goto_23
    const/4 v4, 0x1

    const/4 v5, 0x1

    :goto_25
    iget v4, p0, Ll3/a;->c:I

    invoke-direct/range {v0 .. v5}, Lb3/a;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Li3/f;IZ)V

    if-eqz v8, :cond_30

    invoke-interface {v6, v0}, Lj3/b;->d(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_30
    instance-of v1, v7, Lh3/e;

    if-eqz v1, :cond_38

    invoke-interface {v6, v0}, Lj3/b;->h(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_38
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

###### Class l3.a.C0267a (l3.a$a)
.class public final Ll3/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll3/c$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_6

    const/16 p1, 0x64

    :cond_6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll3/a$a;->b:I

    if-lez p1, :cond_e

    return-void

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "durationMillis must be > 0."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Lj3/a;Lh3/h;)Ll3/c;
    .registers 5

    instance-of v0, p2, Lh3/p;

    if-nez v0, :cond_a

    new-instance v0, Ll3/b;

    invoke-direct {v0, p1, p2}, Ll3/b;-><init>(Lj3/a;Lh3/h;)V

    return-object v0

    :cond_a
    move-object v0, p2

    check-cast v0, Lh3/p;

    iget-object v0, v0, Lh3/p;->c:Lz2/d;

    sget-object v1, Lz2/d;->a:Lz2/d;

    if-ne v0, v1, :cond_19

    new-instance v0, Ll3/b;

    invoke-direct {v0, p1, p2}, Ll3/b;-><init>(Lj3/a;Lh3/h;)V

    return-object v0

    :cond_19
    new-instance v0, Ll3/a;

    iget v1, p0, Ll3/a$a;->b:I

    invoke-direct {v0, p1, p2, v1}, Ll3/a;-><init>(Lj3/a;Lh3/h;I)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Ll3/a$a;

    if-eqz v1, :cond_11

    check-cast p1, Ll3/a$a;

    iget p1, p1, Ll3/a$a;->b:I

    iget v1, p0, Ll3/a$a;->b:I

    if-ne v1, p1, :cond_11

    return v0

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Ll3/a$a;->b:I

    mul-int/lit8 v0, v0, 0x1f

    add-int/lit16 v0, v0, 0x4d5

    return v0
.end method
