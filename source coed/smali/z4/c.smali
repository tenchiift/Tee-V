###### Class z4.c (z4.c)
.class public final Lz4/c;
.super Ljava/lang/Object;


# static fields
.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^(\\S+)\\s+-->\\s+(\\S+)(.*)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lz4/c;->b:Ljava/util/regex/Pattern;

    const-string v0, "^NOTE(( |\t).*)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lz4/c;->c:Ljava/util/regex/Pattern;

    const-string v0, "(\\S+?):(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lz4/c;->d:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lz4/c;->a:Ljava/lang/StringBuilder;

    return-void
.end method

.method public static a(Lz4/c$a;Landroid/text/SpannableStringBuilder;)V
    .registers 7

    iget-object v0, p0, Lz4/c$a;->a:Ljava/lang/String;

    iget p0, p0, Lz4/c$a;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_60

    goto :goto_32

    :sswitch_12
    const-string v1, "u"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_32

    :cond_1b
    const/4 v4, 0x2

    goto :goto_32

    :sswitch_1d
    const-string v1, "i"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    goto :goto_32

    :cond_26
    const/4 v4, 0x1

    goto :goto_32

    :sswitch_28
    const-string v1, "b"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    goto :goto_32

    :cond_31
    const/4 v4, 0x0

    :goto_32
    const/16 v0, 0x21

    packed-switch v4, :pswitch_data_6e

    return-void

    :pswitch_38
    new-instance v1, Landroid/text/style/UnderlineSpan;

    invoke-direct {v1}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-virtual {p1, v1, p0, v2, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-void

    :pswitch_45
    new-instance v1, Landroid/text/style/StyleSpan;

    invoke-direct {v1, v2}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-virtual {p1, v1, p0, v2, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-void

    :pswitch_52
    new-instance v1, Landroid/text/style/StyleSpan;

    invoke-direct {v1, v3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    invoke-virtual {p1, v1, p0, v2, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-void

    nop

    :sswitch_data_60
    .sparse-switch
        0x62 -> :sswitch_28
        0x69 -> :sswitch_1d
        0x75 -> :sswitch_12
    .end sparse-switch

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_52
        :pswitch_45
        :pswitch_38
    .end packed-switch
.end method

.method public static b(Lb5/m;)Ljava/util/regex/Matcher;
    .registers 3

    :cond_0
    invoke-virtual {p0}, Lb5/m;->f()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2c

    sget-object v1, Lz4/c;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_1f

    :goto_12
    invoke-virtual {p0}, Lb5/m;->f()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_12

    :cond_1f
    sget-object v1, Lz4/c;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Ljava/lang/String;Lz4/b$b;)V
    .registers 18

    move-object/from16 v0, p1

    const-string v1, "WebvttCueParser"

    sget-object v2, Lz4/c;->d:Ljava/util/regex/Pattern;

    move-object/from16 v3, p0

    invoke-virtual {v2, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    :goto_c
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_1b3

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v2, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    :try_start_1c
    const-string v7, "line"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_1c .. :try_end_22} :catch_19c

    const-string v9, "start"

    const-string v10, "end"

    const-string v11, "middle"

    const-string v12, "center"

    const-string v13, "Invalid anchor value: "

    const/high16 v14, -0x80000000

    const/4 v15, -0x1

    const/16 v5, 0x2c

    const/4 v8, 0x0

    if-eqz v7, :cond_a6

    :try_start_34
    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eq v4, v15, :cond_87

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_43
    .catch Ljava/lang/NumberFormatException; {:try_start_34 .. :try_end_43} :catch_19c

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_1b4

    goto :goto_6e

    :sswitch_4b
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_52

    goto :goto_6e

    :cond_52
    const/4 v15, 0x3

    goto :goto_6e

    :sswitch_54
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5b

    goto :goto_6e

    :cond_5b
    const/4 v15, 0x2

    goto :goto_6e

    :sswitch_5d
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_64

    goto :goto_6e

    :cond_64
    const/4 v15, 0x1

    goto :goto_6e

    :sswitch_66
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6d

    goto :goto_6e

    :cond_6d
    const/4 v15, 0x0

    :goto_6e
    packed-switch v15, :pswitch_data_1c6

    :try_start_71
    invoke-virtual {v13, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v5, -0x80000000

    goto :goto_80

    :pswitch_7b
    const/4 v5, 0x0

    goto :goto_80

    :pswitch_7d
    const/4 v5, 0x2

    goto :goto_80

    :pswitch_7f
    const/4 v5, 0x1

    :goto_80
    iput v5, v0, Lz4/b$b;->g:I

    invoke-virtual {v6, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_89

    :cond_87
    iput v14, v0, Lz4/b$b;->g:I

    :goto_89
    const-string v4, "%"

    invoke-virtual {v6, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9b

    invoke-static {v6}, Lz4/e;->a(Ljava/lang/String;)F

    move-result v3

    iput v3, v0, Lz4/b$b;->e:F

    iput v8, v0, Lz4/b$b;->f:I

    goto/16 :goto_c

    :cond_9b
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    iput v4, v0, Lz4/b$b;->e:F

    iput v3, v0, Lz4/b$b;->f:I

    goto/16 :goto_c

    :cond_a6
    const-string v7, "align"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10b

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_b1
    .catch Ljava/lang/NumberFormatException; {:try_start_71 .. :try_end_b1} :catch_19c

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_1d2

    :goto_b8
    const/4 v3, -0x1

    goto :goto_f1

    :sswitch_ba
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c1

    goto :goto_b8

    :cond_c1
    const/4 v3, 0x5

    goto :goto_f1

    :sswitch_c3
    const-string v3, "right"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_cc

    goto :goto_b8

    :cond_cc
    const/4 v3, 0x4

    goto :goto_f1

    :sswitch_ce
    const-string v3, "left"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d7

    goto :goto_b8

    :cond_d7
    const/4 v3, 0x3

    goto :goto_f1

    :sswitch_d9
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e0

    goto :goto_b8

    :cond_e0
    const/4 v3, 0x2

    goto :goto_f1

    :sswitch_e2
    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f1

    goto :goto_b8

    :sswitch_e9
    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f0

    goto :goto_b8

    :cond_f0
    const/4 v3, 0x0

    :cond_f1
    :goto_f1
    packed-switch v3, :pswitch_data_1ec

    :try_start_f4
    const-string v3, "Invalid alignment value: "

    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    goto :goto_107

    :pswitch_ff
    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_107

    :pswitch_102
    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_107

    :pswitch_105
    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    :goto_107
    iput-object v3, v0, Lz4/b$b;->d:Landroid/text/Layout$Alignment;

    goto/16 :goto_c

    :cond_10b
    const-string v7, "position"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16e

    invoke-virtual {v6, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-eq v4, v15, :cond_164

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_122
    .catch Ljava/lang/NumberFormatException; {:try_start_f4 .. :try_end_122} :catch_19c

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_1fc

    goto :goto_14d

    :sswitch_12a
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_131

    goto :goto_14d

    :cond_131
    const/4 v15, 0x3

    goto :goto_14d

    :sswitch_133
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13a

    goto :goto_14d

    :cond_13a
    const/4 v15, 0x2

    goto :goto_14d

    :sswitch_13c
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_143

    goto :goto_14d

    :cond_143
    const/4 v15, 0x1

    goto :goto_14d

    :sswitch_145
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_14c

    goto :goto_14d

    :cond_14c
    const/4 v15, 0x0

    :goto_14d
    packed-switch v15, :pswitch_data_20e

    :try_start_150
    invoke-virtual {v13, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v3, -0x80000000

    goto :goto_15d

    :pswitch_15a
    const/4 v3, 0x0

    goto :goto_15d

    :pswitch_15c
    const/4 v3, 0x2

    :goto_15d
    :pswitch_15d
    iput v3, v0, Lz4/b$b;->i:I

    invoke-virtual {v6, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_166

    :cond_164
    iput v14, v0, Lz4/b$b;->i:I

    :goto_166
    invoke-static {v6}, Lz4/e;->a(Ljava/lang/String;)F

    move-result v3

    iput v3, v0, Lz4/b$b;->h:F

    goto/16 :goto_c

    :cond_16e
    const-string v3, "size"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17e

    invoke-static {v6}, Lz4/e;->a(Ljava/lang/String;)F

    move-result v3

    iput v3, v0, Lz4/b$b;->j:F

    goto/16 :goto_c

    :cond_17e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unknown cue setting "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19a
    .catch Ljava/lang/NumberFormatException; {:try_start_150 .. :try_end_19a} :catch_19c

    goto/16 :goto_c

    :catch_19c
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Skipping bad cue setting: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c

    :cond_1b3
    return-void

    :sswitch_data_1b4
    .sparse-switch
        -0x514d33ab -> :sswitch_66
        -0x4009266b -> :sswitch_5d
        0x188db -> :sswitch_54
        0x68ac462 -> :sswitch_4b
    .end sparse-switch

    :pswitch_data_1c6
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_7f
        :pswitch_7d
        :pswitch_7b
    .end packed-switch

    :sswitch_data_1d2
    .sparse-switch
        -0x514d33ab -> :sswitch_e9
        -0x4009266b -> :sswitch_e2
        0x188db -> :sswitch_d9
        0x32a007 -> :sswitch_ce
        0x677c21c -> :sswitch_c3
        0x68ac462 -> :sswitch_ba
    .end sparse-switch

    :pswitch_data_1ec
    .packed-switch 0x0
        :pswitch_105
        :pswitch_105
        :pswitch_102
        :pswitch_ff
        :pswitch_102
        :pswitch_ff
    .end packed-switch

    :sswitch_data_1fc
    .sparse-switch
        -0x514d33ab -> :sswitch_145
        -0x4009266b -> :sswitch_13c
        0x188db -> :sswitch_133
        0x68ac462 -> :sswitch_12a
    .end sparse-switch

    :pswitch_data_20e
    .packed-switch 0x0
        :pswitch_15d
        :pswitch_15d
        :pswitch_15c
        :pswitch_15a
    .end packed-switch
.end method

.method public static d(Ljava/lang/String;Lz4/b$b;)V
    .registers 18

    move-object/from16 v0, p0

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    new-instance v2, Ljava/util/Stack;

    invoke-direct {v2}, Ljava/util/Stack;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_1a7

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/4 v6, 0x3

    const-string v7, " "

    const/4 v8, 0x2

    const/16 v9, 0x3e

    const/16 v10, 0x3c

    const/16 v11, 0x26

    const/4 v12, -0x1

    const/4 v13, 0x1

    if-eq v5, v11, :cond_119

    if-eq v5, v10, :cond_2f

    invoke-virtual {v1, v5}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1a4

    :cond_2f
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v10

    if-lt v5, v10, :cond_3a

    :cond_37
    :goto_37
    move v4, v5

    goto/16 :goto_1a4

    :cond_3a
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v11, 0x2f

    if-ne v10, v11, :cond_44

    const/4 v10, 0x1

    goto :goto_45

    :cond_44
    const/4 v10, 0x0

    :goto_45
    invoke-virtual {v0, v9, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    if-ne v5, v12, :cond_50

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    goto :goto_52

    :cond_50
    add-int/lit8 v5, v5, 0x1

    :goto_52
    add-int/lit8 v9, v5, -0x2

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v14, v11, :cond_5c

    const/4 v11, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v11, 0x0

    :goto_5d
    if-eqz v10, :cond_61

    const/4 v14, 0x2

    goto :goto_62

    :cond_61
    const/4 v14, 0x1

    :goto_62
    add-int/2addr v4, v14

    if-eqz v11, :cond_66

    goto :goto_68

    :cond_66
    add-int/lit8 v9, v5, -0x1

    :goto_68
    invoke-virtual {v0, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v9, "\\s+"

    invoke-virtual {v4, v9, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_7e

    const/4 v4, 0x0

    goto :goto_92

    :cond_7e
    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_8c

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :cond_8c
    const-string v7, "\\."

    invoke-virtual {v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    :goto_92
    if-eqz v4, :cond_116

    aget-object v7, v4, v3

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_1bc

    :goto_a0
    const/4 v6, -0x1

    goto :goto_e1

    :sswitch_a2
    const-string v6, "lang"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ab

    goto :goto_a0

    :cond_ab
    const/4 v6, 0x5

    goto :goto_e1

    :sswitch_ad
    const-string v6, "v"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b6

    goto :goto_a0

    :cond_b6
    const/4 v6, 0x4

    goto :goto_e1

    :sswitch_b8
    const-string v8, "u"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e1

    goto :goto_a0

    :sswitch_c1
    const-string v6, "i"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ca

    goto :goto_a0

    :cond_ca
    const/4 v6, 0x2

    goto :goto_e1

    :sswitch_cc
    const-string v6, "c"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d5

    goto :goto_a0

    :cond_d5
    const/4 v6, 0x1

    goto :goto_e1

    :sswitch_d7
    const-string v6, "b"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e0

    goto :goto_a0

    :cond_e0
    const/4 v6, 0x0

    :cond_e1
    :goto_e1
    packed-switch v6, :pswitch_data_1d6

    goto :goto_116

    :pswitch_e5
    if-eqz v10, :cond_104

    :cond_e7
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_ef

    goto/16 :goto_37

    :cond_ef
    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lz4/c$a;

    invoke-static {v6, v1}, Lz4/c;->a(Lz4/c$a;Landroid/text/SpannableStringBuilder;)V

    iget-object v6, v6, Lz4/c$a;->a:Ljava/lang/String;

    aget-object v7, v4, v3

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e7

    goto/16 :goto_37

    :cond_104
    if-nez v11, :cond_37

    new-instance v6, Lz4/c$a;

    aget-object v4, v4, v3

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-direct {v6, v4, v7}, Lz4/c$a;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v6}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_37

    :cond_116
    :goto_116
    move v4, v5

    goto/16 :goto_e

    :cond_119
    add-int/lit8 v4, v4, 0x1

    const/16 v14, 0x3b

    invoke-virtual {v0, v14, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v14

    const/16 v15, 0x20

    invoke-virtual {v0, v15, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-ne v14, v12, :cond_12b

    move v14, v3

    goto :goto_132

    :cond_12b
    if-ne v3, v12, :cond_12e

    goto :goto_132

    :cond_12e
    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v14

    :goto_132
    if-eq v14, v12, :cond_1a1

    invoke-virtual {v0, v4, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_1e6

    :goto_142
    const/4 v6, -0x1

    goto :goto_16d

    :sswitch_144
    const-string v5, "nbsp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16d

    goto :goto_142

    :sswitch_14d
    const-string v5, "amp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_156

    goto :goto_142

    :cond_156
    const/4 v6, 0x2

    goto :goto_16d

    :sswitch_158
    const-string v5, "lt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_161

    goto :goto_142

    :cond_161
    const/4 v6, 0x1

    goto :goto_16d

    :sswitch_163
    const-string v5, "gt"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16c

    goto :goto_142

    :cond_16c
    const/4 v6, 0x0

    :cond_16d
    :goto_16d
    packed-switch v6, :pswitch_data_1f8

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ignoring unsupported entity: \'&"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ";\'"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "WebvttCueParser"

    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_198

    :pswitch_189
    invoke-virtual {v1, v15}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_198

    :pswitch_18d
    invoke-virtual {v1, v11}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_198

    :pswitch_191
    invoke-virtual {v1, v10}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    goto :goto_198

    :pswitch_195
    invoke-virtual {v1, v9}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :goto_198
    if-ne v14, v3, :cond_19d

    invoke-virtual {v1, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_19d
    add-int/lit8 v14, v14, 0x1

    move v4, v14

    goto :goto_1a4

    :cond_1a1
    invoke-virtual {v1, v5}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :goto_1a4
    const/4 v3, 0x0

    goto/16 :goto_e

    :cond_1a7
    :goto_1a7
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b7

    invoke-virtual {v2}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz4/c$a;

    invoke-static {v0, v1}, Lz4/c;->a(Lz4/c$a;Landroid/text/SpannableStringBuilder;)V

    goto :goto_1a7

    :cond_1b7
    move-object/from16 v0, p1

    iput-object v1, v0, Lz4/b$b;->c:Landroid/text/SpannableStringBuilder;

    return-void

    :sswitch_data_1bc
    .sparse-switch
        0x62 -> :sswitch_d7
        0x63 -> :sswitch_cc
        0x69 -> :sswitch_c1
        0x75 -> :sswitch_b8
        0x76 -> :sswitch_ad
        0x3291ee -> :sswitch_a2
    .end sparse-switch

    :pswitch_data_1d6
    .packed-switch 0x0
        :pswitch_e5
        :pswitch_e5
        :pswitch_e5
        :pswitch_e5
        :pswitch_e5
        :pswitch_e5
    .end packed-switch

    :sswitch_data_1e6
    .sparse-switch
        0xced -> :sswitch_163
        0xd88 -> :sswitch_158
        0x179c4 -> :sswitch_14d
        0x337f11 -> :sswitch_144
    .end sparse-switch

    :pswitch_data_1f8
    .packed-switch 0x0
        :pswitch_195
        :pswitch_191
        :pswitch_18d
        :pswitch_189
    .end packed-switch
.end method

###### Class z4.c.a (z4.c$a)
.class public final Lz4/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lz4/c$a;->b:I

    iput-object p1, p0, Lz4/c$a;->a:Ljava/lang/String;

    return-void
.end method
