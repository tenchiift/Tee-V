###### Class g4.i (g4.i)
.class public abstract Lg4/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lg4/g;

.field public final b:J

.field public final c:J


# direct methods
.method public constructor <init>(Lg4/g;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg4/i;->a:Lg4/g;

    iput-wide p2, p0, Lg4/i;->b:J

    iput-wide p4, p0, Lg4/i;->c:J

    return-void
.end method


# virtual methods
.method public a(Lg4/h;)Lg4/g;
    .registers 2

    iget-object p1, p0, Lg4/i;->a:Lg4/g;

    return-object p1
.end method

###### Class g4.i.a (g4.i$a)
.class public abstract Lg4/i$a;
.super Lg4/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# instance fields
.field public final d:I

.field public final e:J

.field public final f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lg4/i$d;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lg4/g;JJIJLjava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lg4/g;",
            "JJIJ",
            "Ljava/util/List<",
            "Lg4/i$d;",
            ">;)V"
        }
    .end annotation

    invoke-direct/range {p0 .. p5}, Lg4/i;-><init>(Lg4/g;JJ)V

    move-object p1, p0

    iput p6, p1, Lg4/i$a;->d:I

    iput-wide p7, p1, Lg4/i$a;->e:J

    iput-object p9, p1, Lg4/i$a;->f:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public abstract b(J)I
.end method

.method public final c(I)J
    .registers 10

    iget v0, p0, Lg4/i$a;->d:I

    iget-object v1, p0, Lg4/i$a;->f:Ljava/util/List;

    if-eqz v1, :cond_14

    sub-int/2addr p1, v0

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg4/i$d;

    iget-wide v0, p1, Lg4/i$d;->a:J

    iget-wide v2, p0, Lg4/i;->c:J

    sub-long/2addr v0, v2

    :goto_12
    move-wide v2, v0

    goto :goto_1b

    :cond_14
    sub-int/2addr p1, v0

    int-to-long v0, p1

    iget-wide v2, p0, Lg4/i$a;->e:J

    mul-long v0, v0, v2

    goto :goto_12

    :goto_1b
    const-wide/32 v4, 0xf4240

    iget-wide v6, p0, Lg4/i;->b:J

    invoke-static/range {v2 .. v7}, Lb5/r;->m(JJJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract d(Lg4/h$a;I)Lg4/g;
.end method

.method public e()Z
    .registers 2

    iget-object v0, p0, Lg4/i$a;->f:Ljava/util/List;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

###### Class g4.i.b (g4.i$b)
.class public final Lg4/i$b;
.super Lg4/i$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lg4/g;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lg4/g;JJIJLjava/util/List;Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lg4/g;",
            "JJIJ",
            "Ljava/util/List<",
            "Lg4/i$d;",
            ">;",
            "Ljava/util/List<",
            "Lg4/g;",
            ">;)V"
        }
    .end annotation

    invoke-direct/range {p0 .. p9}, Lg4/i$a;-><init>(Lg4/g;JJIJLjava/util/List;)V

    move-object p1, p0

    iput-object p10, p1, Lg4/i$b;->g:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final b(J)I
    .registers 3

    iget-object p1, p0, Lg4/i$b;->g:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget p2, p0, Lg4/i$a;->d:I

    add-int/2addr p1, p2

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public final d(Lg4/h$a;I)Lg4/g;
    .registers 3

    iget p1, p0, Lg4/i$a;->d:I

    sub-int/2addr p2, p1

    iget-object p1, p0, Lg4/i$b;->g:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg4/g;

    return-object p1
.end method

.method public final e()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

###### Class g4.i.c (g4.i$c)
.class public final Lg4/i$c;
.super Lg4/i$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final g:Lg4/j;

.field public final h:Lg4/j;


# direct methods
.method public constructor <init>(Lg4/g;JJIJLjava/util/List;Lg4/j;Lg4/j;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lg4/g;",
            "JJIJ",
            "Ljava/util/List<",
            "Lg4/i$d;",
            ">;",
            "Lg4/j;",
            "Lg4/j;",
            ")V"
        }
    .end annotation

    invoke-direct/range {p0 .. p9}, Lg4/i$a;-><init>(Lg4/g;JJIJLjava/util/List;)V

    move-object p1, p0

    iput-object p10, p1, Lg4/i$c;->g:Lg4/j;

    iput-object p11, p1, Lg4/i$c;->h:Lg4/j;

    return-void
