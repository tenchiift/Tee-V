###### Class sh.k3 (sh.k3)
.class public final Lsh/k3;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lsh/p3;

.field public final c:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

.field public final d:Ljava/lang/String;

.field public final e:I

.field public f:Ljava/lang/Object;

.field public g:I

.field public h:I

.field public final i:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lng/c;",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Z

.field public final k:Z

.field public final l:Z

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:I

.field public final q:I

.field public final r:Ljava/lang/Object;

.field public final s:Lcc/n;

.field public final t:Ljava/util/concurrent/atomic/AtomicInteger;

.field public u:Lng/c;

.field public v:Z

.field public w:J


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lsh/p3;Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;)V
    .registers 20

    move-object/from16 v0, p0

    const-wide v1, 0x3fd999999999999aL    # 0.4

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-wide v2, 0x3fe199999999999aL    # 0.55

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v4, p1

    iput-object v4, v0, Lsh/k3;->a:Landroid/app/Activity;

    move-object/from16 v4, p2

    iput-object v4, v0, Lsh/k3;->b:Lsh/p3;

    move-object/from16 v4, p3

    iput-object v4, v0, Lsh/k3;->c:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    sget-object v4, Lkg/f3;->G:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    const-string v5, "sbs"

    if-nez v4, :cond_34

    move-object v4, v5

    :cond_34
    iput-object v4, v0, Lsh/k3;->d:Ljava/lang/String;

    sget-object v6, Lkg/f3;->H:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->d()I

    move-result v6

    iput v6, v0, Lsh/k3;->e:I

    sget-object v7, Ldc/v;->a:Ldc/v;

    iput-object v7, v0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v7, 0x1

    iput v7, v0, Lsh/k3;->g:I

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    iput-object v8, v0, Lsh/k3;->i:Ljava/util/HashMap;

    invoke-static {v4}, Lsh/k3$a;->a(Ljava/lang/String;)Z

    move-result v8

    iput-boolean v8, v0, Lsh/k3;->j:Z

    const/4 v9, 0x0

    if-nez v8, :cond_5f

    sget-object v8, Lkg/f3;->I:Lcg/z;

    invoke-virtual {v8}, Lcg/z;->a()Z

    move-result v8

    if-eqz v8, :cond_5f

    const/4 v8, 0x1

    goto :goto_60

    :cond_5f
    const/4 v8, 0x0

    :goto_60
    iput-boolean v8, v0, Lsh/k3;->k:Z

    invoke-static {v4}, Lsh/k3$a;->a(Ljava/lang/String;)Z

    move-result v8

    const/4 v10, 0x2

    if-eqz v8, :cond_6b

    :cond_69
    :goto_69
    const/4 v6, 0x0

    goto :goto_7b

    :cond_6b
    const-string v8, "list"

    invoke-static {v4, v8, v9}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_78

    if-ltz v6, :cond_78

    if-ge v6, v10, :cond_78

    goto :goto_69

    :cond_78
    if-eq v6, v7, :cond_69

    const/4 v6, 0x1

    :goto_7b
    iput-boolean v6, v0, Lsh/k3;->l:Z

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    const-string v8, "list_s"

    const-string v11, "card_l"

    const-string v12, "card_s"

    const-string v13, "cards_xxs"

    const-string v14, "sbs_h"

    const-string v15, "sbs_l"

    const/16 p1, 0x1

    const-string v7, "sbs_s"

    const/16 p2, 0x0

    const-string v9, "card_xs"

    sparse-switch v6, :sswitch_data_37e

    goto/16 :goto_fa

    :sswitch_9a
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a2

    goto/16 :goto_fa

    :cond_a2
    const v6, 0x7f0d003a

    goto/16 :goto_101

    :sswitch_a7
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ae

    goto :goto_fa

    :cond_ae
    const v6, 0x7f0d0041

    goto :goto_101

    :sswitch_b2
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b9

    goto :goto_fa

    :cond_b9
    const v6, 0x7f0d0040

    goto :goto_101

    :sswitch_bd
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c4

    goto :goto_fa

    :cond_c4
    const v6, 0x7f0d003f

    goto :goto_101

    :sswitch_c8
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_cf

    goto :goto_fa

    :cond_cf
    const v6, 0x7f0d003e

    goto :goto_101

    :sswitch_d3
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_da

    goto :goto_fa

    :cond_da
    const v6, 0x7f0d003b

    goto :goto_101

    :sswitch_de
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e5

    goto :goto_fa

    :cond_e5
    const v6, 0x7f0d003d

    goto :goto_101

    :sswitch_e9
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_f0

    goto :goto_fa

    :cond_f0
    const v6, 0x7f0d0039

    goto :goto_101

    :sswitch_f4
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fe

    :goto_fa
    const v6, 0x7f0d003c

    goto :goto_101

    :cond_fe
    const v6, 0x7f0d0038

    :goto_101
    iput v6, v0, Lsh/k3;->m:I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_3a4

    goto/16 :goto_17b

    :sswitch_10c
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_114

    goto/16 :goto_17b

    :cond_114
    const v6, 0x7f0d0044

    goto/16 :goto_182

    :sswitch_119
    const-string v6, "list_s2"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_123

    goto/16 :goto_17b

    :cond_123
    const v6, 0x7f0d0047

    goto/16 :goto_182

    :sswitch_128
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_12f

    goto :goto_17b

    :cond_12f
    const v6, 0x7f0d004c

    goto :goto_182

    :sswitch_133
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_13a

    goto :goto_17b

    :cond_13a
    const v6, 0x7f0d004b

    goto :goto_182

    :sswitch_13e
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_145

    goto :goto_17b

    :cond_145
    const v6, 0x7f0d004a

    goto :goto_182

    :sswitch_149
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_150

    goto :goto_17b

    :cond_150
    const v6, 0x7f0d0049

    goto :goto_182

    :sswitch_154
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_15b

    goto :goto_17b

    :cond_15b
    const v6, 0x7f0d0045

    goto :goto_182

    :sswitch_15f
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_166

    goto :goto_17b

    :cond_166
    const v6, 0x7f0d0048

    goto :goto_182

    :sswitch_16a
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_171

    goto :goto_17b

    :cond_171
    const v6, 0x7f0d0043

    goto :goto_182

    :sswitch_175
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_17f

    :goto_17b
    const v6, 0x7f0d0046

    goto :goto_182

    :cond_17f
    const v6, 0x7f0d0042

    :goto_182
    iput v6, v0, Lsh/k3;->n:I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_3ce

    goto/16 :goto_1ed

    :sswitch_18d
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_195

    goto/16 :goto_1ed

    :cond_195
    const v6, 0x7f0d0059

    goto/16 :goto_1f4

    :sswitch_19a
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1a1

    goto :goto_1ed

    :cond_1a1
    const v6, 0x7f0d0060

    goto :goto_1f4

    :sswitch_1a5
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1ac

    goto :goto_1ed

    :cond_1ac
    const v6, 0x7f0d005f

    goto :goto_1f4

    :sswitch_1b0
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1b7

    goto :goto_1ed

    :cond_1b7
    const v6, 0x7f0d005e

    goto :goto_1f4

    :sswitch_1bb
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1c2

    goto :goto_1ed

    :cond_1c2
    const v6, 0x7f0d005d

    goto :goto_1f4

    :sswitch_1c6
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1cd

    goto :goto_1ed

    :cond_1cd
    const v6, 0x7f0d005a

    goto :goto_1f4

    :sswitch_1d1
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1d8

    goto :goto_1ed

    :cond_1d8
    const v6, 0x7f0d005c

    goto :goto_1f4

    :sswitch_1dc
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1e3

    goto :goto_1ed

    :cond_1e3
    const v6, 0x7f0d0058

    goto :goto_1f4

    :sswitch_1e7
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1f1

    :goto_1ed
    const v6, 0x7f0d005b

    goto :goto_1f4

    :cond_1f1
    const v6, 0x7f0d0057

    :goto_1f4
    iput v6, v0, Lsh/k3;->o:I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_3f4

    goto/16 :goto_25f

    :sswitch_1ff
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_207

    goto/16 :goto_25f

    :cond_207
    const v6, 0x7f0d0030

    goto/16 :goto_266

    :sswitch_20c
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_213

    goto :goto_25f

    :cond_213
    const v6, 0x7f0d0036

    goto :goto_266

    :sswitch_217
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_21e

    goto :goto_25f

    :cond_21e
    const v6, 0x7f0d0035

    goto :goto_266

    :sswitch_222
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_229

    goto :goto_25f

    :cond_229
    const v6, 0x7f0d0034

    goto :goto_266

    :sswitch_22d
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_234

    goto :goto_25f

    :cond_234
    const v6, 0x7f0d0037

    goto :goto_266

    :sswitch_238
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_23f

    goto :goto_25f

    :cond_23f
    const v6, 0x7f0d0031

    goto :goto_266

    :sswitch_243
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_24a

    goto :goto_25f

    :cond_24a
    const v6, 0x7f0d0033

    goto :goto_266

    :sswitch_24e
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_255

    goto :goto_25f

    :cond_255
    const v6, 0x7f0d002f

    goto :goto_266

    :sswitch_259
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_263

    :goto_25f
    const v6, 0x7f0d0032

    goto :goto_266

    :cond_263
    const v6, 0x7f0d002e

    :goto_266
    iput v6, v0, Lsh/k3;->p:I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_41a

    goto :goto_2c3

    :sswitch_270
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_277

    goto :goto_2c3

    :cond_277
    const v4, 0x7f0d004f

    goto :goto_2ca

    :sswitch_27b
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_282

    goto :goto_2c3

    :cond_282
    const v4, 0x7f0d0055

    goto :goto_2ca

    :sswitch_286
    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_28d

    goto :goto_2c3

    :cond_28d
    const v4, 0x7f0d0054

    goto :goto_2ca

    :sswitch_291
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_298

    goto :goto_2c3

    :cond_298
    const v4, 0x7f0d0053

    goto :goto_2ca

    :sswitch_29c
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a3

    goto :goto_2c3

    :cond_2a3
    const v4, 0x7f0d0052

    goto :goto_2ca

    :sswitch_2a7
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2ae

    goto :goto_2c3

    :cond_2ae
    const v4, 0x7f0d0050

    goto :goto_2ca

    :sswitch_2b2
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b9

    goto :goto_2c3

    :cond_2b9
    const v4, 0x7f0d004e

    goto :goto_2ca

    :sswitch_2bd
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c7

    :goto_2c3
    const v4, 0x7f0d0051

    goto :goto_2ca

    :cond_2c7
    const v4, 0x7f0d004d

    :goto_2ca
    iput v4, v0, Lsh/k3;->q:I

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide v5, 0x3fe3333333333333L    # 0.6

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const/4 v6, 0x4

    new-array v7, v6, [Ljava/lang/Double;

    aput-object v1, v7, p2

    aput-object v5, v7, p1

    aput-object v3, v7, v10

    const/4 v5, 0x3

    aput-object v3, v7, v5

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide v11, 0x3fdccccccccccccdL    # 0.45

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    new-array v9, v6, [Ljava/lang/Double;

    aput-object v3, v9, p2

    aput-object v2, v9, p1

    aput-object v7, v9, v10

    aput-object v3, v9, v5

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    new-instance v9, Lcc/j;

    invoke-direct {v9, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-wide v11, 0x3fa999999999999aL    # 0.05

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    new-array v11, v6, [Ljava/lang/Double;

    aput-object v3, v11, p2

    aput-object v1, v11, p1

    aput-object v2, v11, v10

    aput-object v7, v11, v5

    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v7, Lcc/j;

    invoke-direct {v7, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-wide v11, 0x3fd6666666666666L    # 0.35

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    const-wide v11, 0x3fb999999999999aL    # 0.1

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    new-array v12, v6, [Ljava/lang/Double;

    aput-object v3, v12, p2

    aput-object v4, v12, p1

    aput-object v2, v12, v10

    aput-object v11, v12, v5

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v6, [Lcc/j;

    aput-object v8, v1, p2

    aput-object v9, v1, p1

    aput-object v7, v1, v10

    aput-object v3, v1, v5

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    iput-object v1, v0, Lsh/k3;->r:Ljava/lang/Object;

    new-instance v1, Lah/z;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Lah/z;-><init>(I)V

    new-instance v2, Lcc/n;

    invoke-direct {v2, v1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v2, v0, Lsh/k3;->s:Lcc/n;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v1, v0, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void

    nop

    :sswitch_data_37e
    .sparse-switch
        -0x5183fd03 -> :sswitch_f4
        -0x5183fcfc -> :sswitch_e9
        -0x41b6f2ee -> :sswitch_de
        -0xd8a8169 -> :sswitch_d3
        0x1bc04 -> :sswitch_c8
        0x682d6ed -> :sswitch_bd
        0x682d6f1 -> :sswitch_b2
        0x682d6f8 -> :sswitch_a7
        0x21045e8a -> :sswitch_9a
    .end sparse-switch

    :sswitch_data_3a4
    .sparse-switch
        -0x5183fd03 -> :sswitch_175
        -0x5183fcfc -> :sswitch_16a
        -0x41b6f2ee -> :sswitch_15f
        -0xd8a8169 -> :sswitch_154
        0x1bc04 -> :sswitch_149
        0x682d6ed -> :sswitch_13e
        0x682d6f1 -> :sswitch_133
        0x682d6f8 -> :sswitch_128
        0xad89560 -> :sswitch_119
        0x21045e8a -> :sswitch_10c
    .end sparse-switch

    :sswitch_data_3ce
    .sparse-switch
        -0x5183fd03 -> :sswitch_1e7
        -0x5183fcfc -> :sswitch_1dc
        -0x41b6f2ee -> :sswitch_1d1
        -0xd8a8169 -> :sswitch_1c6
        0x1bc04 -> :sswitch_1bb
        0x682d6ed -> :sswitch_1b0
        0x682d6f1 -> :sswitch_1a5
        0x682d6f8 -> :sswitch_19a
        0x21045e8a -> :sswitch_18d
    .end sparse-switch

    :sswitch_data_3f4
    .sparse-switch
        -0x5183fd03 -> :sswitch_259
        -0x5183fcfc -> :sswitch_24e
        -0x41b6f2ee -> :sswitch_243
        -0xd8a8169 -> :sswitch_238
        0x1bc04 -> :sswitch_22d
        0x682d6ed -> :sswitch_222
        0x682d6f1 -> :sswitch_217
        0x682d6f8 -> :sswitch_20c
        0x21045e8a -> :sswitch_1ff
    .end sparse-switch

    :sswitch_data_41a
    .sparse-switch
        -0x5183fd03 -> :sswitch_2bd
        -0x5183fcfc -> :sswitch_2b2
        -0xd8a8169 -> :sswitch_2a7
        0x1bc04 -> :sswitch_29c
        0x682d6ed -> :sswitch_291
        0x682d6f1 -> :sswitch_286
        0x682d6f8 -> :sswitch_27b
        0x21045e8a -> :sswitch_270
    .end sparse-switch
.end method

.method public static g(Landroid/view/View;)V
    .registers 2

    new-instance v0, Lsh/f3;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 16

    iget-boolean v0, p0, Lsh/k3;->j:Z

    if-nez v0, :cond_5

    goto :goto_15

    :cond_5
    iget v0, p0, Lsh/k3;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lsh/k3;->r:Ljava/lang/Object;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_16

    :goto_15
    return-void

    :cond_16
    iget-object v1, p0, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_a6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v7, v3, 0x1

    if-ltz v3, :cond_a1

    check-cast v5, Lmh/p;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    iget v10, p0, Lsh/k3;->g:I

    sub-int/2addr v10, v6

    if-ne v3, v10, :cond_54

    iget-object v3, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v3, v6}, Landroid/view/View;->setAlpha(F)V

    iget-object v3, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v3, v6}, Landroid/view/View;->setElevation(F)V

    goto :goto_62

    :cond_54
    iget-object v3, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const v6, 0x3f733333    # 0.95f

    invoke-virtual {v3, v6}, Landroid/view/View;->setAlpha(F)V

    iget-object v3, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/view/View;->setElevation(F)V

    :goto_62
    iget v3, p0, Lsh/k3;->h:I

    int-to-double v10, v3

    mul-double v10, v10, v8

    double-to-int v3, v10

    iget-object v6, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v5, v5, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/FrameLayout$LayoutParams;

    iget v10, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v11, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v4, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v3, v6, Landroid/widget/FrameLayout$LayoutParams;->width:I

    add-int v6, v4, v3

    const-wide/16 v12, 0x0

    cmpl-double v14, v8, v12

    if-lez v14, :cond_84

    const/4 v8, 0x0

    goto :goto_86

    :cond_84
    const/16 v8, 0x8

    :goto_86
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v8, p0, Lsh/k3;->s:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_9e

    iget-boolean v8, p0, Lsh/k3;->v:Z

    if-eqz v8, :cond_9e

    invoke-static {v5, v11, v3, v10, v4}, Lvh/e;->d(Landroidx/recyclerview/widget/RecyclerView;IIII)V

    :cond_9e
    move v4, v6

    move v3, v7

    goto :goto_25

    :cond_a1
    invoke-static {}, Ldc/l;->N()V

    const/4 v0, 0x0

    throw v0

    :cond_a6
    iput-boolean v6, p0, Lsh/k3;->v:Z

    return-void
.end method

.method public final b(Z)V
    .registers 8

    iget-object v0, p0, Lsh/k3;->b:Lsh/p3;

    iget-object v1, v0, Lsh/p3;->n:Lcc/j;

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lng/c;

    if-nez v1, :cond_b

    goto :goto_68

    :cond_b
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/4 v3, 0x3

    invoke-static {v2, v3}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, -0x1

    if-eq v1, v4, :cond_23

    goto :goto_24

    :cond_23
    const/4 v3, 0x0

    :goto_24
    if-eqz v3, :cond_68

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz p1, :cond_47

    move-object p1, v2

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    add-int/lit8 v1, v1, 0x1

    if-ltz v1, :cond_41

    if-ge v1, p1, :cond_41

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    :goto_3d
    check-cast p1, Lng/c;

    :goto_3f
    move-object v1, p1

    goto :goto_60

    :cond_41
    const/4 p1, 0x0

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_3d

    :cond_47
    move-object p1, v2

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_5b

    if-ge v1, p1, :cond_5b

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    :goto_58
    check-cast p1, Lng/c;

    goto :goto_3f

    :cond_5b
    invoke-static {v2}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_58

    :goto_60
    const/4 v4, 0x0

    const/16 v5, 0x16

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    :cond_68
    :goto_68
    return-void
.end method

.method public final c(Ljava/util/List;Lng/e;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;",
            "Lng/e;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lsh/k3;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    check-cast v0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    goto :goto_b

    :cond_a
    move-object v0, v2

    :goto_b
    if-eqz v0, :cond_5a

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, v2

    :goto_13
    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v1

    if-eqz v1, :cond_5a

    iget-object v1, v0, Lnh/u;->d:Lng/h;

    if-eqz v1, :cond_5a

    iget-object v1, v0, Lnh/u;->b:Lng/e;

    iget-object v1, v1, Lng/e;->a:Ljava/lang/String;

    if-eqz p2, :cond_26

    iget-object p2, p2, Lng/e;->a:Ljava/lang/String;

    goto :goto_27

    :cond_26
    move-object p2, v2

    :goto_27
    invoke-static {v1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5a

    move-object p2, p1

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_34
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Lng/h;

    if-eqz v3, :cond_34

    iget-object v3, v0, Lnh/u;->d:Lng/h;

    if-eqz v3, :cond_34

    move-object v4, v1

    check-cast v4, Lng/h;

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v4

    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-nez v3, :cond_34

    goto :goto_57

    :cond_56
    move-object v1, v2

    :goto_57
    if-eqz v1, :cond_5a

    return-object v1

    :cond_5a
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_60
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, Lng/h;

    if-eqz v0, :cond_60

    move-object v0, p2

    check-cast v0, Lng/h;

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v3

    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v0

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-gtz v7, :cond_60

    cmp-long v3, v5, v0

    if-gtz v3, :cond_60

    return-object p2

    :cond_8b
    return-object v2
.end method

.method public final d(Landroidx/recyclerview/widget/RecyclerView;I)Lmh/p;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "I)",
            "Lmh/p<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, -0x1

    if-eq v1, v5, :cond_18

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_ae

    :cond_18
    iget v5, v0, Lsh/k3;->e:I

    if-nez v5, :cond_a5

    iget-object v5, v0, Lsh/k3;->d:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    iget-object v7, v0, Lsh/k3;->a:Landroid/app/Activity;

    sparse-switch v6, :sswitch_data_13c

    goto :goto_8a

    :sswitch_28
    const-string v6, "card_xs"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_31

    goto :goto_8a

    :cond_31
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f07008b

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ae

    :sswitch_46
    const-string v6, "cards_xxs"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4f

    goto :goto_8a

    :cond_4f
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f07008d

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ae

    :sswitch_64
    const-string v6, "card_s"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6d

    goto :goto_8a

    :cond_6d
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f070088

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ae

    :sswitch_82
    const-string v6, "card_l"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_90

    :goto_8a
    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ae

    :cond_90
    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f070085

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_ae

    :cond_a5
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_ae
    iget-object v2, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v14

    iget-object v2, v5, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v15

    iget-object v2, v0, Lsh/k3;->c:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->e:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v9, Lmh/s;

    invoke-direct {v9, v3}, Lmh/s;-><init>(I)V

    new-instance v3, Lsh/p3$c;

    iget-object v10, v0, Lsh/k3;->b:Lsh/p3;

    invoke-direct {v3, v10}, Lsh/p3$c;-><init>(Lsh/p3;)V

    new-instance v4, Lmh/s$a;

    const-class v5, Lng/c;

    invoke-direct {v4, v5, v3}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    iget-object v3, v9, Lmh/s;->j:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lsh/p3$d;

    invoke-direct {v4, v10}, Lsh/p3$d;-><init>(Lsh/p3;)V

    new-instance v5, Lmh/s$a;

    const-class v6, Lng/e;

    invoke-direct {v5, v6, v4}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lsh/p3$g;

    invoke-direct {v4, v10}, Lsh/p3$g;-><init>(Lsh/p3;)V

    new-instance v5, Lmh/s$a;

    const-class v6, Lng/h;

    invoke-direct {v5, v6, v4}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x4

    if-ne v1, v4, :cond_104

    new-instance v4, Lsh/p3$f;

    invoke-direct {v4, v10}, Lsh/p3$f;-><init>(Lsh/p3;)V

    goto :goto_109

    :cond_104
    new-instance v4, Lsh/p3$e;

    invoke-direct {v4, v10}, Lsh/p3$e;-><init>(Lsh/p3;)V

    :goto_109
    new-instance v5, Lmh/s$a;

    const-class v6, Lcc/j;

    invoke-direct {v5, v6, v4}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lsh/p3$b;

    invoke-direct {v4, v10}, Lsh/p3$b;-><init>(Lsh/p3;)V

    new-instance v5, Lmh/s$a;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v4}, Lmh/s$a;-><init>(Ljava/lang/Class;Lmh/a;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v6, Lmh/p;

    new-instance v11, Lsh/g3;

    invoke-direct {v11, v0, v1}, Lsh/g3;-><init>(Lsh/k3;I)V

    new-instance v12, Lsh/h3;

    move-object/from16 v7, p1

    invoke-direct {v12, v0, v1, v7, v2}, Lsh/h3;-><init>(Lsh/k3;ILandroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V

    new-instance v13, Log/y;

    const/4 v1, 0x7

    invoke-direct {v13, v1}, Log/y;-><init>(I)V

    const/16 v16, 0xc2

    const/4 v8, 0x0

    invoke-direct/range {v6 .. v16}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    return-object v6

    :sswitch_data_13c
    .sparse-switch
        -0x5183fd03 -> :sswitch_82
        -0x5183fcfc -> :sswitch_64
        -0xd8a8169 -> :sswitch_46
        0x21045e8a -> :sswitch_28
    .end sparse-switch
.end method

.method public final e()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lsh/k3;->f:Ljava/lang/Object;

    iget v1, p0, Lsh/k3;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_15
    const/4 v0, 0x0

    return-object v0
.end method

.method public final f(Landroid/view/View;Ljava/lang/Object;Z)V
    .registers 5

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p3, :cond_69

    iget-boolean p3, p0, Lsh/k3;->j:Z

    if-eqz p3, :cond_c

    goto :goto_69

    :cond_c
    instance-of p3, p2, Lng/c;

    if-eqz p3, :cond_21

    iget-object p2, p0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 p3, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_69

    invoke-static {p1}, Lsh/k3;->g(Landroid/view/View;)V

    return-void

    :cond_21
    instance-of p3, p2, Lng/e;

    if-eqz p3, :cond_36

    iget-object p2, p0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 p3, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_69

    invoke-static {p1}, Lsh/k3;->g(Landroid/view/View;)V

    return-void

    :cond_36
    instance-of p3, p2, Lng/h;

    if-eqz p3, :cond_46

    iget-object p2, p0, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_69

    invoke-static {p1}, Lsh/k3;->g(Landroid/view/View;)V

    return-void

    :cond_46
    instance-of p2, p2, Lcc/j;

    if-eqz p2, :cond_66

    iget-object p2, p0, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_55

    invoke-static {p1}, Lsh/k3;->g(Landroid/view/View;)V

    :cond_55
    iget-object p2, p0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 p3, 0x4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_69

    invoke-static {p1}, Lsh/k3;->g(Landroid/view/View;)V

    return-void

    :cond_66
    invoke-static {p1}, Lsh/k3;->g(Landroid/view/View;)V

    :cond_69
    :goto_69
    return-void
.end method

.method public final h(Lng/c;Lng/e;Ljava/lang/Object;Ljava/util/List;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lng/c;",
            "Lng/e;",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    iget-object v5, v0, Lsh/k3;->b:Lsh/p3;

    iget-object v5, v5, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const/4 v6, 0x4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v0, Lsh/k3;->g:I

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-nez v1, :cond_1c

    const/4 v12, 0x1

    goto :goto_21

    :cond_1c
    if-nez v2, :cond_20

    const/4 v12, 0x2

    goto :goto_21

    :cond_20
    const/4 v12, 0x3

    :goto_21
    iput v12, v0, Lsh/k3;->g:I

    iget-object v13, v0, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v13, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lmh/p;

    if-nez v12, :cond_33

    goto/16 :goto_180

    :cond_33
    iget-object v13, v12, Lmh/p;->h:Ljava/util/List;

    iget-boolean v15, v0, Lsh/k3;->j:Z

    if-eqz v15, :cond_e0

    invoke-virtual {v0}, Lsh/k3;->a()V

    iget v14, v0, Lsh/k3;->g:I

    if-eq v14, v10, :cond_b6

    if-eq v14, v9, :cond_44

    goto/16 :goto_c2

    :cond_44
    if-ne v8, v11, :cond_4e

    new-instance v9, Lkg/s0;

    invoke-direct {v9, v0, v1, v2, v6}, Lkg/s0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v9}, Lag/g0;->d(Lpc/a;)V

    :cond_4e
    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5a
    :goto_5a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    instance-of v11, v10, Lcc/j;

    if-eqz v11, :cond_5a

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    :cond_6c
    iget-object v6, v0, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmh/p;

    if-eqz v6, :cond_79

    invoke-virtual {v6, v9}, Lmh/p;->i(Ljava/util/List;)V

    :cond_79
    iget-object v6, v0, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmh/p;

    if-eqz v6, :cond_c2

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v10, 0x0

    :goto_88
    if-ge v10, v7, :cond_b0

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    move-object v14, v11

    check-cast v14, Lcc/j;

    iget-object v14, v14, Lcc/j;->b:Ljava/lang/Object;

    sget-object v16, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    sget-wide v18, Lag/g0;->a:J

    add-long v16, v16, v18

    move/from16 v18, v7

    invoke-static/range {v16 .. v17}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ad

    :goto_ab
    const/4 v7, 0x0

    goto :goto_b2

    :cond_ad
    move/from16 v7, v18

    goto :goto_88

    :cond_b0
    const/4 v11, 0x0

    goto :goto_ab

    :goto_b2
    invoke-virtual {v6, v11, v7}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    goto :goto_c2

    :cond_b6
    if-ge v8, v14, :cond_c2

    new-instance v6, Ljg/y0;

    const/16 v7, 0x9

    invoke-direct {v6, v7, v2, v0}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6}, Lag/g0;->d(Lpc/a;)V

    :cond_c2
    :goto_c2
    iget v6, v0, Lsh/k3;->g:I

    if-le v8, v6, :cond_e0

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ne v6, v7, :cond_e0

    if-eqz v5, :cond_dc

    invoke-virtual {v12}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v1

    const/16 v2, 0xe

    const/4 v7, 0x0

    invoke-static {v5, v1, v7, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_dc
    invoke-virtual {v12}, Lmh/p;->e()V

    return-void

    :cond_e0
    invoke-virtual {v12, v4}, Lmh/p;->i(Ljava/util/List;)V

    const/4 v4, -0x1

    if-nez v3, :cond_e8

    const/4 v3, -0x1

    goto :goto_ec

    :cond_e8
    invoke-interface {v13, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    :goto_ec
    iget-boolean v6, v0, Lsh/k3;->k:Z

    if-eq v3, v4, :cond_f8

    invoke-virtual {v12, v3}, Lmh/p;->g(I)V

    invoke-interface {v13, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    goto :goto_113

    :cond_f8
    if-eqz v6, :cond_fb

    goto :goto_fe

    :cond_fb
    if-eqz v15, :cond_fe

    goto :goto_ff

    :cond_fe
    :goto_fe
    const/4 v4, 0x0

    :goto_ff
    if-ltz v4, :cond_112

    move-object v3, v13

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    if-ge v4, v3, :cond_112

    invoke-virtual {v12, v4}, Lmh/p;->g(I)V

    invoke-interface {v13, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    goto :goto_113

    :cond_112
    const/4 v7, 0x0

    :goto_113
    if-eqz v5, :cond_121

    if-nez v7, :cond_11b

    invoke-virtual {v12}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object v7

    :cond_11b
    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-static {v5, v7, v4, v3}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_121
    invoke-virtual {v12}, Lmh/p;->e()V

    if-eqz v6, :cond_180

    iget-object v3, v0, Lsh/k3;->c:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    if-eqz v1, :cond_177

    if-nez v2, :cond_177

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getListHeading()Landroid/view/View;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getListHeadingText()Landroid/widget/TextView;

    move-result-object v2

    sget-boolean v4, Ljg/d;->a:Z

    if-eqz v4, :cond_157

    iget-object v4, v1, Lng/c;->a:Log/i;

    invoke-virtual {v4}, Log/i;->k()Z

    move-result v4

    if-nez v4, :cond_157

    const-wide v4, 0x12dc00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v1, v1, Lng/c;->f:I

    const-string v4, "Sample Category "

    invoke-static {v1, v4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_159

    :cond_157
    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    :goto_159
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getListHeadingLeft()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;

    const/4 v4, 0x6

    invoke-direct {v2, v0, v4}, Lcom/applovin/impl/mediation/debugger/ui/testmode/d;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getListHeadingRight()Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v3}, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_177
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->getListHeading()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_180
    :goto_180
    return-void
.end method

###### Class sh.k3.a (sh.k3$a)
.class public final Lsh/k3$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Z
    .registers 2

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_30

    goto :goto_2b

    :sswitch_8
    const-string v0, "sbs_s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    goto :goto_2b

    :sswitch_11
    const-string v0, "sbs_l"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    goto :goto_2b

    :sswitch_1a
    const-string v0, "sbs_h"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    goto :goto_2d

    :sswitch_23
    const-string v0, "sbs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    :cond_2b
    :goto_2b
    const/4 p0, 0x0

    return p0

    :cond_2d
    :goto_2d
    const/4 p0, 0x1

    return p0

    nop

    :sswitch_data_30
    .sparse-switch
        0x1bc04 -> :sswitch_23
        0x682d6ed -> :sswitch_1a
        0x682d6f1 -> :sswitch_11
        0x682d6f8 -> :sswitch_8
    .end sparse-switch
.end method

###### Class sh.k3.b (sh.k3$b)
.class public final Lsh/k3$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:I

.field public final synthetic c:Lsh/k3;

.field public final synthetic d:Lng/c;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;ILsh/k3;Lng/c;Ljava/util/List;Ljava/lang/Object;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k3$b;->a:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lsh/k3$b;->b:I

    iput-object p3, p0, Lsh/k3$b;->c:Lsh/k3;

    iput-object p4, p0, Lsh/k3$b;->d:Lng/c;

    iput-object p5, p0, Lsh/k3$b;->e:Ljava/lang/Object;

    iput-object p6, p0, Lsh/k3$b;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lsh/k3$b;->c:Lsh/k3;

    const/4 v2, 0x0

    :try_start_8
    iget-object v3, p0, Lsh/k3$b;->a:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1e

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-nez v3, :cond_15

    goto :goto_5a

    :cond_15
    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_5a

    :catch_1c
    move-exception v0

    goto :goto_5b

    :cond_1e
    iget v3, p0, Lsh/k3$b;->b:I

    iget-object v4, v1, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-ne v3, v4, :cond_5a

    iget-object v3, p0, Lsh/k3$b;->d:Lng/c;

    iput-object v3, v1, Lsh/k3;->u:Lng/c;

    iget-object v3, v1, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmh/p;
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_34} :catch_1c

    iget-object v4, p0, Lsh/k3$b;->e:Ljava/lang/Object;

    if-eqz v3, :cond_3b

    :try_start_38
    invoke-virtual {v3, v4}, Lmh/p;->i(Ljava/util/List;)V

    :cond_3b
    iget-object v3, v1, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_5a

    iget-object v1, v1, Lsh/k3;->i:Ljava/util/HashMap;

    iget-object v3, p0, Lsh/k3$b;->f:Ljava/lang/Object;

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    if-nez v1, :cond_57

    invoke-static {v4}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    :cond_57
    invoke-virtual {v0, v1, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_5a} :catch_1c

    :cond_5a
    :goto_5a
    return-void

    :goto_5b
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.k3.c (sh.k3$c)
.class public final Lsh/k3$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:I

.field public final synthetic c:Lsh/k3;

.field public final synthetic d:Ljava/util/List;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;ILsh/k3;Ljava/util/List;Ljava/lang/Object;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k3$c;->a:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lsh/k3$c;->b:I

    iput-object p3, p0, Lsh/k3$c;->c:Lsh/k3;

    iput-object p4, p0, Lsh/k3$c;->d:Ljava/util/List;

    iput-object p5, p0, Lsh/k3$c;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lsh/k3$c;->c:Lsh/k3;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lsh/k3$c;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_10

    goto :goto_3c

    :cond_10
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_19

    goto :goto_3c

    :catch_17
    move-exception v0

    goto :goto_3d

    :cond_19
    iget v2, p0, Lsh/k3$c;->b:I

    iget-object v3, v0, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_3c

    iget-object v0, v0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_3c

    iget-object v2, p0, Lsh/k3$c;->d:Ljava/util/List;

    invoke-virtual {v0, v2}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v2, p0, Lsh/k3$c;->e:Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3c} :catch_17

    :cond_3c
    :goto_3c
    return-void

    :goto_3d
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.k3.d (sh.k3$d)
.class public final Lsh/k3$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:I

.field public final synthetic c:Lsh/k3;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;ILsh/k3;Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k3$d;->a:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lsh/k3$d;->b:I

    iput-object p3, p0, Lsh/k3$d;->c:Lsh/k3;

    iput-object p4, p0, Lsh/k3$d;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lsh/k3$d;->c:Lsh/k3;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lsh/k3$d;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1c

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_11

    goto/16 :goto_8c

    :cond_11
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_1c

    goto/16 :goto_8c

    :catch_19
    move-exception v0

    goto/16 :goto_8d

    :cond_1c
    iget v2, p0, Lsh/k3$d;->b:I

    iget-object v3, v0, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_8c

    iget-object v0, v0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_8c

    iget-object v2, p0, Lsh/k3$d;->d:Ljava/lang/Object;

    instance-of v3, v2, Lng/h;

    if-eqz v3, :cond_42

    check-cast v2, Lng/h;

    invoke-virtual {v2}, Lng/h;->u()J

    move-result-wide v2

    goto :goto_5a

    :cond_42
    instance-of v3, v2, Lcc/j;

    if-eqz v3, :cond_51

    check-cast v2, Lcc/j;

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    goto :goto_5a

    :cond_51
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    :goto_5a
    invoke-static {v2, v3}, Lvh/j1;->l(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lmh/p;->k()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_68
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_88

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcc/j;

    if-eqz v5, :cond_7a

    move-object v5, v4

    check-cast v5, Lcc/j;

    goto :goto_7b

    :cond_7a
    move-object v5, v1

    :goto_7b
    if-eqz v5, :cond_80

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    goto :goto_81

    :cond_80
    move-object v5, v1

    :goto_81
    invoke-static {v5, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_68

    goto :goto_89

    :cond_88
    move-object v4, v1

    :goto_89
    invoke-virtual {v0, v4, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8c} :catch_19

    :cond_8c
    :goto_8c
    return-void

    :goto_8d
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.k3.e (sh.k3$e)
.class public final Lsh/k3$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:I

.field public final synthetic c:Lsh/k3;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;ILsh/k3;Ljava/lang/Object;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k3$e;->a:Ljava/lang/ref/WeakReference;

    iput p2, p0, Lsh/k3$e;->b:I

    iput-object p3, p0, Lsh/k3$e;->c:Lsh/k3;

    iput-object p4, p0, Lsh/k3$e;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lsh/k3$e;->c:Lsh/k3;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lsh/k3$e;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_11

    goto/16 :goto_78

    :cond_11
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_1b

    goto/16 :goto_78

    :catch_19
    move-exception v0

    goto :goto_79

    :cond_1b
    iget v2, p0, Lsh/k3$e;->b:I

    iget-object v3, v0, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    if-ne v2, v3, :cond_78

    iget-object v0, v0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_78

    invoke-virtual {v0}, Lmh/p;->k()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_74

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lng/h;

    if-eqz v4, :cond_50

    move-object v4, v3

    check-cast v4, Lng/h;

    goto :goto_51

    :cond_50
    move-object v4, v1

    :goto_51
    if-eqz v4, :cond_5c

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto :goto_5d

    :cond_5c
    move-object v4, v1

    :goto_5d
    iget-object v5, p0, Lsh/k3$e;->d:Ljava/lang/Object;

    instance-of v6, v5, Lcc/j;

    if-eqz v6, :cond_66

    check-cast v5, Lcc/j;

    goto :goto_67

    :cond_66
    move-object v5, v1

    :goto_67
    if-eqz v5, :cond_6c

    iget-object v5, v5, Lcc/j;->a:Ljava/lang/Object;

    goto :goto_6d

    :cond_6c
    move-object v5, v1

    :goto_6d
    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3e

    goto :goto_75

    :cond_74
    move-object v3, v1

    :goto_75
    invoke-virtual {v0, v3, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_78} :catch_19

    :cond_78
    :goto_78
    return-void

    :goto_79
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.k3.f (sh.k3$f)
.class public final Lsh/k3$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/k3;

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lsh/k3;Ljava/util/List;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k3$f;->a:Lsh/k3;

    iput-object p2, p0, Lsh/k3$f;->b:Ljava/util/List;

    iput-object p3, p0, Lsh/k3$f;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/k3$f;->a:Lsh/k3;

    iget-object v1, v1, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_1f

    iget-object v2, p0, Lsh/k3$f;->b:Ljava/util/List;

    invoke-virtual {v1, v2}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v2, p0, Lsh/k3$f;->c:Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    move-exception v1

    goto :goto_20

    :cond_1f
    return-void

    :goto_20
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.k3.g (sh.k3$g)
.class public final Lsh/k3$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/k3;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lng/c;

.field public final synthetic d:Ljava/util/List;

.field public final synthetic e:Lng/e;


# direct methods
.method public constructor <init>(Lsh/k3;Ljava/util/ArrayList;Lng/c;Ljava/util/List;Lng/e;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/k3$g;->a:Lsh/k3;

    iput-object p2, p0, Lsh/k3$g;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Lsh/k3$g;->c:Lng/c;

    iput-object p4, p0, Lsh/k3$g;->d:Ljava/util/List;

    iput-object p5, p0, Lsh/k3$g;->e:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lsh/k3$g;->a:Lsh/k3;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmh/p;

    if-eqz v2, :cond_1f

    iget-object v3, p0, Lsh/k3$g;->b:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v3, p0, Lsh/k3$g;->c:Lng/c;

    invoke-virtual {v2, v3, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    goto :goto_1f

    :catch_1d
    move-exception v0

    goto :goto_39

    :cond_1f
    :goto_1f
    iget-object v0, v0, Lsh/k3;->f:Ljava/lang/Object;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_38

    iget-object v2, p0, Lsh/k3$g;->d:Ljava/util/List;

    invoke-virtual {v0, v2}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v2, p0, Lsh/k3$g;->e:Lng/e;

    invoke-virtual {v0, v2, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_38} :catch_1d

    :cond_38
    return-void

    :goto_39
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.g3 (sh.g3)
.class public final synthetic Lsh/g3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lsh/k3;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lsh/k3;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/g3;->a:Lsh/k3;

    iput p2, p0, Lsh/g3;->b:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget-object v0, p0, Lsh/g3;->a:Lsh/k3;

    iget-boolean v1, v0, Lsh/k3;->j:Z

    iget-object v2, v0, Lsh/k3;->b:Lsh/p3;

    if-eqz v1, :cond_3d

    iget v1, v0, Lsh/k3;->g:I

    iget v3, p0, Lsh/g3;->b:I

    if-ne v3, v1, :cond_3a

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-wide v3, v0, Lsh/k3;->w:J

    const/16 v1, 0x32

    int-to-long v5, v1

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v1, v3, v5

    if-gez v1, :cond_3a

    iget-object v1, v0, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    const/16 v3, 0x64

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v5, Lsh/j3;

    invoke-direct {v5, v1, v0, p1}, Lsh/j3;-><init>(ILsh/k3;Ljava/lang/Object;)V

    invoke-static {v3, v4, v5}, Lag/g0;->c(JLpc/a;)V

    goto :goto_3d

    :cond_3a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_3d
    :goto_3d
    iget-object v0, v2, Lsh/p3;->g:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-nez p1, :cond_4a

    if-eqz v0, :cond_52

    sget p1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    goto :goto_52

    :cond_4a
    if-eqz v0, :cond_52

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-static {v0, p1, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_52
    :goto_52
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class sh.j3 (sh.j3)
.class public final synthetic Lsh/j3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/k3;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILsh/k3;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lsh/j3;->a:I

    iput-object p2, p0, Lsh/j3;->b:Lsh/k3;

    iput-object p3, p0, Lsh/j3;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v6, p0, Lsh/j3;->b:Lsh/k3;

    iget-object v3, v6, Lsh/k3;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v4, v6, Lsh/k3;->b:Lsh/p3;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    iget v5, p0, Lsh/j3;->a:I

    if-eq v5, v3, :cond_1b

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_1b
    iget v3, v6, Lsh/k3;->g:I

    const/4 v7, 0x1

    iget-object v9, p0, Lsh/j3;->c:Ljava/lang/Object;

    const-wide/16 v10, 0x0

    const/4 v8, 0x0

    if-eq v3, v7, :cond_102

    if-eq v3, v0, :cond_b3

    const/4 v0, 0x4

    const/4 v1, 0x3

    if-eq v3, v1, :cond_71

    if-eq v3, v0, :cond_2f

    goto/16 :goto_15c

    :cond_2f
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v6, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_42

    iget-object v0, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_43

    :cond_42
    move-object v0, v8

    :goto_43
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    if-eqz v0, :cond_4e

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_4e
    new-instance v0, Lsh/k3$e;

    invoke-direct {v0, v8, v5, v6, v9}, Lsh/k3$e;-><init>(Ljava/lang/ref/WeakReference;ILsh/k3;Ljava/lang/Object;)V

    cmp-long v3, v1, v10

    if-gtz v3, :cond_64

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_15c

    :cond_64
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_15c

    :cond_71
    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v1, v6, Lsh/k3;->f:Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_84

    iget-object v0, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_85

    :cond_84
    move-object v0, v8

    :goto_85
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    if-eqz v0, :cond_90

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_90
    new-instance v0, Lsh/k3$d;

    invoke-direct {v0, v8, v5, v6, v9}, Lsh/k3$d;-><init>(Ljava/lang/ref/WeakReference;ILsh/k3;Ljava/lang/Object;)V

    cmp-long v3, v1, v10

    if-gtz v3, :cond_a6

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_15c

    :cond_a6
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_15c

    :cond_b3
    instance-of v0, v9, Lng/e;

    if-eqz v0, :cond_ba

    check-cast v9, Lng/e;

    goto :goto_bb

    :cond_ba
    move-object v9, v8

    :goto_bb
    invoke-virtual {v4, v9}, Lsh/p3;->f(Lng/e;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7, v9}, Lsh/k3;->c(Ljava/util/List;Lng/e;)Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v3, v6, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_d2

    iget-object v1, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_d3

    :cond_d2
    move-object v1, v8

    :goto_d3
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    if-eqz v1, :cond_de

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_de
    move-object v4, v8

    new-instance v3, Lsh/k3$c;

    move-object v8, v0

    invoke-direct/range {v3 .. v8}, Lsh/k3$c;-><init>(Ljava/lang/ref/WeakReference;ILsh/k3;Ljava/util/List;Ljava/lang/Object;)V

    cmp-long v0, v12, v10

    if-gtz v0, :cond_f6

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_15c

    :cond_f6
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_15c

    :cond_102
    instance-of v0, v9, Lng/c;

    if-eqz v0, :cond_10b

    move-object v0, v9

    check-cast v0, Lng/c;

    move-object v7, v0

    goto :goto_10c

    :cond_10b
    move-object v7, v8

    :goto_10c
    sget-object v0, Lng/b;->a:Lcc/n;

    iget-object v0, v6, Lsh/k3;->a:Landroid/app/Activity;

    const/16 v3, 0x18

    invoke-static {v3, v0, v7, v8, v8}, Lng/b;->a(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)Z

    move-result v0

    if-eqz v0, :cond_11b

    sget-object v0, Ldc/u;->a:Ldc/u;

    goto :goto_11f

    :cond_11b
    invoke-virtual {v4, v7}, Lsh/p3;->e(Lng/c;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_11f
    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v3, v6, Lsh/k3;->f:Ljava/lang/Object;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmh/p;

    if-eqz v1, :cond_12e

    iget-object v1, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    goto :goto_12f

    :cond_12e
    move-object v1, v8

    :goto_12f
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    if-eqz v1, :cond_13a

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_13a
    move-object v4, v8

    new-instance v3, Lsh/k3$b;

    move-object v8, v0

    invoke-direct/range {v3 .. v9}, Lsh/k3$b;-><init>(Ljava/lang/ref/WeakReference;ILsh/k3;Lng/c;Ljava/util/List;Ljava/lang/Object;)V

    cmp-long v0, v12, v10

    if-gtz v0, :cond_151

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_15c

    :cond_151
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v12, v13}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_15c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class sh.h3 (sh.h3)
.class public final synthetic Lsh/h3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lsh/k3;

.field public final synthetic b:I

.field public final synthetic c:Landroidx/recyclerview/widget/RecyclerView;

.field public final synthetic d:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lsh/k3;ILandroidx/recyclerview/widget/RecyclerView;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h3;->a:Lsh/k3;

    iput p2, p0, Lsh/h3;->b:I

    iput-object p3, p0, Lsh/h3;->c:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p4, p0, Lsh/h3;->d:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object v0, p0, Lsh/h3;->a:Lsh/k3;

    iget-boolean v1, v0, Lsh/k3;->j:Z

    if-eqz v1, :cond_1b

    iget v0, v0, Lsh/k3;->g:I

    iget v1, p0, Lsh/h3;->b:I

    if-eq v1, v0, :cond_1b

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_1b
    iget-object v0, p0, Lsh/h3;->c:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-object v1, p0, Lsh/h3;->d:Landroid/view/View;

    if-eqz p2, :cond_57

    if-ltz p1, :cond_57

    if-ge p1, p2, :cond_57

    const/4 v2, 0x1

    if-ge v0, v2, :cond_2d

    goto :goto_57

    :cond_2d
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float v0, v0

    int-to-float p2, p2

    div-float/2addr v0, p2

    int-to-float p1, p1

    mul-float v0, v0, p1

    float-to-int p1, v0

    iput p1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/4 p1, 0x2

    new-array p1, p1, [F

    fill-array-data p1, :array_5e

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    const-wide/16 v2, 0x3e8

    invoke-virtual {p1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance p2, Lsh/i3;

    invoke-direct {p2, v1}, Lsh/i3;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_5b

    :cond_57
    :goto_57
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Landroid/view/View;->setAlpha(F)V

    :goto_5b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :array_5e
    .array-data 4
        0x3f000000    # 0.5f
        0x3c23d70a    # 0.01f
    .end array-data
.end method

###### Class sh.i3 (sh.i3)
.class public final synthetic Lsh/i3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/i3;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 3

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v0, p0, Lsh/i3;->a:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method
