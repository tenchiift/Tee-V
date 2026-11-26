###### Class g4.b (g4.b)
.class public final Lg4/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/UUID;

.field public final c:Lh4/a$b;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/UUID;Lh4/a$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lg4/b;->a:Ljava/lang/String;

    iput-object p2, p0, Lg4/b;->b:Ljava/util/UUID;

    iput-object p3, p0, Lg4/b;->c:Lh4/a$b;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Lg4/b;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x1

    if-ne p1, p0, :cond_a

    return v0

    :cond_a
    check-cast p1, Lg4/b;

    iget-object v2, p0, Lg4/b;->a:Ljava/lang/String;

    iget-object v3, p1, Lg4/b;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v2, p0, Lg4/b;->b:Ljava/util/UUID;

    iget-object v3, p1, Lg4/b;->b:Ljava/util/UUID;

    invoke-static {v2, v3}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v2, p0, Lg4/b;->c:Lh4/a$b;

    iget-object p1, p1, Lg4/b;->c:Lh4/a$b;

    invoke-static {v2, p1}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    return v0

    :cond_2b
    return v1
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lg4/b;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x25

    const/4 v1, 0x0

    iget-object v2, p0, Lg4/b;->b:Ljava/util/UUID;

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Ljava/util/UUID;->hashCode()I

    move-result v2

    goto :goto_13

    :cond_12
    const/4 v2, 0x0

    :goto_13
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x25

    iget-object v2, p0, Lg4/b;->c:Lh4/a$b;

    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Lh4/a$b;->hashCode()I

    move-result v1

    :cond_1e
    add-int/2addr v0, v1

    return v0
.end method