.end method


# virtual methods
.method public final a(Lg4/h;)Lg4/g;
    .registers 14

    iget-object v0, p0, Lg4/i$c;->g:Lg4/j;

    if-eqz v0, :cond_1b

    iget-object p1, p1, Lg4/h;->a:Le4/o;

    iget-object v5, p1, Le4/o;->a:Ljava/lang/String;

    iget v2, p1, Le4/o;->c:I

    const-wide/16 v3, 0x0

    const/4 v1, 0x0

    invoke-virtual/range {v0 .. v5}, Lg4/j;->a(IIJLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v6, Lg4/g;

    const-wide/16 v8, 0x0

    const-wide/16 v10, -0x1

    invoke-direct/range {v6 .. v11}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    return-object v6

    :cond_1b
    iget-object p1, p0, Lg4/i;->a:Lg4/g;

    return-object p1
.end method

.method public final b(J)I
    .registers 8

    iget v0, p0, Lg4/i$a;->d:I

    iget-object v1, p0, Lg4/i$a;->f:Ljava/util/List;

    if-eqz v1, :cond_e

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    return p1

    :cond_e
    const-wide/16 v1, -0x1

    cmp-long v3, p1, v1

    if-nez v3, :cond_16

    const/4 p1, -0x1

    return p1

    :cond_16
    iget-wide v1, p0, Lg4/i$a;->e:J

    const-wide/32 v3, 0xf4240

    mul-long v1, v1, v3

    iget-wide v3, p0, Lg4/i;->b:J

    div-long/2addr v1, v3

    sget v3, Lb5/r;->a:I

    add-long/2addr p1, v1

    const-wide/16 v3, 0x1

    sub-long/2addr p1, v3

    div-long/2addr p1, v1

    long-to-int p2, p1

    add-int/2addr v0, p2

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final d(Lg4/h$a;I)Lg4/g;
    .registers 17

    iget v0, p0, Lg4/i$a;->d:I

    iget-object v1, p0, Lg4/i$a;->f:Ljava/util/List;

    if-eqz v1, :cond_12

    sub-int v0, p2, v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg4/i$d;

    iget-wide v0, v0, Lg4/i$d;->a:J

    :goto_10
    move-wide v5, v0

    goto :goto_1a

    :cond_12
    sub-int v0, p2, v0

    int-to-long v0, v0

    iget-wide v2, p0, Lg4/i$a;->e:J

    mul-long v0, v0, v2

    goto :goto_10

    :goto_1a
    iget-object p1, p1, Lg4/h;->a:Le4/o;

    iget-object v7, p1, Le4/o;->a:Ljava/lang/String;

    iget v4, p1, Le4/o;->c:I

    iget-object v2, p0, Lg4/i$c;->h:Lg4/j;

    move/from16 v3, p2

    invoke-virtual/range {v2 .. v7}, Lg4/j;->a(IIJLjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v8, Lg4/g;

    const-wide/16 v10, 0x0

    const-wide/16 v12, -0x1

    invoke-direct/range {v8 .. v13}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    return-object v8
.end method

###### Class g4.i.d (g4.i$d)
.class public final Lg4/i$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public a:J

.field public b:J

###### Class g4.i.e (g4.i$e)
.class public final Lg4/i$e;
.super Lg4/i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final d:J

.field public final e:J


# direct methods
.method public constructor <init>()V
    .registers 11

    const-wide/16 v6, 0x0

    const-wide/16 v8, -0x1

    const/4 v1, 0x0

    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lg4/i$e;-><init>(Lg4/g;JJJJ)V

    return-void
.end method

.method public constructor <init>(Lg4/g;JJJJ)V
    .registers 10

    invoke-direct/range {p0 .. p5}, Lg4/i;-><init>(Lg4/g;JJ)V

    move-object p1, p0

    iput-wide p6, p1, Lg4/i$e;->d:J

    iput-wide p8, p1, Lg4/i$e;->e:J

    return-void
.end method
