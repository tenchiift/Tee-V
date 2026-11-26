###### Class qg.a (qg.a)
.class public final Lqg/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/lang/Integer;

.field public final c:Ljava/lang/Double;

.field public final d:Ljava/lang/Integer;

.field public final e:Ljava/lang/Integer;

.field public final f:Ljava/lang/Integer;

.field public final g:Ljava/lang/Integer;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/Long;


# direct methods
.method public synthetic constructor <init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V
    .registers 22

    and-int/lit8 v0, p8, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v3, v1

    goto :goto_8

    :cond_7
    move-object v3, p1

    :goto_8
    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_e

    move-object v4, v1

    goto :goto_f

    :cond_e
    move-object v4, p2

    :goto_f
    and-int/lit8 p1, p8, 0x4

    if-eqz p1, :cond_15

    move-object v5, v1

    goto :goto_17

    :cond_15
    move-object/from16 v5, p3

    :goto_17
    and-int/lit8 p1, p8, 0x8

    if-eqz p1, :cond_1d

    move-object v6, v1

    goto :goto_1f

    :cond_1d
    move-object/from16 v6, p4

    :goto_1f
    and-int/lit8 p1, p8, 0x10

    if-eqz p1, :cond_25

    move-object v7, v1

    goto :goto_27

    :cond_25
    move-object/from16 v7, p5

    :goto_27
    and-int/lit8 p1, p8, 0x20

    if-eqz p1, :cond_2d

    move-object v8, v1

    goto :goto_2f

    :cond_2d
    move-object/from16 v8, p6

    :goto_2f
    and-int/lit8 p1, p8, 0x40

    if-eqz p1, :cond_35

    move-object v9, v1

    goto :goto_37

    :cond_35
    move-object/from16 v9, p7

    :goto_37
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v12}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V

    return-void
.end method

