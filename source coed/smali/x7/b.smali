###### Class x7.b (x7.b)
.class public final Lx7/b;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "\\\\."

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    const-string v0, "[\\\\\"/\u0008\u000c\n\r\t]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    return-void
.end method

.method public static a(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6

    if-nez p0, :cond_4

    if-eqz p1, :cond_79

    :cond_4
    const/4 v0, 0x0

    if-eqz p0, :cond_80

    if-nez p1, :cond_b

    goto/16 :goto_80

    :cond_b
    instance-of v1, p0, Lorg/json/JSONObject;

    if-eqz v1, :cond_4b

    instance-of v1, p1, Lorg/json/JSONObject;

    if-eqz v1, :cond_4b

    check-cast p0, Lorg/json/JSONObject;

    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->length()I

    move-result v1

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-eq v1, v2, :cond_22

    goto :goto_80

    :cond_22
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :cond_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_39

    goto :goto_80

    :cond_39
    :try_start_39
    invoke-static {v2}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lx7/b;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_48
    .catch Lorg/json/JSONException; {:try_start_39 .. :try_end_48} :catch_80

    if-nez v2, :cond_26

    goto :goto_80

    :cond_4b
    instance-of v1, p0, Lorg/json/JSONArray;

    if-eqz v1, :cond_7b

    instance-of v1, p1, Lorg/json/JSONArray;

    if-eqz v1, :cond_7b

    check-cast p0, Lorg/json/JSONArray;

    check-cast p1, Lorg/json/JSONArray;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ne v1, v2, :cond_80

    const/4 v1, 0x0

    :goto_62
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_79

    :try_start_68
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lx7/b;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_74
    .catch Lorg/json/JSONException; {:try_start_68 .. :try_end_74} :catch_80

    if-eqz v2, :cond_80

    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    :cond_79
    const/4 p0, 0x1

    return p0

    :cond_7b
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :catch_80
    :cond_80
    :goto_80
    return v0
.end method
