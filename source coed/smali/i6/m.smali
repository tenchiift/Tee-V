###### Class i6.m (i6.m)
.class public abstract Li6/m;
.super Li6/e;


# instance fields
.field public final j:J


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJ)V
    .registers 23

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    invoke-direct/range {v0 .. v10}, Li6/e;-><init>(Lc7/i;Lc7/l;ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-wide/from16 p1, p10

    iput-wide p1, p0, Li6/m;->j:J

    return-void
.end method


# virtual methods
.method public c()J
    .registers 6

    iget-wide v0, p0, Li6/m;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    return-wide v0

    :cond_c
    return-wide v2
.end method

.method public abstract d()Z
.end method
