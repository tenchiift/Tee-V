###### Class t4.c (t4.c)
.class public final Lt4/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Lt4/c$a;

.field public final c:[Lt4/c$b;

.field public final d:J


# direct methods
.method public constructor <init>(JJJZLt4/c$a;[Lt4/c$b;)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p7, p0, Lt4/c;->a:Z

    iput-object p8, p0, Lt4/c;->b:Lt4/c$a;

    iput-object p9, p0, Lt4/c;->c:[Lt4/c$b;

    const-wide/16 p7, 0x0

    cmp-long p9, p5, p7

    if-nez p9, :cond_11

    move-wide p5, p1

    goto :goto_1a

    :cond_11
    const-wide/32 v2, 0xf4240

    move-wide v4, p1

    move-wide v0, p5

    invoke-static/range {v0 .. v5}, Lb5/r;->m(JJJ)J

    move-wide p5, v4

    :goto_1a
    cmp-long p1, p3, p7

    if-nez p1, :cond_21

    const-wide/16 p1, -0x1

    goto :goto_29

    :cond_21
    move-wide p1, p3

    const-wide/32 p3, 0xf4240

    invoke-static/range {p1 .. p6}, Lb5/r;->m(JJJ)J

    move-result-wide p1

    :goto_29
    iput-wide p1, p0, Lt4/c;->d:J

    return-void
.end method

###### Class t4.c.a (t4.c$a)
.class public final Lt4/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/UUID;

.field public final b:[B


# direct methods
.method public constructor <init>(Ljava/util/UUID;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/c$a;->a:Ljava/util/UUID;

    iput-object p2, p0, Lt4/c$a;->b:[B

    return-void
.end method

###### Class t4.c.b (t4.c$b)
.class public final Lt4/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:J

.field public final c:[Lt4/c$c;

.field public final d:I

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final h:[J

.field public final i:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IJ[Lt4/c$c;Ljava/util/ArrayList;J)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/c$b;->e:Ljava/lang/String;

    iput-object p2, p0, Lt4/c$b;->f:Ljava/lang/String;

    iput p3, p0, Lt4/c$b;->a:I

    iput-wide p4, p0, Lt4/c$b;->b:J

    iput-object p6, p0, Lt4/c$b;->c:[Lt4/c$c;

    invoke-virtual {p7}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lt4/c$b;->d:I

    iput-object p7, p0, Lt4/c$b;->g:Ljava/util/List;

    const-wide/32 v2, 0xf4240

    move-wide v4, p4

    move-wide v0, p8

    invoke-static/range {v0 .. v5}, Lb5/r;->m(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Lt4/c$b;->i:J

    invoke-virtual {p7}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p2, p1, [J

    const-wide/32 p3, 0xf4240

    const-wide/16 p5, 0x0

    const/4 p8, 0x0

    cmp-long p9, v4, p3

    if-ltz p9, :cond_4a

    rem-long v0, v4, p3

    cmp-long v2, v0, p5

    if-nez v2, :cond_4a

    div-long p4, v4, p3

    :goto_38
    if-ge p8, p1, :cond_7e

    invoke-virtual {p7, p8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    div-long/2addr v0, p4

    aput-wide v0, p2, p8

    add-int/lit8 p8, p8, 0x1

    goto :goto_38

    :cond_4a
    if-gez p9, :cond_66

    rem-long v0, p3, v4

    cmp-long p9, v0, p5

    if-nez p9, :cond_66

    div-long/2addr p3, v4

    :goto_53
    if-ge p8, p1, :cond_7e

    invoke-virtual {p7, p8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Long;

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide p5

    mul-long p5, p5, p3

    aput-wide p5, p2, p8

    add-int/lit8 p8, p8, 0x1

    goto :goto_53

    :cond_66
    long-to-double p3, p3

    long-to-double p5, v4

    div-double/2addr p3, p5

    :goto_69
    if-ge p8, p1, :cond_7e

    invoke-virtual {p7, p8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/Long;

    invoke-virtual {p5}, Ljava/lang/Long;->longValue()J

    move-result-wide p5

    long-to-double p5, p5

    mul-double p5, p5, p3

    double-to-long p5, p5

    aput-wide p5, p2, p8

    add-int/lit8 p8, p8, 0x1

    goto :goto_69

    :cond_7e
    iput-object p2, p0, Lt4/c$b;->h:[J

    return-void
.end method


# virtual methods
.method public final a(I)J
    .registers 6

    iget v0, p0, Lt4/c$b;->d:I

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_9

    iget-wide v0, p0, Lt4/c$b;->i:J

    return-wide v0

    :cond_9
    add-int/lit8 v0, p1, 0x1

    iget-object v1, p0, Lt4/c$b;->h:[J

    aget-wide v2, v1, v0

    aget-wide v0, v1, p1

    sub-long/2addr v2, v0

    return-wide v2
.end method

###### Class t4.c.C0359c (t4.c$c)
.class public final Lt4/c$c;
.super Ljava/lang/Object;

# interfaces
.implements Le4/q;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Le4/o;

.field public final b:[[B


# direct methods
.method public constructor <init>(IILjava/lang/String;[[BIIIILjava/lang/String;)V
    .registers 21

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lt4/c$c;->b:[[B

    new-instance v0, Le4/o;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v5, -0x40800000    # -1.0f

    const/4 v10, 0x0

    move v8, p2

    move-object v2, p3

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v7, p7

    move/from16 v6, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v10}, Le4/o;-><init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lt4/c$c;->a:Le4/o;

    return-void
.end method


# virtual methods
.method public final getFormat()Le4/o;
    .registers 2

    iget-object v0, p0, Lt4/c$c;->a:Le4/o;

    return-object v0
.end method
