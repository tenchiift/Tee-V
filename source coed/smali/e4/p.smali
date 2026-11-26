###### Class e4.p (e4.p)
.class public interface abstract Le4/p;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Ljava/util/List;J[Le4/o;Le4/p$b;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Le4/s;",
            ">;J[",
            "Le4/o;",
            "Le4/p$b;",
            ")V"
        }
    .end annotation
.end method

###### Class e4.p.a (e4.p$a)
.class public final Le4/p$a;
.super Ljava/lang/Object;

# interfaces
.implements Le4/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:La5/j;

.field public final b:J

.field public final c:J

.field public final d:J


# direct methods
.method public constructor <init>(La5/j;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/p$a;->a:La5/j;

    const/16 p1, 0x2710

    int-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    iput-wide v0, p0, Le4/p$a;->b:J

    const/16 p1, 0x61a8

    int-to-long v0, p1

    mul-long v0, v0, v2

    iput-wide v0, p0, Le4/p$a;->c:J

    iput-wide v0, p0, Le4/p$a;->d:J

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;J[Le4/o;Le4/p$b;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Le4/s;",
            ">;J[",
            "Le4/o;",
            "Le4/p$b;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_12

    const-wide/16 v6, 0x0

    goto :goto_21

    :cond_12
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le4/s;

    iget-wide v6, v4, Le4/s;->h:J

    sub-long v6, v6, p2

    :goto_21
    iget-object v4, v3, Le4/p$b;->c:Le4/o;

    iget-object v8, v0, Le4/p$a;->a:La5/j;

    invoke-virtual {v8}, La5/j;->a()J

    move-result-wide v8

    const-wide/16 v10, -0x1

    cmp-long v12, v8, v10

    if-nez v12, :cond_34

    const v8, 0xc3500

    int-to-long v8, v8

    goto :goto_3a

    :cond_34
    long-to-float v8, v8

    const/high16 v9, 0x3f400000    # 0.75f

    mul-float v8, v8, v9

    float-to-long v8, v8

    :goto_3a
    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_3c
    array-length v12, v2

    if-ge v11, v12, :cond_4c

    aget-object v12, v2, v11

    iget v13, v12, Le4/o;->c:I

    int-to-long v13, v13

    cmp-long v15, v13, v8

    if-gtz v15, :cond_49

    goto :goto_50

    :cond_49
    add-int/lit8 v11, v11, 0x1

    goto :goto_3c

    :cond_4c
    array-length v8, v2

    sub-int/2addr v8, v5

    aget-object v12, v2, v8

    :goto_50
    if-eqz v12, :cond_5c

    if-eqz v4, :cond_5c

    iget v2, v12, Le4/o;->c:I

    iget v8, v4, Le4/o;->c:I

    if-le v2, v8, :cond_5c

    const/4 v2, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v2, 0x0

    :goto_5d
    if-eqz v12, :cond_68

    if-eqz v4, :cond_68

    iget v8, v12, Le4/o;->c:I

    iget v9, v4, Le4/o;->c:I

    if-ge v8, v9, :cond_68

    const/4 v10, 0x1

    :cond_68
    if-eqz v2, :cond_a9

    iget-wide v8, v0, Le4/p$a;->b:J

    cmp-long v2, v6, v8

    if-gez v2, :cond_71

    goto :goto_b3

    :cond_71
    iget-wide v8, v0, Le4/p$a;->d:J

    cmp-long v2, v6, v8

    if-ltz v2, :cond_b4

    :goto_77
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v5, v2, :cond_b4

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le4/s;

    iget-wide v6, v2, Le4/s;->g:J

    sub-long v6, v6, p2

    cmp-long v10, v6, v8

    if-ltz v10, :cond_a6

    iget-object v2, v2, Le4/c;->c:Le4/o;

    iget v6, v2, Le4/o;->c:I

    iget v7, v12, Le4/o;->c:I

    if-ge v6, v7, :cond_a6

    iget v6, v2, Le4/o;->e:I

    iget v7, v12, Le4/o;->e:I

    if-ge v6, v7, :cond_a6

    const/16 v7, 0x2d0

    if-ge v6, v7, :cond_a6

    iget v2, v2, Le4/o;->d:I

    const/16 v6, 0x500

    if-ge v2, v6, :cond_a6

    iput v5, v3, Le4/p$b;->a:I

    goto :goto_b4

    :cond_a6
    add-int/lit8 v5, v5, 0x1

    goto :goto_77

    :cond_a9
    if-eqz v10, :cond_b4

    if-eqz v4, :cond_b4

    iget-wide v1, v0, Le4/p$a;->c:J

    cmp-long v5, v6, v1

    if-ltz v5, :cond_b4

    :goto_b3
    move-object v12, v4

    :cond_b4
    :goto_b4
    if-eqz v4, :cond_bb

    if-eq v12, v4, :cond_bb

    const/4 v1, 0x3

    iput v1, v3, Le4/p$b;->b:I

    :cond_bb
    iput-object v12, v3, Le4/p$b;->c:Le4/o;

    return-void
.end method

###### Class e4.p.b (e4.p$b)
.class public final Le4/p$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:Le4/o;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Le4/p$b;->b:I

    return-void
.end method
