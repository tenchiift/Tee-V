###### Class vg.z (vg.z)
.class public final Lvg/z;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final d:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const-string v5, "acestream://"

    const-string v6, "rtp://"

    const-string v0, "http://"

    const-string v1, "https://"

    const-string v2, "udp://"

    const-string v3, "rtsp://"

    const-string v4, "rtmp://"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lvg/z;->a:Ljava/util/List;

    const-string v0, "http://"

    const-string v1, "https://"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lvg/z;->b:Ljava/util/List;

    const-string v0, ".jpg"

    const-string v1, ".gif"

    const-string v2, ".png"

    filled-new-array {v2, v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lvg/z;->c:Ljava/util/List;

    const-string v0, "wmv"

    const-string v1, "flv"

    const-string v2, "mp4"

    const-string v3, "mkv"

    const-string v4, "avi"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/g0;->n([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lvg/z;->d:Ljava/util/Set;

    return-void
.end method

.method public static final a(Ljava/io/BufferedReader;Lgh/f;)V
    .registers 15

    sget-object v0, Lvh/h1;->a:Lvh/h1;

    invoke-static {v0, p0}, Lvh/h1;->d(Lvh/h1;Ljava/io/BufferedReader;)Lkh/b;

    move-result-object p0

    iget-object v0, p0, Lkh/b;->a:Lorg/xmlpull/v1/XmlPullParser;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v7, v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_17
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v8

    const/4 v9, 0x1

    if-eq v8, v9, :cond_14d

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v8

    const-string v10, "track"

    const-string v11, "extension"

    const/4 v12, 0x2

    if-eq v8, v12, :cond_81

    const/4 v12, 0x3

    if-eq v8, v12, :cond_2e

    goto/16 :goto_148

    :cond_2e
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3b

    const/4 v5, 0x0

    goto/16 :goto_148

    :cond_3b
    invoke-virtual {v8, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_148

    sget-object v6, Lfh/g$b;->e:Lfh/g$b;

    invoke-virtual {v1, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7a

    sget-object v6, Lvg/z;->a:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    instance-of v8, v6, Ljava/util/Collection;

    if-eqz v8, :cond_5b

    move-object v8, v6

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5b

    goto :goto_7a

    :cond_5b
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v7, :cond_5f

    invoke-static {v7, v8, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-ne v8, v9, :cond_5f

    iget-object v6, p1, Lgh/f;->c:Lpc/p;

    if-eqz v6, :cond_7a

    invoke-interface {v6, v1, v7}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7a
    :goto_7a
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    move-object v7, v4

    const/4 v6, 0x0

    goto/16 :goto_148

    :cond_81
    if-eqz v5, :cond_b4

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "meta"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_148

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v8

    const-string v9, "#tv/url="

    invoke-static {v8, v9, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_148

    const-string v9, "url="

    invoke-static {v8, v9}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x3f

    invoke-static {v8, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v9

    if-nez v9, :cond_af

    const/16 v9, 0x26

    invoke-static {v8, v9}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v8

    :cond_af
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_148

    :cond_b4
    if-eqz v6, :cond_13d

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_17c

    goto/16 :goto_148

    :sswitch_c3
    const-string v9, "location"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_cd

    goto/16 :goto_148

    :cond_cd
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_148

    :sswitch_d3
    const-string v9, "title"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_dd

    goto/16 :goto_148

    :cond_dd
    sget-object v8, Lfh/g$b;->e:Lfh/g$b;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_148

    :sswitch_ef
    const-string v9, "image"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f8

    goto :goto_148

    :cond_f8
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_148

    sget-object v9, Lfh/g$b;->m:Lfh/g$b;

    invoke-interface {v1, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_148

    :sswitch_108
    const-string v9, "album"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_111

    goto :goto_148

    :cond_111
    sget-object v8, Lfh/g$b;->g:Lfh/g$b;

    invoke-interface {v1, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_148

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_148

    :sswitch_121
    const-string v9, "category"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_12a

    goto :goto_148

    :cond_12a
    sget-object v8, Lfh/g$b;->g:Lfh/g$b;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_148

    :sswitch_134
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_13b

    goto :goto_148

    :cond_13b
    const/4 v5, 0x1

    goto :goto_148

    :cond_13d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_148

    const/4 v6, 0x1

    :cond_148
    :goto_148
    invoke-virtual {p0}, Lkh/b;->next()I

    goto/16 :goto_17

    :cond_14d
    invoke-virtual {p0}, Lkh/b;->close()V

    new-instance p0, Ljava/util/EnumMap;

    const-class v0, Lfh/g$c;

    invoke-direct {p0, v0}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16d

    sget-object v0, Lfh/g$c;->e:Lfh/g$c;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, ";"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ljava/util/EnumMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16d
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17a

    iget-object p1, p1, Lgh/f;->a:Lpc/l;

    if-eqz p1, :cond_17a

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17a
    return-void

    nop

    :sswitch_data_17c
    .sparse-switch
        -0x2482e3c1 -> :sswitch_134
        0x302bcfe -> :sswitch_121
        0x5897e6f -> :sswitch_108
        0x5faa95b -> :sswitch_ef
        0x6942258 -> :sswitch_d3
        0x714f9fb5 -> :sswitch_c3
    .end sparse-switch
.end method
