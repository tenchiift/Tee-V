###### Class gh.b (gh.b)
.class public final synthetic Lgh/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/io/Serializable;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lgh/b;->a:I

    iput-object p1, p0, Lgh/b;->b:Ljava/lang/Object;

    iput-object p2, p0, Lgh/b;->c:Ljava/lang/Object;

    iput-object p3, p0, Lgh/b;->d:Ljava/io/Serializable;

    iput-object p4, p0, Lgh/b;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lgh/b;->a:I

    iget-object v1, p0, Lgh/b;->e:Ljava/lang/Object;

    iget-object v2, p0, Lgh/b;->d:Ljava/io/Serializable;

    iget-object v3, p0, Lgh/b;->c:Ljava/lang/Object;

    iget-object v4, p0, Lgh/b;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_78

    check-cast v4, Lvg/m0;

    check-cast v3, Ljava/util/List;

    check-cast v2, Ljava/util/ArrayList;

    check-cast v1, Lkotlin/jvm/internal/y;

    check-cast p1, Lorg/json/JSONArray;

    const-wide v5, 0x468400000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    :goto_26
    if-ge v6, v5, :cond_5d

    invoke-virtual {p1, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v7}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v9

    const-wide v10, 0x468800000000L

    invoke-static {v10, v11, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_3d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_51

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3d

    :cond_51
    const/4 v7, 0x1

    invoke-virtual {v4, v8, v3, v2, v7}, Lvg/m0;->N(Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Z)V

    iget v8, v1, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr v8, v7

    iput v8, v1, Lkotlin/jvm/internal/y;->a:I

    add-int/lit8 v6, v6, 0x1

    goto :goto_26

    :cond_5d
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_60
    check-cast v4, Ljava/util/HashMap;

    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lgh/d;

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v1, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v3, v2, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_60
    .end packed-switch
.end method
