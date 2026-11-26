###### Class q4.j (q4.j)
.class public final Lq4/j;
.super Ljava/lang/Object;

# interfaces
.implements La5/s$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "La5/s$a<",
        "Lq4/i;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Ljava/util/regex/Pattern;

.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:Ljava/util/regex/Pattern;

.field public static final f:Ljava/util/regex/Pattern;

.field public static final g:Ljava/util/regex/Pattern;

.field public static final h:Ljava/util/regex/Pattern;

.field public static final i:Ljava/util/regex/Pattern;

.field public static final j:Ljava/util/regex/Pattern;

.field public static final k:Ljava/util/regex/Pattern;

.field public static final l:Ljava/util/regex/Pattern;

.field public static final m:Ljava/util/regex/Pattern;

.field public static final n:Ljava/util/regex/Pattern;

.field public static final o:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "BANDWIDTH=(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->a:Ljava/util/regex/Pattern;

    const-string v0, "CODECS=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->b:Ljava/util/regex/Pattern;

    const-string v0, "RESOLUTION=(\\d+x\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->c:Ljava/util/regex/Pattern;

    const-string v0, "#EXTINF:([\\d.]+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->d:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-MEDIA-SEQUENCE:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->e:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-TARGETDURATION:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->f:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-VERSION:(\\d+)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->g:Ljava/util/regex/Pattern;

    const-string v0, "#EXT-X-BYTERANGE:(\\d+(?:@\\d+)?)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->h:Ljava/util/regex/Pattern;

    const-string v0, "METHOD=(NONE|AES-128)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->i:Ljava/util/regex/Pattern;

    const-string v0, "URI=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->j:Ljava/util/regex/Pattern;

    const-string v0, "IV=([^,.*]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->k:Ljava/util/regex/Pattern;

    const-string v0, "TYPE=(AUDIO|VIDEO|SUBTITLES|CLOSED-CAPTIONS)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->l:Ljava/util/regex/Pattern;

    const-string v0, "LANGUAGE=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->m:Ljava/util/regex/Pattern;

    const-string v0, "NAME=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->n:Ljava/util/regex/Pattern;

    const-string v0, "INSTREAM-ID=\"(.+?)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lq4/j;->o:Ljava/util/regex/Pattern;

    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/io/InputStream;)Lq4/i;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lc4/b0;
        }
    .end annotation

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    :goto_f
    :try_start_f
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_93

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_f

    :cond_20
    const-string v2, "#EXT-X-STREAM-INF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lq4/j$a;

    invoke-direct {v1, p1, v0}, Lq4/j$a;-><init>(Ljava/util/LinkedList;Ljava/io/BufferedReader;)V

    invoke-static {v1, p0}, Lq4/j;->c(Lq4/j$a;Ljava/lang/String;)Lq4/f;

    move-result-object p0
    :try_end_34
    .catchall {:try_start_f .. :try_end_34} :catchall_3a

    sget p1, Lb5/r;->a:I

    :try_start_36
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_39} :catch_39

    :catch_39
    return-object p0

    :catchall_3a
    move-exception p0

    goto :goto_a0

    :cond_3c
    :try_start_3c
    const-string v2, "#EXT-X-TARGETDURATION"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXT-X-MEDIA-SEQUENCE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXTINF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXT-X-KEY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXT-X-BYTERANGE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_81

    const-string v2, "#EXT-X-ENDLIST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7d

    goto :goto_81

    :cond_7d
    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_81
    :goto_81
    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lq4/j$a;

    invoke-direct {v1, p1, v0}, Lq4/j$a;-><init>(Ljava/util/LinkedList;Ljava/io/BufferedReader;)V

    invoke-static {v1, p0}, Lq4/j;->d(Lq4/j$a;Ljava/lang/String;)Lq4/g;

    move-result-object p0
    :try_end_8d
    .catchall {:try_start_3c .. :try_end_8d} :catchall_3a

    sget p1, Lb5/r;->a:I

    :try_start_8f
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_92
    .catch Ljava/io/IOException; {:try_start_8f .. :try_end_92} :catch_92

    :catch_92
    return-object p0

    :cond_93
    sget p0, Lb5/r;->a:I

    :try_start_95
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_98} :catch_98

    :catch_98
    new-instance p0, Lc4/b0;

    const-string p1, "Failed to parse the playlist, could not identify any tags."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_a0
    sget p1, Lb5/r;->a:I

    :try_start_a2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_a5
    .catch Ljava/io/IOException; {:try_start_a2 .. :try_end_a5} :catch_a5

    :catch_a5
    throw p0
