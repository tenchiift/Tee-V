###### Class com.google.android.exoplayer2.source.rtsp.h (com.google.android.exoplayer2.source.rtsp.h)
.class public final Lcom/google/android/exoplayer2/source/rtsp/h;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/regex/Pattern;

.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:Ljava/util/regex/Pattern;

.field public static final f:Ljava/util/regex/Pattern;

.field public static final g:Ljava/lang/String;

.field public static final h:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const-string v0, "([A-Z_]+) (.*) RTSP/1\\.0"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->a:Ljava/util/regex/Pattern;

    const-string v0, "RTSP/1\\.0 (\\d+) (.+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->b:Ljava/util/regex/Pattern;

    const-string v0, "Content-Length:\\s?(\\d+)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->c:Ljava/util/regex/Pattern;

    const-string v0, "([\\w$\\-_.+]+)(?:;\\s?timeout=(\\d+))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->d:Ljava/util/regex/Pattern;

    const-string v0, "Digest realm=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\",\\s?(?:domain=\"(.+)\",\\s?)?nonce=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\"(?:,\\s?opaque=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\")?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->e:Ljava/util/regex/Pattern;

    const-string v0, "Basic realm=\"([^\"\\x00-\\x08\\x0A-\\x1f\\x7f]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->f:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [B

    const/4 v3, 0x0

    const/16 v4, 0xa

    aput-byte v4, v2, v3

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->g:Ljava/lang/String;

    new-instance v0, Ljava/lang/String;

    new-array v1, v1, [B

    fill-array-data v1, :array_4e

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    sput-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->h:Ljava/lang/String;

    return-void

    nop

    :array_4e
    .array-data 1
        0xdt
        0xat
    .end array-data
.end method

.method public static a(Ljava/lang/String;)Lq9/l0;
    .registers 20

    move-object/from16 v0, p0

    if-nez v0, :cond_9

    sget-object v0, Lq9/r;->b:Lq9/r$b;

    sget-object v0, Lq9/l0;->e:Lq9/l0;

    return-object v0

    :cond_9
    new-instance v1, Lq9/r$a;

    invoke-direct {v1}, Lq9/r$a;-><init>()V

    sget v2, Ld7/j0;->a:I

    const-string v2, ",\\s?"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1a
    if-ge v5, v2, :cond_f7

    aget-object v6, v0, v5

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/16 v8, 0xb

    const/16 v9, 0xa

    const/16 v10, 0x9

    const/16 v11, 0x8

    const/4 v12, 0x7

    const/4 v13, 0x6

    const/4 v14, 0x5

    const/4 v15, 0x4

    const/16 v16, 0x3

    const/16 v17, 0x2

    const/16 v18, 0x1

    sparse-switch v7, :sswitch_data_fc

    :goto_3a
    const/4 v6, -0x1

    goto/16 :goto_ca

    :sswitch_3d
    const-string v7, "DESCRIBE"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_46

    goto :goto_3a

    :cond_46
    const/16 v6, 0xb

    goto/16 :goto_ca

    :sswitch_4a
    const-string v7, "ANNOUNCE"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_53

    goto :goto_3a

    :cond_53
    const/16 v6, 0xa

    goto/16 :goto_ca

    :sswitch_57
    const-string v7, "SETUP"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_60

    goto :goto_3a

    :cond_60
    const/16 v6, 0x9

    goto/16 :goto_ca

    :sswitch_64
    const-string v7, "PAUSE"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6d

    goto :goto_3a

    :cond_6d
    const/16 v6, 0x8

    goto/16 :goto_ca

    :sswitch_71
    const-string v7, "SET_PARAMETER"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7a

    goto :goto_3a

    :cond_7a
    const/4 v6, 0x7

    goto :goto_ca

    :sswitch_7c
    const-string v7, "REDIRECT"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_85

    goto :goto_3a

    :cond_85
    const/4 v6, 0x6

    goto :goto_ca

    :sswitch_87
    const-string v7, "PLAY"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_90

    goto :goto_3a

    :cond_90
    const/4 v6, 0x5

    goto :goto_ca

    :sswitch_92
    const-string v7, "PLAY_NOTIFY"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9b

    goto :goto_3a

    :cond_9b
    const/4 v6, 0x4

    goto :goto_ca

    :sswitch_9d
    const-string v7, "OPTIONS"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a6

    goto :goto_3a

    :cond_a6
    const/4 v6, 0x3

    goto :goto_ca

    :sswitch_a8
    const-string v7, "GET_PARAMETER"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b1

    goto :goto_3a

    :cond_b1
    const/4 v6, 0x2

    goto :goto_ca

    :sswitch_b3
    const-string v7, "TEARDOWN"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_bd

    goto/16 :goto_3a

    :cond_bd
    const/4 v6, 0x1

    goto :goto_ca

    :sswitch_bf
    const-string v7, "RECORD"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c9

    goto/16 :goto_3a

    :cond_c9
    const/4 v6, 0x0

    :goto_ca
    packed-switch v6, :pswitch_data_12e

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :pswitch_d3
    const/4 v8, 0x2

    goto :goto_ec

    :pswitch_d5
    const/4 v8, 0x1

    goto :goto_ec

    :pswitch_d7
    const/16 v8, 0xa

    goto :goto_ec

    :pswitch_da
    const/4 v8, 0x5

    goto :goto_ec

    :pswitch_dc
    const/16 v8, 0x9

    goto :goto_ec

    :pswitch_df
    const/4 v8, 0x6

    goto :goto_ec

    :pswitch_e1
    const/4 v8, 0x7

    goto :goto_ec

    :pswitch_e3
    const/4 v8, 0x4

    goto :goto_ec

    :pswitch_e5
    const/4 v8, 0x3

    goto :goto_ec

    :pswitch_e7
    const/16 v8, 0xc

    goto :goto_ec

    :pswitch_ea
    const/16 v8, 0x8

    :goto_ec
    :pswitch_ec
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1a

    :cond_f7
    invoke-virtual {v1}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v0

    return-object v0

    :sswitch_data_fc
    .sparse-switch
        -0x70269faf -> :sswitch_bf
        -0x3480a9fc -> :sswitch_b3
        -0x29e53a40 -> :sswitch_a8
        -0x1faded82 -> :sswitch_9d
        -0x5073d4c -> :sswitch_92
        0x258334 -> :sswitch_87
        0x62e7dc -> :sswitch_7c
        0x43f13cc -> :sswitch_71
        0x4862dd6 -> :sswitch_64
        0x4b2425d -> :sswitch_57
        0x7ed8469 -> :sswitch_4a
        0x6b56a6cb -> :sswitch_3d
    .end sparse-switch

    :pswitch_data_12e
    .packed-switch 0x0
        :pswitch_ea
        :pswitch_e7
        :pswitch_e5
        :pswitch_e3
        :pswitch_e1
        :pswitch_df
        :pswitch_dc
        :pswitch_ec
        :pswitch_da
        :pswitch_d7
        :pswitch_d5
        :pswitch_d3
    .end packed-switch
.end method

.method public static b(Ljava/lang/String;)Lcom/google/android/exoplayer2/source/rtsp/c;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    sget-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->e:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const-string v2, ""

    const/4 v3, 0x1

    if-eqz v1, :cond_30

    new-instance p0, Lcom/google/android/exoplayer2/source/rtsp/c;

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x4

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    sget v4, Lp9/f;->a:I

    if-nez v0, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v2, v0

    :goto_2b
    const/4 v0, 0x2

    invoke-direct {p0, v1, v0, v3, v2}, Lcom/google/android/exoplayer2/source/rtsp/c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_30
    sget-object v0, Lcom/google/android/exoplayer2/source/rtsp/h;->f:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_49

    new-instance p0, Lcom/google/android/exoplayer2/source/rtsp/c;

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0, v0, v3, v2, v2}, Lcom/google/android/exoplayer2/source/rtsp/c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_49
    const-string v0, "Invalid WWW-Authenticate header "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method

