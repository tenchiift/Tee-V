###### Class he.e (he.e)
.class public final Lhe/e;
.super Lhe/a;


# static fields
.field public static final d:Lhe/e;

.field public static final e:Ljava/util/logging/Logger;

.field public static final f:Ljava/util/regex/Pattern;

.field public static g:Ljava/util/ArrayList;

.field public static h:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lhe/e;

    invoke-direct {v0}, Lhe/e;-><init>()V

    sput-object v0, Lhe/e;->d:Lhe/e;

    const-class v0, Lhe/e;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lhe/e;->e:Ljava/util/logging/Logger;

    const-string v0, "^nameserver\\s+(.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lhe/e;->f:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const-class v0, Lhe/e;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x7d0

    invoke-direct {p0, v0, v1}, Lhe/a;-><init>(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final c0()Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "Could not close reader"

    sget-object v1, Lhe/e;->e:Ljava/util/logging/Logger;

    new-instance v2, Ljava/io/File;

    const-string v3, "/etc/resolv.conf"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_14

    goto/16 :goto_8f

    :cond_14
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    sget-wide v7, Lhe/e;->h:J

    cmp-long v3, v5, v7

    if-nez v3, :cond_23

    sget-object v3, Lhe/e;->g:Ljava/util/ArrayList;

    if-eqz v3, :cond_23

    return-object v3

    :cond_23
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :try_start_28
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v8, v9, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_39} :catch_7a
    .catchall {:try_start_28 .. :try_end_39} :catchall_78

    :cond_39
    :goto_39
    :try_start_39
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5d

    sget-object v8, Lhe/e;->f:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_39

    const/4 v8, 0x1

    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_57} :catch_5b
    .catchall {:try_start_39 .. :try_end_57} :catchall_58

    goto :goto_39

    :catchall_58
    move-exception v2

    move-object v4, v7

    goto :goto_90

    :catch_5b
    move-exception v2

    goto :goto_7c

    :cond_5d
    :try_start_5d
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_60} :catch_61

    goto :goto_67

    :catch_61
    move-exception v2

    sget-object v7, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v1, v7, v0, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_67
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_73

    const-string v0, "Could not find any nameservers in /etc/resolv.conf"

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-object v4

    :cond_73
    sput-object v3, Lhe/e;->g:Ljava/util/ArrayList;

    sput-wide v5, Lhe/e;->h:J

    return-object v3

    :catchall_78
    move-exception v2

    goto :goto_90

    :catch_7a
    move-exception v2

    move-object v7, v4

    :goto_7c
    :try_start_7c
    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v5, "Could not read from /etc/resolv.conf"

    invoke-virtual {v1, v3, v5, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_83
    .catchall {:try_start_7c .. :try_end_83} :catchall_58

    if-eqz v7, :cond_8f

    :try_start_85
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_88} :catch_89

    goto :goto_8f

    :catch_89
    move-exception v2

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v1, v3, v0, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_8f
    :goto_8f
    return-object v4

    :goto_90
    if-eqz v4, :cond_9c

    :try_start_92
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_95
    .catch Ljava/io/IOException; {:try_start_92 .. :try_end_95} :catch_96

    goto :goto_9c

    :catch_96
    move-exception v3

    sget-object v4, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    invoke-virtual {v1, v4, v0, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_9c
    :goto_9c
    throw v2
.end method

.method public final d0()Z
    .registers 6

    invoke-static {}, Lzc/g0;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    new-instance v0, Ljava/io/File;

    const-string v2, "/etc/resolv.conf"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_f
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/SecurityException; {:try_start_f .. :try_end_13} :catch_14

    return v0

    :catch_14
    move-exception v0

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v3, "Access to /etc/resolv.conf not possible"

    sget-object v4, Lhe/e;->e:Ljava/util/logging/Logger;

    invoke-virtual {v4, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method
