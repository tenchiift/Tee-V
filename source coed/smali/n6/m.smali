###### Class n6.m (n6.m)
.class public final Ln6/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/regex/Pattern;

.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "([a-z])=\\s?(.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ln6/m;->a:Ljava/util/regex/Pattern;

    const-string v0, "([0-9A-Za-z-]+)(?::(.*))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ln6/m;->b:Ljava/util/regex/Pattern;

    const-string v0, "(\\S+)\\s(\\S+)\\s(\\S+)\\s(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ln6/m;->c:Ljava/util/regex/Pattern;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ln6/l;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    new-instance v0, Ln6/l$a;

    invoke-direct {v0}, Ln6/l$a;-><init>()V

    sget-object v1, Lcom/google/android/exoplayer2/source/rtsp/h;->h:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_10

    :cond_e
    sget-object v1, Lcom/google/android/exoplayer2/source/rtsp/h;->g:Ljava/lang/String;

    :goto_10
    sget v2, Ld7/j0;->a:I

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v4

    const/4 v5, 0x0

    :goto_1c
    iget-object v7, v0, Ln6/l$a;->b:Lq9/r$a;

    if-ge v5, v1, :cond_1f7

    aget-object v8, p0, v5

    const-string v9, ""

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2c

    goto/16 :goto_1e0

    :cond_2c
    sget-object v10, Ln6/m;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-eqz v11, :cond_1e4

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v13, 0x2

    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v14

    packed-switch v14, :pswitch_data_216

    :pswitch_4f
    goto/16 :goto_1e0

    :pswitch_51
    const-string v7, "z"

    :goto_53
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    goto/16 :goto_1e0

    :pswitch_59
    const-string v7, "v"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    const-string v7, "0"

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6b

    goto/16 :goto_1e0

    :cond_6b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "SDP version "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not supported."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :pswitch_83
    const-string v7, "u"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    iput-object v7, v0, Ln6/l$a;->g:Landroid/net/Uri;

    goto/16 :goto_1e0

    :pswitch_93
    const-string v7, "t"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    iput-object v10, v0, Ln6/l$a;->f:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_9f
    const-string v7, "s"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    iput-object v10, v0, Ln6/l$a;->d:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_ab
    const-string v7, "r"

    goto :goto_53

    :pswitch_ae
    const-string v7, "p"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    iput-object v10, v0, Ln6/l$a;->l:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_ba
    const-string v7, "o"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    iput-object v10, v0, Ln6/l$a;->e:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_c6
    const-string v8, "m"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1e0

    if-eqz v6, :cond_e0

    :try_start_d0
    invoke-virtual {v6}, Ln6/a$a;->a()Ln6/a;

    move-result-object v6

    invoke-virtual {v7, v6}, Lq9/r$a;->b(Ljava/lang/Object;)V
    :try_end_d7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d0 .. :try_end_d7} :catch_da
    .catch Ljava/lang/IllegalStateException; {:try_start_d0 .. :try_end_d7} :catch_d8

    goto :goto_e0

    :catch_d8
    move-exception p0

    goto :goto_db

    :catch_da
    move-exception p0

    :goto_db
    invoke-static {p0, v4}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_e0
    :goto_e0
    sget-object v6, Ln6/m;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    const-string v8, "Malformed SDP media description line: "

    if-eqz v7, :cond_126

    invoke-virtual {v6, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v11, 0x3

    invoke-virtual {v6, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v12, 0x4

    invoke-virtual {v6, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_10c
    new-instance v12, Ln6/a$a;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v12, v9, v7, v6, v11}, Ln6/a$a;-><init>(ILjava/lang/String;ILjava/lang/String;)V
    :try_end_119
    .catch Ljava/lang/NumberFormatException; {:try_start_10c .. :try_end_119} :catch_11c

    move-object v6, v12

    goto/16 :goto_1e0

    :catch_11c
    move-exception p0

    invoke-virtual {v8, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_126
    invoke-virtual {v8, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :pswitch_12f
    const-string v7, "k"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    if-nez v6, :cond_13d

    iput-object v10, v0, Ln6/l$a;->i:Ljava/lang/String;

    goto/16 :goto_1e0

    :cond_13d
    iput-object v10, v6, Ln6/a$a;->i:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_141
    const-string v7, "i"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    if-nez v6, :cond_14f

    iput-object v10, v0, Ln6/l$a;->j:Ljava/lang/String;

    goto/16 :goto_1e0

    :cond_14f
    iput-object v10, v6, Ln6/a$a;->g:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_153
    const-string v7, "e"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    iput-object v10, v0, Ln6/l$a;->k:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_15f
    const-string v7, "c"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    if-nez v6, :cond_16d

    iput-object v10, v0, Ln6/l$a;->h:Ljava/lang/String;

    goto/16 :goto_1e0

    :cond_16d
    iput-object v10, v6, Ln6/a$a;->h:Ljava/lang/String;

    goto/16 :goto_1e0

    :pswitch_171
    const-string v7, "b"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    const-string v7, ":\\s?"

    invoke-virtual {v10, v7, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    if-ne v8, v13, :cond_184

    const/4 v8, 0x1

    goto :goto_185

    :cond_184
    const/4 v8, 0x0

    :goto_185
    invoke-static {v8}, Ld7/a;->b(Z)V

    aget-object v7, v7, v11

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    if-nez v6, :cond_195

    mul-int/lit16 v7, v7, 0x3e8

    iput v7, v0, Ln6/l$a;->c:I

    goto :goto_1e0

    :cond_195
    mul-int/lit16 v7, v7, 0x3e8

    iput v7, v6, Ln6/a$a;->f:I

    goto :goto_1e0

    :pswitch_19a
    const-string v7, "a"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e0

    sget-object v7, Ln6/m;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_1cd

    invoke-virtual {v7, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    sget v10, Lp9/f;->a:I

    if-nez v7, :cond_1be

    goto :goto_1bf

    :cond_1be
    move-object v9, v7

    :goto_1bf
    if-nez v6, :cond_1c7

    iget-object v7, v0, Ln6/l$a;->a:Ljava/util/HashMap;

    invoke-virtual {v7, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e0

    :cond_1c7
    iget-object v7, v6, Ln6/a$a;->e:Ljava/util/HashMap;

    invoke-virtual {v7, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e0

    :cond_1cd
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Malformed Attribute line: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_1e0
    :goto_1e0
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1c

    :cond_1e4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Malformed SDP line: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_1f7
    if-eqz v6, :cond_209

    :try_start_1f9
    invoke-virtual {v6}, Ln6/a$a;->a()Ln6/a;

    move-result-object p0

    invoke-virtual {v7, p0}, Lq9/r$a;->b(Ljava/lang/Object;)V
    :try_end_200
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f9 .. :try_end_200} :catch_203
    .catch Ljava/lang/IllegalStateException; {:try_start_1f9 .. :try_end_200} :catch_201

    goto :goto_209

    :catch_201
    move-exception p0

    goto :goto_204

    :catch_203
    move-exception p0

    :goto_204
    invoke-static {p0, v4}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_209
    :goto_209
    :try_start_209
    invoke-virtual {v0}, Ln6/l$a;->a()Ln6/l;

    move-result-object p0
    :try_end_20d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_209 .. :try_end_20d} :catch_210
    .catch Ljava/lang/IllegalStateException; {:try_start_209 .. :try_end_20d} :catch_20e

    return-object p0

    :catch_20e
    move-exception p0

    goto :goto_211

    :catch_210
    move-exception p0

    :goto_211
    invoke-static {p0, v4}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :pswitch_data_216
    .packed-switch 0x61
        :pswitch_19a
        :pswitch_171
        :pswitch_15f
        :pswitch_4f
        :pswitch_153
        :pswitch_4f
        :pswitch_4f
        :pswitch_4f
        :pswitch_141
        :pswitch_4f
        :pswitch_12f
        :pswitch_4f
        :pswitch_c6
        :pswitch_4f
        :pswitch_ba
        :pswitch_ae
        :pswitch_4f
        :pswitch_ab
        :pswitch_9f
        :pswitch_93
        :pswitch_83
        :pswitch_59
        :pswitch_4f
        :pswitch_4f
        :pswitch_4f
        :pswitch_51
    .end packed-switch
.end method
