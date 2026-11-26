###### Class vg.p0 (vg.p0)
.class public final Lvg/p0;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    const-string p0, "{}"

    :cond_a
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "js"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1b

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    :cond_1b
    instance-of v0, p0, Lorg/json/JSONObject;

    if-nez v0, :cond_27

    sget-object p0, Lag/g0;->c:Lcc/n;

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    :cond_27
    check-cast p0, Lorg/json/JSONObject;

    return-object p0
.end method

###### Class vg.p0.a (vg.p0$a)
.class public final Lvg/p0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lvg/p0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lvg/p0$a;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Lvg/g0;Ljh/j;)Ljava/lang/String;
    .registers 4

    iget-object v0, p2, Ljh/j;->j:Ljava/lang/String;

    if-nez v0, :cond_5

    goto :goto_53

    :cond_5
    invoke-virtual {p1, v0, p2}, Lvg/g0;->f(Ljava/lang/String;Ljh/j;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_53

    const-string p2, "cmd\":\"\""

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-nez p2, :cond_53

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "js"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_26

    goto :goto_53

    :cond_26
    const-string p2, "cmd"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2f

    goto :goto_53

    :cond_2f
    const-string p2, "http"

    invoke-static {p1, p2, v0}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_38

    return-object p1

    :cond_38
    iget-boolean p2, p0, Lvg/p0$a;->a:Z

    if-nez p2, :cond_53

    const-string p2, "://localhost"

    invoke-static {p1, p2, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-nez p2, :cond_53

    const-string p2, " http"

    invoke-static {p1, p2, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-eqz p2, :cond_53

    const/16 p2, 0x20

    invoke-static {p2, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_53
    :goto_53
    const/4 p1, 0x0

    return-object p1
.end method

###### Class vg.p0.b (vg.p0$b)
.class public final Lvg/p0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lvg/p0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final a(Lvg/g0;Ljh/j;)Ljava/lang/String;
    .registers 13

    const-string v0, "id"

    const/4 v1, 0x0

    if-eqz p2, :cond_12

    iget-object v2, p2, Ljh/j;->m:Ljava/lang/String;

    if-nez v2, :cond_a

    goto :goto_12

    :cond_a
    const/16 v3, 0x7b

    invoke-static {v2, v3}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_14

    :cond_12
    :goto_12
    move-object v2, v1

    goto :goto_40

    :cond_14
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Lvg/q0;

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "m"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "sn"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "ep"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v4, v5, v6, v3}, Lvg/q0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    if-nez v2, :cond_44

    goto/16 :goto_c6

    :cond_44
    iget-object v2, v2, Lvg/q0;->a:Ljava/lang/String;

    invoke-virtual {p1, v2, v1, v1}, Lvg/g0;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lvg/p0;->a(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "data"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_57

    goto :goto_c6

    :cond_57
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_5d
    if-ge v5, v3, :cond_c6

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "cmd"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_6c

    goto :goto_c3

    :cond_6c
    const-string v9, "://"

    invoke-static {v8, v9, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_c3

    const/16 v2, 0x20

    invoke-static {v2, v8, v8}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x3f

    invoke-static {v8, v5}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v5

    if-nez v5, :cond_c0

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "/media/file_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ".mpg"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lvg/g0;->f(Ljava/lang/String;Ljh/j;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "cmd\":\""

    invoke-static {p1, v0, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_a6

    move-object v1, p1

    :cond_a6
    invoke-static {v1}, Lvg/p0;->a(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c0

    invoke-static {v2, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-static {v0, v1, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c0

    invoke-static {v2, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_c0
    iput-object v3, p2, Ljh/j;->j:Ljava/lang/String;

    return-object v3

    :cond_c3
    :goto_c3
    add-int/lit8 v5, v5, 0x1

    goto :goto_5d

    :cond_c6
    :goto_c6
    return-object v1
.end method

###### Class vg.p0.c (vg.p0$c)
.class public final Lvg/p0$c;
.super Ljava/lang/Object;

# interfaces
.implements Lvg/p0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# virtual methods
.method public final a(Lvg/g0;Ljh/j;)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x0

    if-eqz p2, :cond_10

    iget-object v1, p2, Ljh/j;->m:Ljava/lang/String;

    if-nez v1, :cond_8

    goto :goto_10

    :cond_8
    const/16 v2, 0x7b

    invoke-static {v1, v2}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v2

    if-nez v2, :cond_12

    :cond_10
    :goto_10
    move-object v1, v0

    goto :goto_40

    :cond_12
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lvg/q0;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "m"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "sn"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "ep"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v3, v4, v5, v2}, Lvg/q0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    if-nez v1, :cond_43

    goto :goto_8b

    :cond_43
    iget-object v1, v1, Lvg/q0;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/media/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".mpg"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Lvg/g0;->f(Ljava/lang/String;Ljh/j;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_8b

    const-string p2, "cmd\":\"\""

    const/4 v1, 0x0

    invoke-static {p1, p2, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-nez p2, :cond_8b

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "js"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_79

    goto :goto_8b

    :cond_79
    const-string p2, "cmd"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_82

    goto :goto_8b

    :cond_82
    const-string p2, "http"

    invoke-static {p1, p2, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_8b

    return-object p1

    :cond_8b
    :goto_8b
    return-object v0
.end method

###### Class vg.p0.d (vg.p0$d)
.class public final Lvg/p0$d;
.super Ljava/lang/Object;

# interfaces
.implements Lvg/p0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# virtual methods
.method public final a(Lvg/g0;Ljh/j;)Ljava/lang/String;
    .registers 11

    const-string v0, "id"

    const/4 v1, 0x0

    if-eqz p2, :cond_12

    iget-object v2, p2, Ljh/j;->m:Ljava/lang/String;

    if-nez v2, :cond_a

    goto :goto_12

    :cond_a
    const/16 v3, 0x7b

    invoke-static {v2, v3}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_14

    :cond_12
    :goto_12
    move-object v2, v1

    goto :goto_40

    :cond_14
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Lvg/q0;

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "m"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "sn"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "ep"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v4, v5, v6, v3}, Lvg/q0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    if-nez v2, :cond_44

    goto/16 :goto_d9

    :cond_44
    iget-object v3, v2, Lvg/q0;->b:Ljava/lang/String;

    if-eqz v3, :cond_d9

    iget-object v4, v2, Lvg/q0;->d:Ljava/lang/String;

    if-eqz v4, :cond_d9

    iget-object v2, v2, Lvg/q0;->c:Ljava/lang/String;

    if-nez v2, :cond_52

    goto/16 :goto_d9

    :cond_52
    invoke-virtual {p1, v3, v2, v4}, Lvg/g0;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lvg/p0;->a(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "data"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_64

    goto/16 :goto_d9

    :cond_64
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v3, v4, :cond_6c

    goto :goto_d9

    :cond_6c
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "/media/file_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".mpg"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lvg/g0;->f(Ljava/lang/String;Ljh/j;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d9

    const-string p2, "cmd\":\"\""

    invoke-static {p1, p2, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-nez p2, :cond_d9

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "js"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_a8

    goto :goto_d9

    :cond_a8
    const-string p2, "cmd"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b1

    goto :goto_d9

    :cond_b1
    const-string p2, "http"

    invoke-static {p1, p2, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_ba

    return-object p1

    :cond_ba
    const/16 v0, 0x20

    invoke-static {p1, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v2

    if-eqz v2, :cond_d9

    invoke-static {v0, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p2, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_d9

    const/16 p2, 0x3f

    invoke-static {p1, p2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result p2

    if-eqz p2, :cond_d9

    invoke-static {v0, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d9
    :goto_d9
    return-object v1
.end method

###### Class vg.p0.e (vg.p0$e)
.class public interface abstract Lvg/p0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract a(Lvg/g0;Ljh/j;)Ljava/lang/String;
.end method