.method public constructor <init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqg/a;->a:Lcc/j;

    iput-object p2, p0, Lqg/a;->b:Ljava/lang/Integer;

    iput-object p3, p0, Lqg/a;->c:Ljava/lang/Double;

    iput-object p4, p0, Lqg/a;->d:Ljava/lang/Integer;

    iput-object p5, p0, Lqg/a;->e:Ljava/lang/Integer;

    iput-object p6, p0, Lqg/a;->f:Ljava/lang/Integer;

    iput-object p7, p0, Lqg/a;->g:Ljava/lang/Integer;

    iput-object p8, p0, Lqg/a;->h:Ljava/lang/String;

    iput-object p9, p0, Lqg/a;->i:Ljava/lang/String;

    iput-object p10, p0, Lqg/a;->j:Ljava/lang/Long;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lkg/g3;->w3:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const-string v4, "hd"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const-string v6, "num"

    if-nez v5, :cond_1d

    invoke-static {v2, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :cond_1d
    :goto_1d
    if-nez v2, :cond_22

    const-string v1, ""

    return-object v1

    :cond_22
    sget-boolean v5, Lvh/m1;->a:Z

    iget-object v5, v0, Lqg/a;->a:Lcc/j;

    if-eqz v5, :cond_f5

    iget-object v8, v5, Lcc/j;->a:Ljava/lang/Object;

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-lt v9, v3, :cond_f5

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    if-ge v9, v3, :cond_40

    goto/16 :goto_f5

    :cond_40
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b

    sget-object v8, Lqg/b;->a:[I

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Lqg/b;->d(I)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_58
    move-object v8, v5

    goto/16 :goto_f6

    :cond_5b
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f5

    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x500

    if-ne v9, v10, :cond_7a

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x2d0

    if-ne v9, v10, :cond_7a

    const-string v5, "720p"

    goto :goto_58

    :cond_7a
    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x780

    if-ne v9, v10, :cond_93

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x438

    if-ne v9, v10, :cond_93

    const-string v5, "1080p"

    goto :goto_58

    :cond_93
    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0xa00

    if-ne v9, v10, :cond_ac

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x5a0

    if-ne v9, v10, :cond_ac

    const-string v5, "1440p"

    goto :goto_58

    :cond_ac
    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0xf00

    if-ne v9, v10, :cond_c5

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x870

    if-ne v9, v10, :cond_c5

    const-string v5, "2160p"

    goto :goto_58

    :cond_c5
    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x1e00

    if-ne v9, v10, :cond_df

    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    const/16 v10, 0x10e0

    if-ne v9, v10, :cond_df

    const-string v5, "4320p"

    goto/16 :goto_58

    :cond_df
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\u00d7"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_58

    :cond_f5
    :goto_f5
    const/4 v8, 0x0

    :goto_f6
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_fe

    const/4 v9, 0x0

    goto :goto_101

    :cond_fe
    iget-object v5, v0, Lqg/a;->h:Ljava/lang/String;

    move-object v9, v5

    :goto_101
    iget-object v5, v0, Lqg/a;->c:Ljava/lang/Double;

    if-eqz v5, :cond_11d

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    cmpl-double v14, v10, v12

    if-lez v14, :cond_11d

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    invoke-static {v10, v11}, La4/b;->l(D)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    move-object v10, v5

    goto :goto_11e

    :cond_11d
    const/4 v10, 0x0

    :goto_11e
    iget-object v5, v0, Lqg/a;->b:Ljava/lang/Integer;

    if-eqz v5, :cond_14f

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v11

    const/16 v12, 0x400

    if-le v11, v12, :cond_14f

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-double v13, v5

    int-to-double v11, v12

    div-double/2addr v13, v11

    div-double/2addr v13, v11

    const/16 v5, 0xa

    int-to-double v11, v5

    mul-double v13, v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->rint(D)D

    move-result-wide v13

    div-double/2addr v13, v11

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v13, v14}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v11, "Mbps"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v11, v5

    goto :goto_150

    :cond_14f
    const/4 v11, 0x0

    :goto_150
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_158

    :cond_156
    :goto_156
    const/4 v12, 0x0

    goto :goto_19f

    :cond_158
    iget-object v5, v0, Lqg/a;->d:Ljava/lang/Integer;

    if-nez v5, :cond_15d

    goto :goto_167

    :cond_15d
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v12, v3, :cond_167

    const-string v5, "mono"

    :goto_165
    move-object v12, v5

    goto :goto_19f

    :cond_167
    :goto_167
    new-instance v12, Luc/f;

    const/4 v13, 0x2

    const/4 v14, 0x5

    invoke-direct {v12, v13, v14, v3}, Luc/d;-><init>(III)V

    if-eqz v5, :cond_17b

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v12, v13}, Luc/f;->a(I)Z

    move-result v12

    if-eqz v12, :cond_17b

    goto :goto_156

    :cond_17b
    new-instance v12, Luc/f;

    const/4 v13, 0x6

    const/4 v14, 0x7

    invoke-direct {v12, v13, v14, v3}, Luc/d;-><init>(III)V

    if-eqz v5, :cond_191

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v12, v13}, Luc/f;->a(I)Z

    move-result v12

    if-eqz v12, :cond_191

    const-string v5, "5.1"

    goto :goto_165

    :cond_191
    if-nez v5, :cond_194

    goto :goto_156

    :cond_194
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v12, 0x8

    if-ne v5, v12, :cond_156

    const-string v5, "7.1"

    goto :goto_165

    :goto_19f
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1a7

    const/4 v13, 0x0

    goto :goto_1aa

    :cond_1a7
    iget-object v5, v0, Lqg/a;->i:Ljava/lang/String;

    move-object v13, v5

    :goto_1aa
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b2

    :cond_1b0
    const/4 v14, 0x0

    goto :goto_1cb

    :cond_1b2
    iget-object v5, v0, Lqg/a;->f:Ljava/lang/Integer;

    if-eqz v5, :cond_1b0

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-le v14, v3, :cond_1b0

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\ud83d\udcf9"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v14, v5

    :goto_1cb
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1d3

    :cond_1d1
    const/4 v15, 0x0

    goto :goto_1ec

    :cond_1d3
    iget-object v5, v0, Lqg/a;->e:Ljava/lang/Integer;

    if-eqz v5, :cond_1d1

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-le v15, v3, :cond_1d1

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v7, "\ud83d\udd09"

    invoke-direct {v15, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v15, v5

    :goto_1ec
    invoke-virtual {v2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1f4

    :cond_1f2
    const/4 v3, 0x0

    goto :goto_20c

    :cond_1f4
    iget-object v5, v0, Lqg/a;->g:Ljava/lang/Integer;

    if-eqz v5, :cond_1f2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-le v6, v3, :cond_1f2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\ud834\udf41"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_20c
    iget-object v5, v0, Lqg/a;->j:Ljava/lang/Long;

    if-eqz v5, :cond_252

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    const-wide/16 v17, 0x1

    cmp-long v19, v6, v17

    if-gez v19, :cond_21b

    goto :goto_252

    :cond_21b
    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_228

    const-string v7, "DVR"

    :goto_223
    move-object/from16 v16, v3

    move-object/from16 v17, v7

    goto :goto_256

    :cond_228
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const v2, 0xea60

    int-to-long v6, v2

    div-long/2addr v4, v6

    long-to-int v2, v4

    div-int/lit8 v4, v2, 0x3c

    rem-int/lit8 v2, v2, 0x3c

    const-string v5, "m"

    const-string v6, "h"

    const-string v7, "\u00ab"

    if-lez v4, :cond_246

    if-lez v2, :cond_246

    invoke-static {v7, v4, v6, v2, v5}, Landroidx/mediarouter/media/x;->c(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_244
    move-object v7, v2

    goto :goto_223

    :cond_246
    if-lez v4, :cond_24d

    invoke-static {v4, v7, v6}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_244

    :cond_24d
    invoke-static {v2, v7, v5}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_244

    :cond_252
    :goto_252
    move-object/from16 v16, v3

    const/16 v17, 0x0

    :goto_256
    filled-new-array/range {v8 .. v17}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    const v2, 0x7f04027c

    invoke-static {v2, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v5

    const v2, 0x7f040087

    invoke-static {v2, v1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v6

    const-wide v1, 0x3fd3333333333333L    # 0.3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    const/4 v8, 0x0

    const/16 v9, 0x92

    const/4 v4, 0x0

    invoke-static/range {v3 .. v9}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1
.end method