.method public static c(Ln6/i;)Lq9/l0;
    .registers 12

    new-instance v0, Lq9/r$a;

    invoke-direct {v0}, Lq9/r$a;-><init>()V

    iget v1, p0, Ln6/i;->b:I

    invoke-static {v1}, Lcom/google/android/exoplayer2/source/rtsp/h;->d(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ln6/i;->a:Landroid/net/Uri;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const/4 v2, 0x2

    const-string v5, "RTSP/1.0"

    aput-object v5, v3, v2

    sget v5, Ld7/j0;->a:I

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "%s %s %s"

    invoke-static {v5, v6, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lq9/r$a;->b(Ljava/lang/Object;)V

    iget-object p0, p0, Ln6/i;->c:Lcom/google/android/exoplayer2/source/rtsp/e;

    iget-object p0, p0, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    iget-object v3, p0, Lq9/u;->d:Lq9/t;

    iget-object v5, v3, Lq9/t;->b:Lq9/v;

    if-nez v5, :cond_38

    invoke-virtual {v3}, Lq9/t;->p()Lq9/m0$b;

    move-result-object v5

    iput-object v5, v3, Lq9/t;->b:Lq9/v;

    :cond_38
    invoke-virtual {v5}, Lq9/p;->F()Lq9/v0;

    move-result-object v3

    :cond_3c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p0, v5}, Lq9/s;->b(Ljava/lang/String;)Lq9/r;

    move-result-object v6

    const/4 v7, 0x0

    :goto_4d
    invoke-virtual {v6}, Ljava/util/AbstractCollection;->size()I

    move-result v8

    if-ge v7, v8, :cond_3c

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    new-array v9, v2, [Ljava/lang/Object;

    aput-object v5, v9, v4

    aput-object v8, v9, v1

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "%s: %s"

    invoke-static {v8, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_4d

    :cond_6b
    const-string p0, ""

    invoke-virtual {v0, p0}, Lq9/r$a;->b(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Lq9/r$a;->b(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lq9/r$a;->c()Lq9/l0;

    move-result-object p0

    return-object p0
.end method

.method public static d(I)Ljava/lang/String;
    .registers 1

    packed-switch p0, :pswitch_data_2e

    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :pswitch_9
    const-string p0, "TEARDOWN"

    return-object p0

    :pswitch_c
    const-string p0, "SET_PARAMETER"

    return-object p0

    :pswitch_f
    const-string p0, "SETUP"

    return-object p0

    :pswitch_12
    const-string p0, "REDIRECT"

    return-object p0

    :pswitch_15
    const-string p0, "RECORD"

    return-object p0

    :pswitch_18
    const-string p0, "PLAY_NOTIFY"

    return-object p0

    :pswitch_1b
    const-string p0, "PLAY"

    return-object p0

    :pswitch_1e
    const-string p0, "PAUSE"

    return-object p0

    :pswitch_21
    const-string p0, "OPTIONS"

    return-object p0

    :pswitch_24
    const-string p0, "GET_PARAMETER"

    return-object p0

    :pswitch_27
    const-string p0, "DESCRIBE"

    return-object p0

    :pswitch_2a
    const-string p0, "ANNOUNCE"

    return-object p0

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
    .end packed-switch
.end method

###### Class com.google.android.exoplayer2.source.rtsp.h.a (com.google.android.exoplayer2.source.rtsp.h$a)
.class public final Lcom/google/android/exoplayer2/source/rtsp/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/h$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/h$a;->b:Ljava/lang/String;

    return-void
.end method
