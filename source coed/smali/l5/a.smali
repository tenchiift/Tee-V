###### Class l5.a (l5.a)
.class public abstract Ll5/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ll5/a$a;

.field public final b:Ll5/a$f;

.field public c:Ll5/a$c;

.field public final d:I


# direct methods
.method public constructor <init>(Ll5/a$d;Ll5/a$f;JJJJJI)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ll5/a;->b:Ll5/a$f;

    iput p13, p0, Ll5/a;->d:I

    move-object p2, p1

    new-instance p1, Ll5/a$a;

    invoke-direct/range {p1 .. p12}, Ll5/a$a;-><init>(Ll5/a$d;JJJJJ)V

    iput-object p1, p0, Ll5/a;->a:Ll5/a$a;

    return-void
.end method

.method public static b(Ll5/i;JLl5/t;)I
    .registers 6

    invoke-interface {p0}, Ll5/i;->getPosition()J

    move-result-wide v0

    cmp-long p0, p1, v0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    iput-wide p1, p3, Ll5/t;->a:J

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a(Ll5/i;Ll5/t;)I
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    :goto_6
    iget-object v3, v0, Ll5/a;->c:Ll5/a$c;

    invoke-static {v3}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-wide v4, v3, Ll5/a$c;->f:J

    iget-wide v6, v3, Ll5/a$c;->g:J

    iget-wide v8, v3, Ll5/a$c;->h:J

    sub-long/2addr v6, v4

    iget v10, v0, Ll5/a;->d:I

    int-to-long v10, v10

    const/4 v12, 0x0

    iget-object v13, v0, Ll5/a;->b:Ll5/a$f;

    cmp-long v14, v6, v10

    if-gtz v14, :cond_26

    iput-object v12, v0, Ll5/a;->c:Ll5/a$c;

    invoke-interface {v13}, Ll5/a$f;->b()V

    invoke-static {v1, v4, v5, v2}, Ll5/a;->b(Ll5/i;JLl5/t;)I

    move-result v1

    return v1

    :cond_26
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v4

    sub-long v4, v8, v4

    const-wide/16 v6, 0x0

    cmp-long v10, v4, v6

    if-ltz v10, :cond_c6

    const-wide/32 v10, 0x40000

    cmp-long v14, v4, v10

    if-gtz v14, :cond_c6

    long-to-int v5, v4

    invoke-interface {v1, v5}, Ll5/i;->n(I)V

    invoke-interface {v1}, Ll5/i;->d()V

    iget-wide v4, v3, Ll5/a$c;->b:J

    invoke-interface {v13, v1, v4, v5}, Ll5/a$f;->a(Ll5/i;J)Ll5/a$e;

    move-result-object v4

    iget v5, v4, Ll5/a$e;->a:I

    iget-wide v14, v4, Ll5/a$e;->b:J

    move-wide/from16 v16, v6

    iget-wide v6, v4, Ll5/a$e;->c:J

    const/4 v4, -0x3

    if-eq v5, v4, :cond_bc

    const/4 v4, -0x2

    if-eq v5, v4, :cond_9d

    const/4 v4, -0x1

    if-eq v5, v4, :cond_7d

    if-nez v5, :cond_75

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v3

    sub-long v3, v6, v3

    cmp-long v5, v3, v16

    if-ltz v5, :cond_6b

    cmp-long v5, v3, v10

    if-gtz v5, :cond_6b

    long-to-int v4, v3

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    :cond_6b
    iput-object v12, v0, Ll5/a;->c:Ll5/a$c;

    invoke-interface {v13}, Ll5/a$f;->b()V

    invoke-static {v1, v6, v7, v2}, Ll5/a;->b(Ll5/i;JLl5/t;)I

    move-result v1

    return v1

    :cond_75
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid case"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7d
    iput-wide v14, v3, Ll5/a$c;->e:J

    iput-wide v6, v3, Ll5/a$c;->g:J

    move-wide/from16 v16, v14

    iget-wide v14, v3, Ll5/a$c;->b:J

    iget-wide v4, v3, Ll5/a$c;->d:J

    iget-wide v8, v3, Ll5/a$c;->f:J

    iget-wide v10, v3, Ll5/a$c;->c:J

    move-wide/from16 v22, v6

    move-wide/from16 v20, v8

    move-wide/from16 v24, v10

    move-wide/from16 v18, v16

    move-wide/from16 v16, v4

    invoke-static/range {v14 .. v25}, Ll5/a$c;->a(JJJJJJ)J

    move-result-wide v4

    iput-wide v4, v3, Ll5/a$c;->h:J

    goto/16 :goto_6

    :cond_9d
    move-wide v4, v14

    iput-wide v4, v3, Ll5/a$c;->d:J

    iput-wide v6, v3, Ll5/a$c;->f:J

    iget-wide v14, v3, Ll5/a$c;->b:J

    iget-wide v8, v3, Ll5/a$c;->e:J

    iget-wide v10, v3, Ll5/a$c;->g:J

    iget-wide v12, v3, Ll5/a$c;->c:J

    move-wide/from16 v16, v4

    move-wide/from16 v20, v6

    move-wide/from16 v18, v8

    move-wide/from16 v22, v10

    move-wide/from16 v24, v12

    invoke-static/range {v14 .. v25}, Ll5/a$c;->a(JJJJJJ)J

    move-result-wide v4

    iput-wide v4, v3, Ll5/a$c;->h:J

    goto/16 :goto_6

    :cond_bc
    iput-object v12, v0, Ll5/a;->c:Ll5/a$c;

    invoke-interface {v13}, Ll5/a$f;->b()V

    invoke-static {v1, v8, v9, v2}, Ll5/a;->b(Ll5/i;JLl5/t;)I

    move-result v1

    return v1

    :cond_c6
    invoke-static {v1, v8, v9, v2}, Ll5/a;->b(Ll5/i;JLl5/t;)I

    move-result v1

    return v1
