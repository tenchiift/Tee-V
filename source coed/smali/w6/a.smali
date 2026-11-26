###### Class w6.a (w6.a)
.class public final Lw6/a;
.super Lr6/b;


# static fields
.field public static final g:Ljava/util/regex/Pattern;


# instance fields
.field public final b:Z

.field public final c:Lw6/b;

.field public d:Ljava/util/LinkedHashMap;

.field public e:F

.field public f:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(?:(\\d+):)?(\\d+):(\\d+)[:.](\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lw6/a;->g:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    const-string v0, "SsaDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    const v0, -0x800001

    iput v0, p0, Lw6/a;->e:F

    iput v0, p0, Lw6/a;->f:F

    const/4 v0, 0x0

    if-eqz p1, :cond_43

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_43

    const/4 v1, 0x1

    iput-boolean v1, p0, Lw6/a;->b:Z

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Ld7/j0;->o([B)Ljava/lang/String;

    move-result-object v0

    const-string v2, "Format:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ld7/a;->b(Z)V

    invoke-static {v0}, Lw6/b;->a(Ljava/lang/String;)Lw6/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lw6/a;->c:Lw6/b;

    new-instance v0, Ld7/x;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    invoke-direct {v0, p1}, Ld7/x;-><init>([B)V

    invoke-virtual {p0, v0}, Lw6/a;->d(Ld7/x;)V

    return-void

    :cond_43
    iput-boolean v0, p0, Lw6/a;->b:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lw6/a;->c:Lw6/b;

    return-void
.end method

.method public static c(JLjava/util/ArrayList;Ljava/util/ArrayList;)I
    .registers 8

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_2b

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v3, v1, p0

    if-nez v3, :cond_17

    return v0

    :cond_17
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v3, v1, p0

    if-gez v3, :cond_28

    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    :cond_28
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p2, v0, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    new-instance p0, Ljava/util/ArrayList;

    if-nez v0, :cond_3b

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_46

    :cond_3b
    add-int/lit8 p1, v0, -0x1

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_46
    invoke-virtual {p3, v0, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return v0
.end method

.method public static e(Ljava/lang/String;)J
    .registers 7

    sget-object v0, Lw6/a;->g:Ljava/util/regex/Pattern;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_16

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    :cond_16
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Ld7/j0;->a:I

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide v2, 0xd693a400L

    mul-long v0, v0, v2

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/32 v4, 0x3938700

    mul-long v2, v2, v4

    add-long/2addr v2, v0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/32 v4, 0xf4240

    mul-long v0, v0, v4

    add-long/2addr v0, v2

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x2710

    mul-long v2, v2, v4

    add-long/2addr v2, v0

    return-wide v2
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 26

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ld7/x;

    move/from16 v4, p1

    move-object/from16 v5, p3

    invoke-direct {v3, v5, v4}, Ld7/x;-><init>([BI)V

    iget-boolean v4, v0, Lw6/a;->b:Z

    if-nez v4, :cond_1c

    invoke-virtual {v0, v3}, Lw6/a;->d(Ld7/x;)V

    :cond_1c
    if-eqz v4, :cond_21

    iget-object v4, v0, Lw6/a;->c:Lw6/b;

    goto :goto_22

    :cond_21
    const/4 v4, 0x0

    :goto_22
    invoke-virtual {v3}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_28d

    const-string v7, "Format:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_35

    invoke-static {v6}, Lw6/b;->a(Ljava/lang/String;)Lw6/b;

    move-result-object v4

    goto :goto_22

    :cond_35
    const-string v7, "Dialogue:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4a

    const-string v8, "SsaDecoder"

    if-nez v4, :cond_50

    const-string v7, "Skipping dialogue line before complete format: "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4a
    :goto_4a
    move-object/from16 v16, v3

    move-object/from16 v20, v4

    goto/16 :goto_285

    :cond_50
    iget v9, v4, Lw6/b;->e:I

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    invoke-static {v7}, Ld7/a;->b(Z)V

    const/16 v7, 0x9

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    const-string v10, ","

    invoke-virtual {v7, v10, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v7

    array-length v10, v7

    if-eq v10, v9, :cond_72

    const-string v7, "Skipping dialogue line with fewer columns than format: "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4a

    :cond_72
    iget v9, v4, Lw6/b;->a:I

    aget-object v9, v7, v9

    invoke-static {v9}, Lw6/a;->e(Ljava/lang/String;)J

    move-result-wide v9

    const-string v11, "Skipping invalid timing: "

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v14, v9, v12

    if-nez v14, :cond_8d

    invoke-virtual {v11, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4a

    :cond_8d
    iget v14, v4, Lw6/b;->b:I

    aget-object v14, v7, v14

    invoke-static {v14}, Lw6/a;->e(Ljava/lang/String;)J

    move-result-wide v14

    cmp-long v16, v14, v12

    if-nez v16, :cond_a1

    invoke-virtual {v11, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4a

    :cond_a1
    iget-object v6, v0, Lw6/a;->d:Ljava/util/LinkedHashMap;

    const/4 v11, -0x1

    if-eqz v6, :cond_b7

    iget v12, v4, Lw6/b;->c:I

    if-eq v12, v11, :cond_b7

    aget-object v12, v7, v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lw6/c;

    goto :goto_b8

    :cond_b7
    const/4 v6, 0x0

    :goto_b8
    iget v12, v4, Lw6/b;->d:I

    aget-object v7, v7, v12

    sget-object v12, Lw6/c$b;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v12, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    const/4 v5, 0x0

    const/4 v13, -0x1

    :goto_c4
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->find()Z

    move-result v16

    const/4 v11, 0x1

    if-eqz v16, :cond_101

    move-object/from16 v16, v3

    invoke-virtual {v12, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_d4
    invoke-static {v3}, Lw6/c$b;->a(Ljava/lang/String;)Landroid/graphics/PointF;

    move-result-object v17
    :try_end_d8
    .catch Ljava/lang/RuntimeException; {:try_start_d4 .. :try_end_d8} :catch_dc

    if-eqz v17, :cond_dc

    move-object/from16 v5, v17

    :catch_dc
    :cond_dc
    :try_start_dc
    sget-object v11, Lw6/c$b;->d:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_f8

    const/4 v11, 0x1

    invoke-virtual {v3, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw6/c;->a(Ljava/lang/String;)I

    move-result v3
    :try_end_f4
    .catch Ljava/lang/RuntimeException; {:try_start_dc .. :try_end_f4} :catch_f6

    :goto_f4
    const/4 v11, -0x1

    goto :goto_fa

    :catch_f6
    nop

    goto :goto_fd

    :cond_f8
    const/4 v3, -0x1

    goto :goto_f4

    :goto_fa
    if-eq v3, v11, :cond_fd

    move v13, v3

    :cond_fd
    :goto_fd
    move-object/from16 v3, v16

    const/4 v11, -0x1

    goto :goto_c4

    :cond_101
    move-object/from16 v16, v3

    new-instance v3, Lw6/c$b;

    sget-object v3, Lw6/c$b;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    const-string v7, ""

    invoke-virtual {v3, v7}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "\\N"

    const-string v11, "\n"

    invoke-virtual {v3, v7, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "\\n"

    invoke-virtual {v3, v7, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "\\h"

    const-string v11, "\u00a0"

    invoke-virtual {v3, v7, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iget v7, v0, Lw6/a;->e:F

    iget v11, v0, Lw6/a;->f:F

    new-instance v12, Landroid/text/SpannableString;

    invoke-direct {v12, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v3, Lr6/a$a;

    invoke-direct {v3}, Lr6/a$a;-><init>()V

    iput-object v12, v3, Lr6/a$a;->a:Ljava/lang/CharSequence;

    const v17, -0x800001

    if-eqz v6, :cond_1d2

    iget-boolean v0, v6, Lw6/c;->f:Z

    move/from16 v18, v0

    iget-object v0, v6, Lw6/c;->c:Ljava/lang/Integer;

    move-object/from16 v19, v0

    if-eqz v19, :cond_160

    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    move-object/from16 v20, v4

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {v0, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v12}, Landroid/text/SpannableString;->length()I

    move-result v4

    move/from16 v19, v7

    move/from16 v21, v11

    const/16 v7, 0x21

    const/4 v11, 0x0

    invoke-virtual {v12, v0, v11, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_166

    :cond_160
    move-object/from16 v20, v4

    move/from16 v19, v7

    move/from16 v21, v11

    :goto_166
    iget v0, v6, Lw6/c;->d:F

    cmpl-float v4, v0, v17

    if-eqz v4, :cond_177

    cmpl-float v4, v21, v17

    if-eqz v4, :cond_177

    div-float v0, v0, v21

    iput v0, v3, Lr6/a$a;->k:F

    const/4 v11, 0x1

    iput v11, v3, Lr6/a$a;->j:I

    :cond_177
    iget-boolean v0, v6, Lw6/c;->e:Z

    if-eqz v0, :cond_18e

    if-eqz v18, :cond_18e

    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v4, 0x3

    invoke-direct {v0, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v12}, Landroid/text/SpannableString;->length()I

    move-result v4

    const/16 v7, 0x21

    const/4 v11, 0x0

    invoke-virtual {v12, v0, v11, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1b0

    :cond_18e
    const/16 v7, 0x21

    const/4 v11, 0x0

    if-eqz v0, :cond_1a1

    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v12}, Landroid/text/SpannableString;->length()I

    move-result v4

    invoke-virtual {v12, v0, v11, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1b0

    :cond_1a1
    if-eqz v18, :cond_1b0

    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v4, 0x2

    invoke-direct {v0, v4}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v12}, Landroid/text/SpannableString;->length()I

    move-result v4

    invoke-virtual {v12, v0, v11, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_1b0
    :goto_1b0
    iget-boolean v0, v6, Lw6/c;->g:Z

    if-eqz v0, :cond_1c0

    new-instance v0, Landroid/text/style/UnderlineSpan;

    invoke-direct {v0}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v12}, Landroid/text/SpannableString;->length()I

    move-result v4

    invoke-virtual {v12, v0, v11, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_1c0
    iget-boolean v0, v6, Lw6/c;->h:Z

    if-eqz v0, :cond_1d0

    new-instance v0, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v0}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v12}, Landroid/text/SpannableString;->length()I

    move-result v4

    invoke-virtual {v12, v0, v11, v4, v7}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_1d0
    :goto_1d0
    const/4 v11, -0x1

    goto :goto_1d9

    :cond_1d2
    move-object/from16 v20, v4

    move/from16 v19, v7

    move/from16 v21, v11

    goto :goto_1d0

    :goto_1d9
    if-eq v13, v11, :cond_1dd

    move v11, v13

    goto :goto_1e1

    :cond_1dd
    if-eqz v6, :cond_1e1

    iget v11, v6, Lw6/c;->b:I

    :cond_1e1
    :goto_1e1
    const-string v0, "Unknown alignment: "

    packed-switch v11, :pswitch_data_294

    :pswitch_1e6
    invoke-static {v11, v0, v8}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :pswitch_1e9
    const/4 v4, 0x0

    goto :goto_1f3

    :pswitch_1eb
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_1f3

    :pswitch_1ee
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    goto :goto_1f3

    :pswitch_1f1
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    :goto_1f3
    iput-object v4, v3, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    const/high16 v4, -0x80000000

    packed-switch v11, :pswitch_data_2ae

    :pswitch_1fa
    invoke-static {v11, v0, v8}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :pswitch_1fd
    const/high16 v6, -0x80000000

    goto :goto_205

    :pswitch_200
    const/4 v6, 0x2

    goto :goto_205

    :pswitch_202
    const/4 v6, 0x1

    goto :goto_205

    :pswitch_204
    const/4 v6, 0x0

    :goto_205
    iput v6, v3, Lr6/a$a;->i:I

    packed-switch v11, :pswitch_data_2c8

    :pswitch_20a
    invoke-static {v11, v0, v8}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :pswitch_20d
    const/high16 v11, -0x80000000

    goto :goto_215

    :pswitch_210
    const/4 v11, 0x0

    goto :goto_215

    :pswitch_212
    const/4 v11, 0x1

    goto :goto_215

    :pswitch_214
    const/4 v11, 0x2

    :goto_215
    iput v11, v3, Lr6/a$a;->g:I

    if-eqz v5, :cond_231

    cmpl-float v0, v21, v17

    if-eqz v0, :cond_231

    cmpl-float v0, v19, v17

    if-eqz v0, :cond_231

    iget v0, v5, Landroid/graphics/PointF;->x:F

    div-float v0, v0, v19

    iput v0, v3, Lr6/a$a;->h:F

    iget v0, v5, Landroid/graphics/PointF;->y:F

    div-float v0, v0, v21

    iput v0, v3, Lr6/a$a;->e:F

    const/4 v11, 0x0

    iput v11, v3, Lr6/a$a;->f:I

    goto :goto_26b

    :cond_231
    iget v0, v3, Lr6/a$a;->i:I

    const v4, 0x3d4ccccd    # 0.05f

    const/high16 v5, 0x3f000000    # 0.5f

    const v6, 0x3f733333    # 0.95f

    if-eqz v0, :cond_24f

    const/4 v7, 0x1

    if-eq v0, v7, :cond_24b

    const/4 v8, 0x2

    if-eq v0, v8, :cond_247

    const v0, -0x800001

    goto :goto_254

    :cond_247
    const v0, 0x3f733333    # 0.95f

    goto :goto_254

    :cond_24b
    const/4 v8, 0x2

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_254

    :cond_24f
    const/4 v7, 0x1

    const/4 v8, 0x2

    const v0, 0x3d4ccccd    # 0.05f

    :goto_254
    iput v0, v3, Lr6/a$a;->h:F

    if-eqz v11, :cond_266

    if-eq v11, v7, :cond_264

    if-eq v11, v8, :cond_260

    const v4, -0x800001

    goto :goto_266

    :cond_260
    const v4, 0x3f733333    # 0.95f

    goto :goto_266

    :cond_264
    const/high16 v4, 0x3f000000    # 0.5f

    :cond_266
    :goto_266
    iput v4, v3, Lr6/a$a;->e:F

    const/4 v11, 0x0

    iput v11, v3, Lr6/a$a;->f:I

    :goto_26b
    invoke-virtual {v3}, Lr6/a$a;->a()Lr6/a;

    move-result-object v0

    invoke-static {v9, v10, v2, v1}, Lw6/a;->c(JLjava/util/ArrayList;Ljava/util/ArrayList;)I

    move-result v3

    invoke-static {v14, v15, v2, v1}, Lw6/a;->c(JLjava/util/ArrayList;Ljava/util/ArrayList;)I

    move-result v4

    :goto_277
    if-ge v3, v4, :cond_285

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_277

    :cond_285
    :goto_285
    move-object/from16 v0, p0

    move-object/from16 v3, v16

    move-object/from16 v4, v20

    goto/16 :goto_22

    :cond_28d
    new-instance v0, Lcom/google/android/gms/common/api/internal/p;

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/api/internal/p;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-object v0

    nop

    :pswitch_data_294
    .packed-switch -0x1
        :pswitch_1e9
        :pswitch_1e6
        :pswitch_1f1
        :pswitch_1ee
        :pswitch_1eb
        :pswitch_1f1
        :pswitch_1ee
        :pswitch_1eb
        :pswitch_1f1
        :pswitch_1ee
        :pswitch_1eb
    .end packed-switch

    :pswitch_data_2ae
    .packed-switch -0x1
        :pswitch_1fd
        :pswitch_1fa
        :pswitch_204
        :pswitch_202
        :pswitch_200
        :pswitch_204
        :pswitch_202
        :pswitch_200
        :pswitch_204
        :pswitch_202
        :pswitch_200
    .end packed-switch

    :pswitch_data_2c8
    .packed-switch -0x1
        :pswitch_20d
        :pswitch_20a
        :pswitch_214
        :pswitch_214
        :pswitch_214
        :pswitch_212
        :pswitch_212
        :pswitch_212
        :pswitch_210
        :pswitch_210
        :pswitch_210
    .end packed-switch
.end method

.method public final d(Ld7/x;)V
    .registers 29

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    :cond_4
    :goto_4
    invoke-virtual {v2}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_29e

    const-string v3, "[Script Info]"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x5b

    const/4 v7, 0x1

    if-eqz v3, :cond_71

    :goto_17
    invoke-virtual {v2}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v2}, Ld7/x;->a()I

    move-result v3

    if-eqz v3, :cond_2d

    iget-object v3, v2, Ld7/x;->a:[B

    iget v8, v2, Ld7/x;->b:I

    aget-byte v3, v3, v8

    and-int/lit16 v3, v3, 0xff

    if-eq v3, v6, :cond_4

    :cond_2d
    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    if-eq v3, v4, :cond_37

    goto :goto_17

    :cond_37
    aget-object v3, v0, v5

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v8, "playresx"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_64

    const-string v8, "playresy"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_55

    goto :goto_17

    :cond_55
    :try_start_55
    aget-object v0, v0, v7

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, v1, Lw6/a;->f:F

    goto :goto_17

    :catch_62
    nop

    goto :goto_17

    :cond_64
    aget-object v0, v0, v7

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    iput v0, v1, Lw6/a;->e:F
    :try_end_70
    .catch Ljava/lang/NumberFormatException; {:try_start_55 .. :try_end_70} :catch_62

    goto :goto_17

    :cond_71
    const-string v3, "[V4+ Styles]"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const-string v8, "SsaDecoder"

    if-eqz v3, :cond_287

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v9, 0x0

    :cond_81
    move-object v10, v9

    :goto_82
    invoke-virtual {v2}, Ld7/x;->e()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_283

    invoke-virtual {v2}, Ld7/x;->a()I

    move-result v0

    if-eqz v0, :cond_98

    iget-object v0, v2, Ld7/x;->a:[B

    iget v12, v2, Ld7/x;->b:I

    aget-byte v0, v0, v12

    and-int/lit16 v0, v0, 0xff

    if-eq v0, v6, :cond_283

    :cond_98
    const-string v0, "Format:"

    invoke-virtual {v11, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v12, 0x6

    const/4 v13, -0x1

    const-string v14, ","

    if-eqz v0, :cond_15a

    const/4 v0, 0x7

    invoke-virtual {v11, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v14}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    :goto_bd
    array-length v14, v10

    if-ge v11, v14, :cond_14d

    aget-object v14, v10, v11

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v14}, Ljava/lang/String;->hashCode()I

    move-result v23

    sparse-switch v23, :sswitch_data_2a0

    :goto_d4
    const/4 v0, -0x1

    goto/16 :goto_12e

    :sswitch_d7
    const-string v0, "alignment"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e0

    goto :goto_d4

    :cond_e0
    const/4 v0, 0x7

    goto :goto_12e

    :sswitch_e2
    const-string v0, "fontsize"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_eb

    goto :goto_d4

    :cond_eb
    const/4 v0, 0x6

    goto :goto_12e

    :sswitch_ed
    const-string v0, "name"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f6

    goto :goto_d4

    :cond_f6
    const/4 v0, 0x5

    goto :goto_12e

    :sswitch_f8
    const-string v0, "bold"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_101

    goto :goto_d4

    :cond_101
    const/4 v0, 0x4

    goto :goto_12e

    :sswitch_103
    const-string v0, "primarycolour"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10c

    goto :goto_d4

    :cond_10c
    const/4 v0, 0x3

    goto :goto_12e

    :sswitch_10e
    const-string v0, "strikeout"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_117

    goto :goto_d4

    :cond_117
    const/4 v0, 0x2

    goto :goto_12e

    :sswitch_119
    const-string v0, "underline"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_122

    goto :goto_d4

    :cond_122
    const/4 v0, 0x1

    goto :goto_12e

    :sswitch_124
    const-string v0, "italic"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12d

    goto :goto_d4

    :cond_12d
    const/4 v0, 0x0

    :goto_12e
    packed-switch v0, :pswitch_data_2c2

    goto :goto_148

    :pswitch_132
    move/from16 v16, v11

    goto :goto_148

    :pswitch_135
    move/from16 v18, v11

    goto :goto_148

    :pswitch_138
    move v15, v11

    goto :goto_148

    :pswitch_13a
    move/from16 v19, v11

    goto :goto_148

    :pswitch_13d
    move/from16 v17, v11

    goto :goto_148

    :pswitch_140
    move/from16 v22, v11

    goto :goto_148

    :pswitch_143
    move/from16 v21, v11

    goto :goto_148

    :pswitch_146
    move/from16 v20, v11

    :goto_148
    add-int/lit8 v11, v11, 0x1

    const/4 v0, 0x7

    goto/16 :goto_bd

    :cond_14d
    if-eq v15, v13, :cond_81

    new-instance v14, Lw6/c$a;

    array-length v0, v10

    move/from16 v23, v0

    invoke-direct/range {v14 .. v23}, Lw6/c$a;-><init>(IIIIIIIII)V

    move-object v10, v14

    goto/16 :goto_82

    :cond_15a
    const-string v0, "Style:"

    invoke-virtual {v11, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_27d

    if-nez v10, :cond_16f

    const-string v0, "Skipping \'Style:\' line before \'Format:\' line: "

    invoke-virtual {v0, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_27d

    :cond_16f
    invoke-virtual {v11, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ld7/a;->b(Z)V

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v14}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    array-length v0, v12

    iget v14, v10, Lw6/c$a;->i:I

    const-string v15, "\'"

    const-string v4, "SsaStyle"

    if-eq v0, v14, :cond_1a6

    array-length v0, v12

    sget v12, Ld7/j0;->a:I

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v12, " values, found "

    const-string v13, "): \'"

    const-string v5, "Skipping malformed \'Style:\' line (expected "

    invoke-static {v5, v14, v12, v0, v13}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1a3
    move-object v0, v9

    goto/16 :goto_276

    :cond_1a6
    :try_start_1a6
    new-instance v18, Lw6/c;

    iget v0, v10, Lw6/c$a;->a:I

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v19

    iget v0, v10, Lw6/c$a;->b:I

    if-eq v0, v13, :cond_1c4

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw6/c;->a(Ljava/lang/String;)I

    move-result v0

    move/from16 v20, v0

    goto :goto_1c6

    :catch_1c1
    move-exception v0

    goto/16 :goto_260

    :cond_1c4
    const/16 v20, -0x1

    :goto_1c6
    iget v0, v10, Lw6/c$a;->c:I

    if-eq v0, v13, :cond_1d7

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw6/c;->c(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v21, v0

    goto :goto_1d9

    :cond_1d7
    move-object/from16 v21, v9

    :goto_1d9
    iget v0, v10, Lw6/c$a;->d:I

    if-eq v0, v13, :cond_203

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14
    :try_end_1e3
    .catch Ljava/lang/RuntimeException; {:try_start_1a6 .. :try_end_1e3} :catch_1c1

    :try_start_1e3
    invoke-static {v14}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5
    :try_end_1e7
    .catch Ljava/lang/NumberFormatException; {:try_start_1e3 .. :try_end_1e7} :catch_1e8
    .catch Ljava/lang/RuntimeException; {:try_start_1e3 .. :try_end_1e7} :catch_1c1

    goto :goto_200

    :catch_1e8
    move-exception v0

    :try_start_1e9
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to parse font size: \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v4, v5}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    const v5, -0x800001

    :goto_200
    move/from16 v22, v5

    goto :goto_206

    :cond_203
    const v22, -0x800001

    :goto_206
    iget v0, v10, Lw6/c$a;->e:I

    if-eq v0, v13, :cond_219

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw6/c;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_219

    const/16 v23, 0x1

    goto :goto_21b

    :cond_219
    const/16 v23, 0x0

    :goto_21b
    iget v0, v10, Lw6/c$a;->f:I

    if-eq v0, v13, :cond_22e

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw6/c;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22e

    const/16 v24, 0x1

    goto :goto_230

    :cond_22e
    const/16 v24, 0x0

    :goto_230
    iget v0, v10, Lw6/c$a;->g:I

    if-eq v0, v13, :cond_243

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw6/c;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_243

    const/16 v25, 0x1

    goto :goto_245

    :cond_243
    const/16 v25, 0x0

    :goto_245
    iget v0, v10, Lw6/c$a;->h:I

    if-eq v0, v13, :cond_258

    aget-object v0, v12, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lw6/c;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_258

    const/16 v26, 0x1

    goto :goto_25a

    :cond_258
    const/16 v26, 0x0

    :goto_25a
    invoke-direct/range {v18 .. v26}, Lw6/c;-><init>(Ljava/lang/String;ILjava/lang/Integer;FZZZZ)V
    :try_end_25d
    .catch Ljava/lang/RuntimeException; {:try_start_1e9 .. :try_end_25d} :catch_1c1

    move-object/from16 v0, v18

    goto :goto_276

    :goto_260
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Skipping malformed \'Style:\' line: \'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v4, v5}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1a3

    :goto_276
    if-eqz v0, :cond_27d

    iget-object v4, v0, Lw6/c;->a:Ljava/lang/String;

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27d
    :goto_27d
    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v6, 0x5b

    goto/16 :goto_82

    :cond_283
    iput-object v3, v1, Lw6/a;->d:Ljava/util/LinkedHashMap;

    goto/16 :goto_4

    :cond_287
    const-string v3, "[V4 Styles]"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_296

    const-string v0, "[V4 Styles] are not supported"

    invoke-static {v8, v0}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_296
    const-string v3, "[Events]"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_29e
    return-void

    nop

    :sswitch_data_2a0
    .sparse-switch
        -0x4642c5d0 -> :sswitch_124
        -0x3d363934 -> :sswitch_119
        -0xb7325a4 -> :sswitch_10e
        -0x43a3db2 -> :sswitch_103
        0x2e3a85 -> :sswitch_f8
        0x337a8b -> :sswitch_ed
        0x15d92cd0 -> :sswitch_e2
        0x695fa1e3 -> :sswitch_d7
    .end sparse-switch

    :pswitch_data_2c2
    .packed-switch 0x0
        :pswitch_146
        :pswitch_143
        :pswitch_140
        :pswitch_13d
        :pswitch_13a
        :pswitch_138
        :pswitch_135
        :pswitch_132
    .end packed-switch
.end method