.end method

.method public static c(Lq4/j$a;Ljava/lang/String;)Lq4/f;
    .registers 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    const/4 v6, -0x1

    move-object v6, v5

    move-object v7, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v19

    const/4 v8, 0x0

    const/16 v21, 0x0

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/16 v24, -0x1

    :cond_22
    :goto_22
    invoke-virtual {v0}, Lq4/j$a;->a()Z

    move-result v9

    if-eqz v9, :cond_170

    invoke-virtual {v0}, Lq4/j$a;->a()Z

    move-result v9

    if-eqz v9, :cond_33

    iget-object v9, v0, Lq4/j$a;->c:Ljava/lang/String;

    iput-object v5, v0, Lq4/j$a;->c:Ljava/lang/String;

    goto :goto_34

    :cond_33
    move-object v9, v5

    :goto_34
    const-string v10, "#EXT-X-MEDIA"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    sget-object v11, Lq4/j;->n:Ljava/util/regex/Pattern;

    if-eqz v10, :cond_db

    sget-object v10, Lq4/j;->l:Ljava/util/regex/Pattern;

    const-string v12, "TYPE"

    invoke-static {v9, v10, v12}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "CLOSED-CAPTIONS"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    sget-object v13, Lq4/j;->m:Ljava/util/regex/Pattern;

    if-eqz v12, :cond_67

    sget-object v10, Lq4/j;->o:Ljava/util/regex/Pattern;

    const-string v11, "INSTREAM-ID"

    invoke-static {v9, v10, v11}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "CC1"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_64

    invoke-static {v9, v13}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v6

    :cond_64
    const/16 v26, 0x0

    goto :goto_22

    :cond_67
    const-string v12, "SUBTITLES"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    sget-object v14, Lq4/j;->j:Ljava/util/regex/Pattern;

    const-string v15, "NAME"

    if-eqz v12, :cond_a5

    invoke-static {v9, v11, v15}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "URI"

    invoke-static {v9, v14, v11}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v13}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v18

    new-instance v9, Le4/o;

    const/16 v16, -0x1

    const/16 v17, -0x1

    move-object v12, v11

    const-string v11, "application/x-mpegURL"

    move-object v13, v12

    const/4 v12, -0x1

    move-object v14, v13

    const/4 v13, -0x1

    move-object v15, v14

    const/high16 v14, -0x40800000    # -1.0f

    move-object/from16 v25, v15

    const/4 v15, -0x1

    move-object/from16 v1, v25

    const/16 v26, 0x0

    invoke-direct/range {v9 .. v19}, Le4/o;-><init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lq4/s;

    invoke-direct {v10, v1, v9}, Lq4/s;-><init>(Ljava/lang/String;Le4/o;)V

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_22

    :cond_a5
    const/16 v26, 0x0

    const-string v1, "AUDIO"

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-static {v9, v13}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v18

    invoke-static {v9, v14}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d7

    invoke-static {v9, v11, v15}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v9, Le4/o;

    const/16 v16, -0x1

    const/16 v17, -0x1

    const-string v11, "application/x-mpegURL"

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/high16 v14, -0x40800000    # -1.0f

    const/4 v15, -0x1

    invoke-direct/range {v9 .. v19}, Le4/o;-><init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lq4/s;

    invoke-direct {v10, v1, v9}, Lq4/s;-><init>(Ljava/lang/String;Le4/o;)V

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_22

    :cond_d7
    move-object/from16 v7, v18

    goto/16 :goto_22

    :cond_db
    const/16 v26, 0x0

    const-string v1, "#EXT-X-STREAM-INF"

    invoke-virtual {v9, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_122

    sget-object v1, Lq4/j;->a:Ljava/util/regex/Pattern;

    const-string v8, "BANDWIDTH"

    invoke-static {v9, v1, v8}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v21

    sget-object v1, Lq4/j;->b:Ljava/util/regex/Pattern;

    invoke-static {v9, v1}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v19

    invoke-static {v9, v11}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v20

    sget-object v1, Lq4/j;->c:Ljava/util/regex/Pattern;

    invoke-static {v9, v1}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x1

    if-eqz v1, :cond_15c

    const-string v9, "x"

    invoke-virtual {v1, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v9, v1, v26

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    if-gtz v9, :cond_113

    const/4 v9, -0x1

    :cond_113
    aget-object v1, v1, v8

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_11c

    const/4 v1, -0x1

    :cond_11c
    move/from16 v23, v1

    move/from16 v22, v9

    goto/16 :goto_22

    :cond_122
    const-string v1, "#"

    invoke-virtual {v9, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_162

    if-eqz v8, :cond_162

    if-nez v20, :cond_136

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v20

    :cond_136
    move-object v1, v9

    move-object/from16 v10, v20

    new-instance v9, Le4/o;

    const/16 v16, -0x1

    const/16 v18, 0x0

    const-string v11, "application/x-mpegURL"

    const/high16 v14, -0x40800000    # -1.0f

    const/4 v15, -0x1

    move/from16 v17, v21

    move/from16 v12, v22

    move/from16 v13, v23

    invoke-direct/range {v9 .. v19}, Le4/o;-><init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V

    new-instance v8, Lq4/s;

    invoke-direct {v8, v1, v9}, Lq4/s;-><init>(Ljava/lang/String;Le4/o;)V

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v19, v5

    move-object/from16 v20, v19

    const/4 v8, 0x0

    const/16 v21, 0x0

    :cond_15c
    const/16 v22, -0x1

    const/16 v23, -0x1

    goto/16 :goto_22

    :cond_162
    move/from16 v17, v21

    move/from16 v12, v22

    move/from16 v13, v23

    move/from16 v22, v12

    move/from16 v23, v13

    move/from16 v21, v17

    goto/16 :goto_22

    :cond_170
    new-instance v0, Lq4/f;

    move-object/from16 v1, p1

    move-object v5, v7

    invoke-direct/range {v0 .. v6}, Lq4/f;-><init>(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static d(Lq4/j$a;Ljava/lang/String;)Lq4/g;
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x1

    const-wide/16 v6, 0x0

    const-wide/16 v8, -0x1

    const/4 v10, 0x0

    move-wide/from16 v16, v6

    move-wide/from16 v21, v16

    move-wide/from16 v28, v8

    move-object v11, v10

    move-object/from16 v24, v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x0

    :cond_20
    :goto_20
    invoke-virtual {v0}, Lq4/j$a;->a()Z

    move-result v25

    if-eqz v25, :cond_155

    invoke-virtual {v0}, Lq4/j$a;->a()Z

    move-result v25

    if-eqz v25, :cond_33

    const/16 v30, 0x0

    iget-object v2, v0, Lq4/j$a;->c:Ljava/lang/String;

    iput-object v10, v0, Lq4/j$a;->c:Ljava/lang/String;

    goto :goto_36

    :cond_33
    const/16 v30, 0x0

    move-object v2, v10

    :goto_36
    const-string v4, "#EXT-X-TARGETDURATION"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_49

    sget-object v5, Lq4/j;->f:Ljava/util/regex/Pattern;

    invoke-static {v2, v5, v4}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    goto :goto_20

    :cond_49
    const-string v4, "#EXT-X-MEDIA-SEQUENCE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5d

    sget-object v5, Lq4/j;->e:Ljava/util/regex/Pattern;

    invoke-static {v2, v5, v4}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    move v13, v12

    goto :goto_20

    :cond_5d
    const-string v4, "#EXT-X-VERSION"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6f

    sget-object v5, Lq4/j;->g:Ljava/util/regex/Pattern;

    invoke-static {v2, v5, v4}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    goto :goto_20

    :cond_6f
    const-string v4, "#EXTINF"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_82

    sget-object v5, Lq4/j;->d:Ljava/util/regex/Pattern;

    invoke-static {v2, v5, v4}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v18

    goto :goto_20

    :cond_82
    const-string v4, "#EXT-X-KEY"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b2

    sget-object v4, Lq4/j;->i:Ljava/util/regex/Pattern;

    const-string v5, "METHOD"

    invoke-static {v2, v4, v5}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "AES-128"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_ad

    sget-object v4, Lq4/j;->j:Ljava/util/regex/Pattern;

    const-string v5, "URI"

    invoke-static {v2, v4, v5}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lq4/j;->k:Ljava/util/regex/Pattern;

    invoke-static {v2, v5}, Lq4/h;->a(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v2

    move-object v11, v2

    move-object/from16 v24, v4

    goto/16 :goto_20

    :cond_ad
    move-object v11, v10

    move-object/from16 v24, v11

    goto/16 :goto_20

    :cond_b2
    const-string v4, "#EXT-X-BYTERANGE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d9

    sget-object v5, Lq4/j;->h:Ljava/util/regex/Pattern;

    invoke-static {v2, v5, v4}, Lq4/h;->b(Ljava/lang/String;Ljava/util/regex/Pattern;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "@"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v4, v2, v30

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v28

    array-length v4, v2

    if-le v4, v3, :cond_20

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    move-wide/from16 v16, v4

    goto/16 :goto_20

    :cond_d9
    const-string v4, "#EXT-X-DISCONTINUITY-SEQUENCE"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f2

    const/16 v4, 0x3a

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v20

    goto/16 :goto_20

    :cond_f2
    const-string v4, "#EXT-X-DISCONTINUITY"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_fe

    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_20

    :cond_fe
    const-string v4, "#"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_145

    if-nez v23, :cond_10b

    move-object/from16 v25, v10

    goto :goto_116

    :cond_10b
    if-eqz v11, :cond_110

    move-object/from16 v25, v11

    goto :goto_116

    :cond_110
    invoke-static {v12}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v25, v4

    :goto_116
    add-int/lit8 v12, v12, 0x1

    cmp-long v4, v28, v8

    if-nez v4, :cond_11f

    move-wide/from16 v26, v6

    goto :goto_121

    :cond_11f
    move-wide/from16 v26, v16

    :goto_121
    new-instance v16, Lq4/g$a;

    move-object/from16 v17, v2

    invoke-direct/range {v16 .. v29}, Lq4/g$a;-><init>(Ljava/lang/String;DIJZLjava/lang/String;Ljava/lang/String;JJ)V

    move-object/from16 v2, v16

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide v16, 0x412e848000000000L    # 1000000.0

    move v5, v4

    mul-double v3, v18, v16

    double-to-long v3, v3

    add-long v21, v21, v3

    if-eqz v5, :cond_13c

    add-long v26, v26, v28

    :cond_13c
    move-wide/from16 v16, v26

    move-wide/from16 v28, v8

    const/4 v3, 0x1

    const-wide/16 v18, 0x0

    goto/16 :goto_20

    :cond_145
    move-object v3, v2

    const-string v4, "#EXT-X-ENDLIST"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_152

    const/4 v3, 0x1

    const/4 v15, 0x0

    goto/16 :goto_20

    :cond_152
    const/4 v3, 0x1

    goto/16 :goto_20

    :cond_155
    new-instance v11, Lq4/g;

    invoke-static {v1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v16

    move-object/from16 v12, p1

    invoke-direct/range {v11 .. v16}, Lq4/g;-><init>(Ljava/lang/String;IIZLjava/util/List;)V

    return-object v11
.end method


# virtual methods
.method public final bridge synthetic a(Ljava/lang/String;La5/f;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1, p2}, Lq4/j;->b(Ljava/lang/String;Ljava/io/InputStream;)Lq4/i;

    move-result-object p1

    return-object p1
.end method

###### Class q4.j.a (q4.j$a)
.class public final Lq4/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/io/BufferedReader;

.field public final b:Ljava/util/LinkedList;

.field public c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/LinkedList;Ljava/io/BufferedReader;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/j$a;->b:Ljava/util/LinkedList;

    iput-object p2, p0, Lq4/j$a;->a:Ljava/io/BufferedReader;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lq4/j$a;->c:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    goto :goto_2d

    :cond_6
    iget-object v0, p0, Lq4/j$a;->b:Ljava/util/LinkedList;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_17

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lq4/j$a;->c:Ljava/lang/String;

    return v1

    :cond_17
    iget-object v0, p0, Lq4/j$a;->a:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lq4/j$a;->c:Ljava/lang/String;

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lq4/j$a;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    :goto_2d
    return v1

    :cond_2e
    const/4 v0, 0x0

    return v0
.end method