.end method

.method public final c(J)V
    .registers 19

    move-object/from16 v0, p0

    move-wide/from16 v2, p1

    iget-object v1, v0, Ll5/a;->c:Ll5/a$c;

    if-eqz v1, :cond_f

    iget-wide v4, v1, Ll5/a$c;->a:J

    cmp-long v1, v4, v2

    if-nez v1, :cond_f

    return-void

    :cond_f
    new-instance v1, Ll5/a$c;

    iget-object v4, v0, Ll5/a;->a:Ll5/a$a;

    iget-object v5, v4, Ll5/a$a;->a:Ll5/a$d;

    invoke-interface {v5, v2, v3}, Ll5/a$d;->a(J)J

    move-result-wide v5

    move-wide v8, v5

    iget-wide v6, v4, Ll5/a$a;->c:J

    move-wide v10, v8

    iget-wide v8, v4, Ll5/a$a;->d:J

    move-wide v12, v10

    iget-wide v10, v4, Ll5/a$a;->e:J

    iget-wide v4, v4, Ll5/a$a;->f:J

    move-wide v14, v12

    move-wide v12, v4

    move-wide v4, v14

    invoke-direct/range {v1 .. v13}, Ll5/a$c;-><init>(JJJJJJ)V

    iput-object v1, v0, Ll5/a;->c:Ll5/a$c;

    return-void
.end method

###### Class l5.a.C0270a (l5.a$a)
.class public final Ll5/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/u;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ll5/a$d;

.field public final b:J

.field public final c:J

.field public final d:J

.field public final e:J

.field public final f:J


# direct methods
.method public constructor <init>(Ll5/a$d;JJJJJ)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll5/a$a;->a:Ll5/a$d;

    iput-wide p2, p0, Ll5/a$a;->b:J

    iput-wide p4, p0, Ll5/a$a;->c:J

    iput-wide p6, p0, Ll5/a$a;->d:J

    iput-wide p8, p0, Ll5/a$a;->e:J

    iput-wide p10, p0, Ll5/a$a;->f:J

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Ll5/a$a;->b:J

    return-wide v0
.end method

