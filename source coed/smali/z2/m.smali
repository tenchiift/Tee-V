###### Class z2.m (z2.m)
.class public final Lz2/m;
.super Lvd/n;


# static fields
.field public static final b:Lvd/h;


# instance fields
.field public final a:Lvd/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "0021F904"

    invoke-static {v0}, Lvd/h$a;->b(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lz2/m;->b:Lvd/h;

    return-void
.end method

.method public constructor <init>(Lvd/g;)V
    .registers 2

    invoke-direct {p0, p1}, Lvd/n;-><init>(Lvd/i0;)V

    new-instance p1, Lvd/e;

    invoke-direct {p1}, Lvd/e;-><init>()V

    iput-object p1, p0, Lz2/m;->a:Lvd/e;

    return-void
.end method


# virtual methods
.method public final a(J)Z
    .registers 8

    iget-object v0, p0, Lz2/m;->a:Lvd/e;

    iget-wide v1, v0, Lvd/e;->b:J

    const/4 v3, 0x1

    cmp-long v4, v1, p1

    if-ltz v4, :cond_a

    return v3

    :cond_a
    sub-long/2addr p1, v1

    invoke-super {p0, v0, p1, p2}, Lvd/n;->read(Lvd/e;J)J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-nez v2, :cond_14

    return v3

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method public final read(Lvd/e;J)J
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    invoke-virtual {v0, v2, v3}, Lz2/m;->a(J)Z

    iget-object v4, v0, Lz2/m;->a:Lvd/e;

    iget-wide v5, v4, Lvd/e;->b:J

    const-wide/16 v9, 0x0

    cmp-long v11, v5, v9

    if-nez v11, :cond_1c

    cmp-long v1, v2, v9

    if-nez v1, :cond_18

    return-wide v9

    :cond_18
    const-wide/16 v22, -0x1

    goto/16 :goto_be

    :cond_1c
    move-wide v5, v9

    :goto_1d
    const-wide/16 v11, -0x1

    :goto_1f
    sget-object v13, Lz2/m;->b:Lvd/h;

    iget-object v14, v13, Lvd/h;->a:[B

    const/4 v15, 0x0

    aget-byte v17, v14, v15

    const-wide/16 v22, -0x1

    const-wide/16 v7, 0x1

    add-long v18, v11, v7

    const-wide v20, 0x7fffffffffffffffL

    iget-object v11, v0, Lz2/m;->a:Lvd/e;

    move-object/from16 v16, v11

    invoke-virtual/range {v16 .. v21}, Lvd/e;->indexOf(BJJ)J

    move-result-wide v11

    cmp-long v14, v11, v22

    if-eqz v14, :cond_53

    iget-object v15, v13, Lvd/h;->a:[B

    array-length v15, v15

    move-wide/from16 v17, v9

    int-to-long v9, v15

    invoke-virtual {v0, v9, v10}, Lz2/m;->a(J)Z

    move-result v9

    if-eqz v9, :cond_50

    invoke-virtual {v4, v11, v12, v13}, Lvd/e;->M(JLvd/h;)Z

    move-result v9

    if-eqz v9, :cond_50

    goto :goto_55

    :cond_50
    move-wide/from16 v9, v17

    goto :goto_1f

    :cond_53
    move-wide/from16 v17, v9

    :goto_55
    if-eqz v14, :cond_a5

    const/4 v9, 0x4

    int-to-long v9, v9

    add-long/2addr v11, v9

    invoke-virtual {v4, v1, v11, v12}, Lvd/e;->read(Lvd/e;J)J

    move-result-wide v9

    cmp-long v11, v9, v17

    if-gez v11, :cond_64

    move-wide/from16 v9, v17

    :cond_64
    add-long/2addr v5, v9

    const-wide/16 v9, 0x5

    invoke-virtual {v0, v9, v10}, Lz2/m;->a(J)Z

    move-result v9

    if-eqz v9, :cond_a1

    const-wide/16 v9, 0x4

    invoke-virtual {v4, v9, v10}, Lvd/e;->i(J)B

    move-result v9

    if-eqz v9, :cond_76

    goto :goto_a1

    :cond_76
    const-wide/16 v9, 0x2

    invoke-virtual {v4, v9, v10}, Lvd/e;->i(J)B

    move-result v9

    and-int/lit16 v9, v9, 0xff

    shl-int/lit8 v9, v9, 0x8

    invoke-virtual {v4, v7, v8}, Lvd/e;->i(J)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v7, v9

    const/4 v8, 0x2

    if-ge v7, v8, :cond_a1

    move-wide/from16 v7, v17

    invoke-virtual {v4, v7, v8}, Lvd/e;->i(J)B

    move-result v9

    invoke-virtual {v1, v9}, Lvd/e;->r(I)V

    const/16 v7, 0xa

    invoke-virtual {v1, v7}, Lvd/e;->r(I)V

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Lvd/e;->r(I)V

    const-wide/16 v7, 0x3

    invoke-virtual {v4, v7, v8}, Lvd/e;->skip(J)V

    :cond_a1
    :goto_a1
    const-wide/16 v9, 0x0

    goto/16 :goto_1d

    :cond_a5
    cmp-long v7, v5, v2

    if-gez v7, :cond_b8

    sub-long/2addr v2, v5

    invoke-virtual {v4, v1, v2, v3}, Lvd/e;->read(Lvd/e;J)J

    move-result-wide v7

    const-wide/16 v17, 0x0

    cmp-long v1, v7, v17

    if-gez v1, :cond_b6

    move-wide/from16 v7, v17

    :cond_b6
    add-long/2addr v5, v7

    goto :goto_ba

    :cond_b8
    const-wide/16 v17, 0x0

    :goto_ba
    cmp-long v1, v5, v17

    if-nez v1, :cond_bf

    :goto_be
    return-wide v22

    :cond_bf
    return-wide v5
.end method
