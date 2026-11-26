###### Class x6.a (x6.a)
.class public final Lx6/a;
.super Lr6/b;


# static fields
.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:Ljava/util/regex/Pattern;


# instance fields
.field public final b:Ljava/lang/StringBuilder;

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "\\s*((?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?)\\s*-->\\s*((?:(\\d+):)?(\\d+):(\\d+)(?:,(\\d+))?)\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx6/a;->d:Ljava/util/regex/Pattern;

    const-string v0, "\\{\\\\.*?\\}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx6/a;->e:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const-string v0, "SubripDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lx6/a;->b:Ljava/lang/StringBuilder;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lx6/a;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public static c(Ljava/util/regex/Matcher;I)J
    .registers 8

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    mul-long v0, v0, v2

    goto :goto_14

    :cond_12
    const-wide/16 v0, 0x0

    :goto_14
    add-int/lit8 v2, p1, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/32 v4, 0xea60

    mul-long v2, v2, v4

    add-long/2addr v2, v0

    add-int/lit8 v0, p1, 0x3

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    mul-long v0, v0, v4

    add-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_46

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    add-long/2addr v0, p0

    :cond_46
    mul-long v0, v0, v4

    return-wide v0
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 21

    move-object/from16 v0, p0

    const-string v1, "SubripDecoder"

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/16 v3, 0x20

    new-array v3, v3, [J

    new-instance v4, Ld7/x;

    move/from16 v5, p1

    move-object/from16 v6, p3

    invoke-direct {v4, v6, v5}, Ld7/x;-><init>([BI)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_18
    invoke-virtual {v4}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_33

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_25

    goto :goto_18

    :cond_25
    :try_start_25
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_28
    .catch Ljava/lang/NumberFormatException; {:try_start_25 .. :try_end_28} :catch_1ff

    invoke-virtual {v4}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_36

    const-string v4, "Unexpected end"

    invoke-static {v1, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    const/4 v7, 0x0

    goto/16 :goto_209

    :cond_36
    sget-object v8, Lx6/a;->d:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-eqz v9, :cond_1f3

    const/4 v7, 0x1

    invoke-static {v8, v7}, Lx6/a;->c(Ljava/util/regex/Matcher;I)J

    move-result-wide v9

    array-length v11, v3

    if-ne v6, v11, :cond_50

    mul-int/lit8 v11, v6, 0x2

    invoke-static {v3, v11}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    :cond_50
    add-int/lit8 v11, v6, 0x1

    aput-wide v9, v3, v6

    const/4 v9, 0x6

    invoke-static {v8, v9}, Lx6/a;->c(Ljava/util/regex/Matcher;I)J

    move-result-wide v8

    array-length v10, v3

    if-ne v11, v10, :cond_62

    mul-int/lit8 v10, v11, 0x2

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    :cond_62
    add-int/lit8 v6, v6, 0x2

    aput-wide v8, v3, v11

    iget-object v8, v0, Lx6/a;->b:Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    iget-object v9, v0, Lx6/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v4}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v10

    :goto_74
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_c2

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-lez v11, :cond_85

    const-string v11, "<br>"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_85
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Lx6/a;->e:Ljava/util/regex/Pattern;

    invoke-virtual {v12, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    const/4 v12, 0x0

    :goto_95
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v13

    if-eqz v13, :cond_b5

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->start()I

    move-result v14

    sub-int/2addr v14, v12

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    add-int v15, v14, v13

    const-string v7, ""

    invoke-virtual {v11, v14, v15, v7}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v12, v13

    const/4 v7, 0x1

    goto :goto_95

    :cond_b5
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v10

    const/4 v7, 0x1

    goto :goto_74

    :cond_c2
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v7

    const/4 v8, 0x0

    :goto_cb
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v8, v10, :cond_e3

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const-string v11, "\\{\\\\an[1-9]\\}"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_e0

    goto :goto_e4

    :cond_e0
    add-int/lit8 v8, v8, 0x1

    goto :goto_cb

    :cond_e3
    const/4 v10, 0x0

    :goto_e4
    new-instance v8, Lr6/a$a;

    invoke-direct {v8}, Lr6/a$a;-><init>()V

    iput-object v7, v8, Lr6/a$a;->a:Ljava/lang/CharSequence;

    if-nez v10, :cond_f5

    invoke-virtual {v8}, Lr6/a$a;->a()Lr6/a;

    move-result-object v7

    move-object/from16 v16, v3

    goto/16 :goto_1e4

    :cond_f5
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v7

    const-string v11, "{\\an1}"

    const-string v12, "{\\an2}"

    const-string v13, "{\\an3}"

    const-string v14, "{\\an4}"

    const-string v15, "{\\an5}"

    const-string v5, "{\\an6}"

    const-string v9, "{\\an7}"

    const-string v0, "{\\an8}"

    move-object/from16 v16, v3

    const-string v3, "{\\an9}"

    sparse-switch v7, :sswitch_data_21c

    goto :goto_11d

    :sswitch_111
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11d

    :goto_117
    const/4 v7, 0x2

    goto :goto_141

    :sswitch_119
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    :cond_11d
    :goto_11d
    const/4 v7, 0x1

    goto :goto_153

    :sswitch_11f
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11d

    :goto_125
    const/4 v7, 0x0

    goto :goto_150

    :sswitch_127
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11d

    goto :goto_117

    :sswitch_12e
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    goto :goto_11d

    :sswitch_133
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11d

    goto :goto_125

    :sswitch_13a
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11d

    goto :goto_117

    :goto_141
    iput v7, v8, Lr6/a$a;->i:I

    goto :goto_155

    :sswitch_144
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    goto :goto_11d

    :sswitch_149
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11d

    goto :goto_125

    :goto_150
    iput v7, v8, Lr6/a$a;->i:I

    goto :goto_155

    :goto_153
    iput v7, v8, Lr6/a$a;->i:I

    :goto_155
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_242

    goto :goto_17b

    :sswitch_15d
    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    :goto_163
    const/4 v7, 0x0

    goto :goto_173

    :sswitch_165
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    goto :goto_163

    :sswitch_16c
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    goto :goto_163

    :goto_173
    iput v7, v8, Lr6/a$a;->g:I

    :goto_175
    const/4 v7, 0x1

    goto :goto_1a2

    :sswitch_177
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    :cond_17b
    :goto_17b
    const/4 v7, 0x1

    goto :goto_1a0

    :sswitch_17d
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_17b

    :sswitch_182
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_17b

    :sswitch_187
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    :goto_18d
    const/4 v7, 0x2

    goto :goto_19d

    :sswitch_18f
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    goto :goto_18d

    :sswitch_196
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17b

    goto :goto_18d

    :goto_19d
    iput v7, v8, Lr6/a$a;->g:I

    goto :goto_175

    :goto_1a0
    iput v7, v8, Lr6/a$a;->g:I

    :goto_1a2
    iget v0, v8, Lr6/a$a;->i:I

    const v3, 0x3da3d70a    # 0.08f

    const/high16 v5, 0x3f000000    # 0.5f

    const v9, 0x3f6b851f    # 0.92f

    if-eqz v0, :cond_1c1

    if-eq v0, v7, :cond_1bd

    const/4 v10, 0x2

    if-ne v0, v10, :cond_1b7

    const v0, 0x3f6b851f    # 0.92f

    goto :goto_1c5

    :cond_1b7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_1bd
    const/4 v10, 0x2

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_1c5

    :cond_1c1
    const/4 v10, 0x2

    const v0, 0x3da3d70a    # 0.08f

    :goto_1c5
    iput v0, v8, Lr6/a$a;->h:F

    iget v0, v8, Lr6/a$a;->g:I

    if-eqz v0, :cond_1db

    if-eq v0, v7, :cond_1d9

    if-ne v0, v10, :cond_1d3

    const v3, 0x3f6b851f    # 0.92f

    goto :goto_1db

    :cond_1d3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_1d9
    const/high16 v3, 0x3f000000    # 0.5f

    :cond_1db
    :goto_1db
    iput v3, v8, Lr6/a$a;->e:F

    const/4 v7, 0x0

    iput v7, v8, Lr6/a$a;->f:I

    invoke-virtual {v8}, Lr6/a$a;->a()Lr6/a;

    move-result-object v7

    :goto_1e4
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lr6/a;->r:Lr6/a;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v3, v16

    :goto_1f0
    const/4 v5, 0x0

    goto/16 :goto_18

    :cond_1f3
    const-string v0, "Skipping invalid timing: "

    invoke-virtual {v0, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1fc
    move-object/from16 v0, p0

    goto :goto_1f0

    :catch_1ff
    const-string v0, "Skipping invalid index: "

    invoke-virtual {v0, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1fc

    :goto_209
    new-array v0, v7, [Lr6/a;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lr6/a;

    invoke-static {v3, v6}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    new-instance v2, Lk0/g;

    invoke-direct {v2, v0, v1}, Lk0/g;-><init>([Lr6/a;[J)V

    return-object v2

    nop

    :sswitch_data_21c
    .sparse-switch
        -0x28ddbde6 -> :sswitch_149
        -0x28ddbdc7 -> :sswitch_144
        -0x28ddbda8 -> :sswitch_13a
        -0x28ddbd89 -> :sswitch_133
        -0x28ddbd6a -> :sswitch_12e
        -0x28ddbd4b -> :sswitch_127
        -0x28ddbd2c -> :sswitch_11f
        -0x28ddbd0d -> :sswitch_119
        -0x28ddbcee -> :sswitch_111
    .end sparse-switch

    :sswitch_data_242
    .sparse-switch
        -0x28ddbde6 -> :sswitch_196
        -0x28ddbdc7 -> :sswitch_18f
        -0x28ddbda8 -> :sswitch_187
        -0x28ddbd89 -> :sswitch_182
        -0x28ddbd6a -> :sswitch_17d
        -0x28ddbd4b -> :sswitch_177
        -0x28ddbd2c -> :sswitch_16c
        -0x28ddbd0d -> :sswitch_165
        -0x28ddbcee -> :sswitch_15d
    .end sparse-switch
.end method