.method public final g(J)Ll5/u$a;
    .registers 16

    iget-object v0, p0, Ll5/a$a;->a:Ll5/a$d;

    invoke-interface {v0, p1, p2}, Ll5/a$d;->a(J)J

    move-result-wide v1

    iget-wide v9, p0, Ll5/a$a;->e:J

    iget-wide v11, p0, Ll5/a$a;->f:J

    const-wide/16 v3, 0x0

    iget-wide v5, p0, Ll5/a$a;->c:J

    iget-wide v7, p0, Ll5/a$a;->d:J

    invoke-static/range {v1 .. v12}, Ll5/a$c;->a(JJJJJJ)J

    move-result-wide v0

    new-instance v2, Ll5/u$a;

    new-instance v3, Ll5/v;

    invoke-direct {v3, p1, p2, v0, v1}, Ll5/v;-><init>(JJ)V

    invoke-direct {v2, v3, v3}, Ll5/u$a;-><init>(Ll5/v;Ll5/v;)V

    return-object v2
.end method

###### Class l5.a.b (l5.a$b)
.class public final Ll5/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/a$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final a(J)J
    .registers 3

    return-wide p1
.end method

###### Class l5.a.c (l5.a$c)
.class public final Ll5/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:J

.field public final b:J

.field public final c:J

.field public d:J

.field public e:J

.field public f:J

.field public g:J

.field public h:J


# direct methods
.method public constructor <init>(JJJJJJ)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ll5/a$c;->a:J

    iput-wide p3, p0, Ll5/a$c;->b:J

    move-wide p1, p3

    const-wide/16 p3, 0x0

    iput-wide p3, p0, Ll5/a$c;->d:J

    iput-wide p5, p0, Ll5/a$c;->e:J

    iput-wide p7, p0, Ll5/a$c;->f:J

    iput-wide p9, p0, Ll5/a$c;->g:J

    iput-wide p11, p0, Ll5/a$c;->c:J

    invoke-static/range {p1 .. p12}, Ll5/a$c;->a(JJJJJJ)J

    move-result-wide p1

    iput-wide p1, p0, Ll5/a$c;->h:J

    return-void
.end method

.method public static a(JJJJJJ)J
    .registers 19

    const-wide/16 v0, 0x1

    add-long v2, p6, v0

    cmp-long v4, v2, p8

    if-gez v4, :cond_2e

    add-long v2, p2, v0

    cmp-long v4, v2, p4

    if-ltz v4, :cond_f

    goto :goto_2e

    :cond_f
    sub-long v2, p0, p2

    sub-long v4, p8, p6

    long-to-float v4, v4

    sub-long v5, p4, p2

    long-to-float v5, v5

    div-float/2addr v4, v5

    long-to-float v2, v2

    mul-float v2, v2, v4

    float-to-long v2, v2

    const-wide/16 v4, 0x14

    div-long v4, v2, v4

    add-long/2addr v2, p6

    sub-long v2, v2, p10

    sub-long/2addr v2, v4

    sub-long v0, p8, v0

    move-wide p2, p6

    move-wide p4, v0

    move-wide p0, v2

    invoke-static/range {p0 .. p5}, Ld7/j0;->l(JJJ)J

    move-result-wide v0

    return-wide v0

    :cond_2e
    :goto_2e
    return-wide p6
.end method

###### Class l5.a.d (l5.a$d)
.class public interface abstract Ll5/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract a(J)J
.end method

###### Class l5.a.e (l5.a$e)
.class public final Ll5/a$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# static fields
.field public static final d:Ll5/a$e;


# instance fields
.field public final a:I

.field public final b:J

.field public final c:J


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Ll5/a$e;

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v4, -0x1

    const/4 v1, -0x3

    invoke-direct/range {v0 .. v5}, Ll5/a$e;-><init>(IJJ)V

    sput-object v0, Ll5/a$e;->d:Ll5/a$e;

    return-void
.end method

.method public constructor <init>(IJJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll5/a$e;->a:I

    iput-wide p2, p0, Ll5/a$e;->b:J

    iput-wide p4, p0, Ll5/a$e;->c:J

    return-void
.end method

###### Class l5.a.f (l5.a$f)
.class public interface abstract Ll5/a$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract a(Ll5/i;J)Ll5/a$e;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract b()V
.end method
