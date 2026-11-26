###### Class ag.k (ag.k)
.class public final Lag/k;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lag/k;->a:Lcc/n;

    return-void
.end method

.method public static a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_3} :catch_1d

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/util/JsonReader;->beginArray()V

    :goto_b
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_19
    invoke-virtual {p0}, Landroid/util/JsonReader;->endArray()V

    return-object v0

    :catch_1d
    sget-object p0, Lag/g0;->c:Lcc/n;

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0
.end method

.method public static b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_10

    :cond_8
    sget-object v1, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_10
    const/4 v1, 0x4

    if-eq v0, v1, :cond_57

    const/4 v1, 0x5

    if-eq v0, v1, :cond_51

    const/4 v1, 0x6

    if-eq v0, v1, :cond_51

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_50

    if-eqz p2, :cond_50

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_50

    :cond_28
    const-string v0, "*"

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_50

    :cond_36
    const/4 p1, 0x3

    :try_start_37
    invoke-static {p0, p1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p2}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_4a} :catch_4b

    return-object p0

    :catch_4b
    move-exception p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_50
    :goto_50
    return-object p0

    :cond_51
    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    const-string p0, ""

    return-object p0

    :cond_57
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    new-instance p2, Lag/f;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p0, p1}, Lag/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, p2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;
    .registers 10

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_10

    :cond_8
    sget-object v1, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_10
    const/4 v1, 0x5

    if-ne v0, v1, :cond_2b

    new-instance v0, Lag/i;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p3, v1}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p0, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2b
    invoke-static {p0, p2, p3}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Landroid/util/JsonReader;Lpc/l;)V
    .registers 5

    :try_start_0
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_4} :catch_2f

    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    if-eq v0, v1, :cond_e

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    return-void

    :cond_e
    invoke-virtual {p0}, Landroid/util/JsonReader;->beginObject()V

    :goto_11
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v1

    sget-object v2, Landroid/util/JsonToken;->NULL:Landroid/util/JsonToken;

    if-ne v1, v2, :cond_27

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextNull()V

    goto :goto_11

    :cond_27
    invoke-interface {p1, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_2b
    invoke-virtual {p0}, Landroid/util/JsonReader;->endObject()V

    return-void

    :catch_2f
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public static e(Ljava/io/Reader;)Landroid/util/JsonReader;
    .registers 2

    new-instance v0, Landroid/util/JsonReader;

    invoke-direct {v0, p0}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/util/JsonReader;->setLenient(Z)V

    return-object v0
.end method

.method public static f(Ljava/lang/String;)Landroid/util/JsonReader;
    .registers 3

    new-instance v0, Landroid/util/JsonReader;

    new-instance v1, Ljava/io/StringReader;

    invoke-direct {v1, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/util/JsonReader;->setLenient(Z)V

    return-object v0
.end method

.method public static g(Landroid/util/JsonReader;Lpc/a;)V
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_3
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_3} :catch_14

    invoke-virtual {p0}, Landroid/util/JsonReader;->beginArray()V

    :goto_6
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_6

    :cond_10
    invoke-virtual {p0}, Landroid/util/JsonReader;->endArray()V

    return-void

    :catch_14
    sget-object p0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public static h(Landroid/util/JsonReader;)Z
    .registers 5

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_10

    :cond_8
    sget-object v1, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_10
    const/4 v1, 0x1

    if-eq v0, v1, :cond_3d

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v0, v2, :cond_35

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1e

    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    return v3

    :cond_1e
    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_35
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextInt()I

    move-result p0

    if-eqz p0, :cond_3c

    return v1

    :cond_3c
    return v3

    :cond_3d
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextBoolean()Z

    move-result p0

    return p0
.end method

.method public static i(Ljava/lang/String;)Ljava/util/Map;
    .registers 4

    if-eqz p0, :cond_7

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    if-nez v0, :cond_d

    sget-object p0, Ldc/v;->a:Ldc/v;

    return-object p0

    :cond_d
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {p0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p0

    new-instance v1, Lag/g;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0, p0}, Lag/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    return-object v0
.end method

.method public static j(Ljava/lang/String;)Ljava/util/Map;
    .registers 4

    if-eqz p0, :cond_7

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    if-nez v0, :cond_d

    sget-object p0, Ldc/v;->a:Ldc/v;

    return-object p0

    :cond_d
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {p0}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p0

    new-instance v1, Lag/e;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0, p0}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p0, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    return-object v0
.end method

###### Class ag.k.a (ag.k$a)
.class public final synthetic Lag/k$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "a"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroid/util/JsonToken;->values()[Landroid/util/JsonToken;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Landroid/util/JsonToken;->BOOLEAN:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Landroid/util/JsonToken;->NUMBER:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    :try_start_19
    sget-object v1, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_22} :catch_22

    :catch_22
    :try_start_22
    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_2b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_2b} :catch_2b

    :catch_2b
    :try_start_2b
    sget-object v1, Landroid/util/JsonToken;->BEGIN_ARRAY:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_34
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2b .. :try_end_34} :catch_34

    :catch_34
    :try_start_34
    sget-object v1, Landroid/util/JsonToken;->NULL:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_3d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_34 .. :try_end_3d} :catch_3d

    :catch_3d
    sput-object v0, Lag/k$a;->a:[I

    return-void
.end method
