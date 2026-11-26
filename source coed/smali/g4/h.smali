###### Class g4.h (g4.h)
.class public abstract Lg4/h;
.super Ljava/lang/Object;

# interfaces
.implements Le4/q;


# instance fields
.field public final a:Le4/o;

.field public final b:J

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Lg4/g;


# direct methods
.method public constructor <init>(JLe4/o;Ljava/lang/String;Lg4/i;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lg4/h;->a:Le4/o;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "null."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p3, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "."

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lg4/h;->d:Ljava/lang/String;

    invoke-virtual {p5, p0}, Lg4/i;->a(Lg4/h;)Lg4/g;

    move-result-object p1

    iput-object p1, p0, Lg4/h;->e:Lg4/g;

    iget-wide v0, p5, Lg4/i;->c:J

    const-wide/32 v2, 0xf4240

    iget-wide v4, p5, Lg4/i;->b:J

    invoke-static/range {v0 .. v5}, Lb5/r;->m(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Lg4/h;->b:J

    iput-object p4, p0, Lg4/h;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract a()Lf4/c;
.end method

.method public abstract e()Lg4/g;
.end method

.method public final getFormat()Le4/o;
    .registers 2

    iget-object v0, p0, Lg4/h;->a:Le4/o;

    return-object v0
.end method

###### Class g4.h.a (g4.h$a)
.class public final Lg4/h$a;
.super Lg4/h;

# interfaces
.implements Lf4/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final f:Lg4/i$a;


# direct methods
.method public constructor <init>(JLe4/o;Lg4/i$a;Ljava/lang/String;)V
    .registers 12

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move-object v5, p4

    move-object v4, p5

    invoke-direct/range {v0 .. v5}, Lg4/h;-><init>(JLe4/o;Ljava/lang/String;Lg4/i;)V

    iput-object v5, v0, Lg4/h$a;->f:Lg4/i$a;

    return-void
.end method


# virtual methods
.method public final a()Lf4/c;
    .registers 1

    return-object p0
.end method

.method public final b(JJ)I
    .registers 11

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    iget v1, v0, Lg4/i$a;->d:I

    invoke-virtual {v0, p3, p4}, Lg4/i$a;->b(J)I

    move-result p3

    iget-object p4, v0, Lg4/i$a;->f:Ljava/util/List;

    if-nez p4, :cond_23

    iget-wide v2, v0, Lg4/i$a;->e:J

    const-wide/32 v4, 0xf4240

    mul-long v2, v2, v4

    iget-wide v4, v0, Lg4/i;->b:J

    div-long/2addr v2, v4

    div-long/2addr p1, v2

    long-to-int p2, p1

    add-int/2addr p2, v1

    if-ge p2, v1, :cond_1c

    return v1

    :cond_1c
    const/4 p1, -0x1

    if-eq p3, p1, :cond_22

    if-le p2, p3, :cond_22

    return p3

    :cond_22
    return p2

    :cond_23
    move p4, v1

    :goto_24
    if-gt p4, p3, :cond_3c

    add-int v2, p4, p3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v2}, Lg4/i$a;->c(I)J

    move-result-wide v3

    cmp-long v5, v3, p1

    if-gez v5, :cond_35

    add-int/lit8 p4, v2, 0x1

    goto :goto_24

    :cond_35
    if-lez v5, :cond_3b

    add-int/lit8 v2, v2, -0x1

    move p3, v2

    goto :goto_24

    :cond_3b
    return v2

    :cond_3c
    if-ne p4, v1, :cond_3f

    return p4

    :cond_3f
    return p3
.end method

.method public final c()Z
    .registers 2

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    invoke-virtual {v0}, Lg4/i$a;->e()Z

    move-result v0

    return v0
.end method

.method public final d()I
    .registers 2

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    iget v0, v0, Lg4/i$a;->d:I

    return v0
.end method

.method public final e()Lg4/g;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final g(IJ)J
    .registers 10

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    iget-wide v1, v0, Lg4/i;->b:J

    iget-object v3, v0, Lg4/i$a;->f:Ljava/util/List;

    const-wide/32 v4, 0xf4240

    if-eqz v3, :cond_1a

    iget p2, v0, Lg4/i$a;->d:I

    sub-int/2addr p1, p2

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg4/i$d;

    iget-wide p1, p1, Lg4/i$d;->b:J

    mul-long p1, p1, v4

    div-long/2addr p1, v1

    return-wide p1

    :cond_1a
    invoke-virtual {v0, p2, p3}, Lg4/i$a;->b(J)I

    move-result v3

    if-ne p1, v3, :cond_26

    invoke-virtual {v0, p1}, Lg4/i$a;->c(I)J

    move-result-wide v0

    sub-long/2addr p2, v0

    return-wide p2

    :cond_26
    iget-wide p1, v0, Lg4/i$a;->e:J

    mul-long p1, p1, v4

    div-long/2addr p1, v1

    return-wide p1
.end method

.method public final h(I)Lg4/g;
    .registers 3

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    invoke-virtual {v0, p0, p1}, Lg4/i$a;->d(Lg4/h$a;I)Lg4/g;

    move-result-object p1

    return-object p1
.end method

.method public final l(J)I
    .registers 4

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    invoke-virtual {v0, p1, p2}, Lg4/i$a;->b(J)I

    move-result p1

    return p1
.end method

.method public final m(I)J
    .registers 4

    iget-object v0, p0, Lg4/h$a;->f:Lg4/i$a;

    invoke-virtual {v0, p1}, Lg4/i$a;->c(I)J

    move-result-wide v0

    return-wide v0
.end method

###### Class g4.h.b (g4.h$b)
.class public final Lg4/h$b;
.super Lg4/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final f:Lg4/g;

.field public final g:Lg4/c;


# direct methods
.method public constructor <init>(JLe4/o;Lg4/i$e;Ljava/lang/String;)V
    .registers 13

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move-object v5, p4

    move-object v4, p5

    invoke-direct/range {v0 .. v5}, Lg4/h;-><init>(JLe4/o;Ljava/lang/String;Lg4/i;)V

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-object p1, v5

    iget-wide v5, p1, Lg4/i$e;->e:J

    const-wide/16 p2, 0x0

    const/4 p4, 0x0

    cmp-long p5, v5, p2

    if-gtz p5, :cond_17

    move-object v1, p4

    goto :goto_1f

    :cond_17
    new-instance v1, Lg4/g;

    const/4 v2, 0x0

    iget-wide v3, p1, Lg4/i$e;->d:J

    invoke-direct/range {v1 .. v6}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    :goto_1f
    iput-object v1, v0, Lg4/h$b;->f:Lg4/g;

    if-eqz v1, :cond_24

    goto :goto_35

    :cond_24
    new-instance p4, Lg4/c;

    new-instance v1, Lg4/g;

    const-string v2, ""

    const-wide/16 v3, 0x0

    const-wide/16 v5, -0x1

    invoke-direct/range {v1 .. v6}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    const/4 p1, 0x0

    invoke-direct {p4, v1, p1}, Lg4/c;-><init>(Ljava/lang/Object;I)V

    :goto_35
    iput-object p4, v0, Lg4/h$b;->g:Lg4/c;

    return-void
.end method


# virtual methods
.method public final a()Lf4/c;
    .registers 2

    iget-object v0, p0, Lg4/h$b;->g:Lg4/c;

    return-object v0
.end method

.method public final e()Lg4/g;
    .registers 2

    iget-object v0, p0, Lg4/h$b;->f:Lg4/g;

    return-object v0
.end method
