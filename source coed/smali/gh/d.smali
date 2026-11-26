###### Class gh.d (gh.d)
.class public final Lgh/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lgh/f;

.field public b:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgh/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/d;->a:Lgh/f;

    sget-object p1, Ldc/w;->a:Ldc/w;

    iput-object p1, p0, Lgh/d;->b:Ljava/util/Set;

    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;
    .registers 6

    const/16 v0, 0x3a

    invoke-static {p0, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-nez v1, :cond_9

    return-object p0

    :cond_9
    const/4 v1, 0x1

    new-array v2, v1, [C

    const/4 v3, 0x0

    aput-char v0, v2, v3

    const/4 v0, 0x6

    invoke-static {p0, v2, v0}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    sget-object v1, Lvh/z;->b:Ljava/lang/String;

    if-eqz v1, :cond_25

    goto :goto_54

    :cond_25
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-static {v1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sget-object v2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v3, "ui-lang"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_43

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    :cond_43
    sget-object v3, Lkg/g3;->m1:Lkg/g3;

    iget-object v3, v3, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_52

    move-object v1, v2

    :cond_52
    sput-object v1, Lvh/z;->b:Ljava/lang/String;

    :goto_54
    invoke-static {p0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5b

    return-object v0

    :cond_5b
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Landroid/util/JsonReader;->skipValue()V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final b(Landroid/util/JsonReader;)Lcc/j;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/JsonReader;",
            ")",
            "Lcc/j<",
            "Ljava/util/Map<",
            "Lfh/g$b;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Lkotlin/jvm/internal/a0;

    invoke-direct {v1}, Lkotlin/jvm/internal/a0;-><init>()V

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lgh/a;

    invoke-direct {v2, p0, p1, v0, v1}, Lgh/a;-><init>(Lgh/d;Landroid/util/JsonReader;Ljava/util/HashMap;Lkotlin/jvm/internal/a0;)V

    invoke-static {p1, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_1c

    const/4 p1, 0x0

    return-object p1

    :cond_1c
    new-instance v1, Lcc/j;

    invoke-direct {v1, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

###### Class gh.d.a (gh.d$a)
.class public final synthetic Lgh/d$a;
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
    sget-object v1, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    sput-object v0, Lgh/d$a;->a:[I

    return-void
.end method

###### Class gh.a (gh.a)
.class public final synthetic Lgh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lgh/d;

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Ljava/util/HashMap;

.field public final synthetic d:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Lgh/d;Landroid/util/JsonReader;Ljava/util/HashMap;Lkotlin/jvm/internal/a0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/a;->a:Lgh/d;

    iput-object p2, p0, Lgh/a;->b:Landroid/util/JsonReader;

    iput-object p3, p0, Lgh/a;->c:Ljava/util/HashMap;

    iput-object p4, p0, Lgh/a;->d:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    check-cast p1, Ljava/lang/String;

    iget-object v2, p0, Lgh/a;->b:Landroid/util/JsonReader;

    invoke-static {p1, v2}, Lgh/d;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_d

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_d
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result p1

    iget-object v4, p0, Lgh/a;->a:Lgh/d;

    iget-object v6, p0, Lgh/a;->c:Ljava/util/HashMap;

    const-string v0, ","

    sparse-switch p1, :sswitch_data_35c

    goto/16 :goto_345

    :sswitch_1c
    const-string p1, "drm_url"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    goto/16 :goto_345

    :cond_26
    sget-object p1, Lfh/g$b;->H:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_35
    const-string p1, "drm_key"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3f

    goto/16 :goto_345

    :cond_3f
    sget-object p1, Lfh/g$b;->G:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_4e
    const-string p1, "user_agent"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_58

    goto/16 :goto_345

    :cond_58
    sget-object p1, Lfh/g$b;->z:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_67
    const-string p1, "bl-video-track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8f

    goto/16 :goto_345

    :sswitch_71
    const-string p1, "video_track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_232

    goto/16 :goto_345

    :sswitch_7b
    const-string p1, "bl-audio-track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_167

    goto/16 :goto_345

    :sswitch_85
    const-string p1, "bl_video_track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8f

    goto/16 :goto_345

    :cond_8f
    sget-object p1, Lfh/g$b;->E:Lfh/g$b;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v0, v3, v1}, Lag/k;->c(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_9e
    const-string p1, "archive_source"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a8

    goto/16 :goto_345

    :cond_a8
    sget-object p1, Lfh/g$b;->r:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_b7
    const-string p1, "headers"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c1

    goto/16 :goto_345

    :cond_c1
    invoke-virtual {v2}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1

    if-nez p1, :cond_c9

    const/4 p1, -0x1

    goto :goto_d1

    :cond_c9
    sget-object v0, Lgh/d$a;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    :goto_d1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_13e

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v0, Lgh/b;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lgh/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    invoke-static {v2, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object p1, Lfh/g$b;->K:Lfh/g$b;

    new-instance v7, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "\":\""

    const-string v4, "\""

    invoke-static {v4, v2, v3, v1, v4}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f7

    :cond_11b
    const/4 v11, 0x0

    const/16 v12, 0x3e

    const-string v8, ","

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :cond_13e
    sget-object p1, Lag/k;->a:Lcc/n;

    iget-object p1, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, p1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_358

    sget-object v0, Lfh/g$b;->J:Lfh/g$b;

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_153
    const-string p1, "audio_track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2a0

    goto/16 :goto_345

    :sswitch_15d
    const-string p1, "bl_audio_track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_167

    goto/16 :goto_345

    :cond_167
    sget-object p1, Lfh/g$b;->D:Lfh/g$b;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v0, v3, v1}, Lag/k;->c(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_176
    const-string p1, "seek_preview"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_180

    goto/16 :goto_345

    :cond_180
    sget-object p1, Lfh/g$b;->U:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_18f
    const-string p1, "codec"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_199

    goto/16 :goto_345

    :cond_199
    sget-object p1, Lfh/g$b;->M:Lfh/g$b;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v0, v3, v1}, Lag/k;->c(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_1a8
    const-string p1, "category"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b2

    goto/16 :goto_345

    :cond_1b2
    sget-object p1, Lfh/g$b;->g:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_1c1
    const-string p1, "type"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1cb

    goto/16 :goto_345

    :cond_1cb
    sget-object p1, Lfh/g$b;->w:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_1da
    const-string p1, "name"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e4

    goto/16 :goto_345

    :cond_1e4
    sget-object p1, Lfh/g$b;->e:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_1f3
    const-string p1, "icon"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1fd

    goto/16 :goto_345

    :cond_1fd
    sget-object p1, Lfh/g$b;->m:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_20c
    const-string p1, "url"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_216

    goto/16 :goto_345

    :cond_216
    sget-object p1, Lag/k;->a:Lcc/n;

    iget-object p1, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, p1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lgh/a;->d:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_228
    const-string p1, "video-track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_232

    goto/16 :goto_345

    :cond_232
    sget-object p1, Lfh/g$b;->C:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_241
    const-string p1, "source_format"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32f

    goto/16 :goto_345

    :sswitch_24b
    const-string p1, "epg_shift"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_255

    goto/16 :goto_345

    :cond_255
    sget-object p1, Lfh/g$b;->y:Lfh/g$b;

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_264
    const-string p1, "drm_type"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26e

    goto/16 :goto_345

    :cond_26e
    sget-object p1, Lfh/g$b;->F:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_27d
    const-string p1, "drm_data"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_287

    goto/16 :goto_345

    :cond_287
    sget-object p1, Lfh/g$b;->I:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_296
    const-string p1, "audio-track"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2a0

    goto/16 :goto_345

    :cond_2a0
    sget-object p1, Lfh/g$b;->B:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_2af
    const-string p1, "epg_name"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b9

    goto/16 :goto_345

    :cond_2b9
    sget-object p1, Lfh/g$b;->l:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_2c8
    const-string p1, "referrer"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d2

    goto/16 :goto_345

    :cond_2d2
    sget-object p1, Lfh/g$b;->A:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_358

    :sswitch_2e1
    const-string p1, "number"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ea

    goto :goto_345

    :cond_2ea
    sget-object p1, Lfh/g$b;->f:Lfh/g$b;

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_358

    :sswitch_2f8
    const-string p1, "runtime_attr_url"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_301

    goto :goto_345

    :cond_301
    sget-object p1, Lfh/g$b;->L:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_358

    :sswitch_30f
    const-string p1, "epg_id"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_318

    goto :goto_345

    :cond_318
    sget-object p1, Lfh/g$b;->k:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_358

    :sswitch_326
    const-string p1, "source-format"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32f

    goto :goto_345

    :cond_32f
    sget-object p1, Lfh/g$b;->N:Lfh/g$b;

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v4, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v2, v3, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_358

    :sswitch_33d
    const-string p1, "archive_days"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34b

    :goto_345
    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    goto :goto_358

    :cond_34b
    sget-object p1, Lfh/g$b;->t:Lfh/g$b;

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_358
    :goto_358
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :sswitch_data_35c
    .sparse-switch
        -0x64670e4c -> :sswitch_33d
        -0x5cbd4a17 -> :sswitch_326
        -0x4d4bfce2 -> :sswitch_30f
        -0x4671dd58 -> :sswitch_2f8
        -0x3da724b7 -> :sswitch_2e1
        -0x2b1183e1 -> :sswitch_2c8
        -0x2a3e0432 -> :sswitch_2af
        -0x267b176c -> :sswitch_296
        -0x1e1a31b6 -> :sswitch_27d
        -0x1e129226 -> :sswitch_264
        -0x1d38ec61 -> :sswitch_24b
        -0x7c5b765 -> :sswitch_241
        -0x2ae6e87 -> :sswitch_228
        0x1c56f -> :sswitch_20c
        0x313c79 -> :sswitch_1f3
        0x337a8b -> :sswitch_1da
        0x368f3a -> :sswitch_1c1
        0x302bcfe -> :sswitch_1a8
        0x5a71016 -> :sswitch_18f
        0x6346101 -> :sswitch_176
        0x1ff1832d -> :sswitch_15d
        0x2ed737a2 -> :sswitch_153
        0x2f676f86 -> :sswitch_b7
        0x337f8638 -> :sswitch_9e
        0x43be2c12 -> :sswitch_85
        0x49ece791 -> :sswitch_7b
        0x52a3e087 -> :sswitch_71
        0x6db99076 -> :sswitch_67
        0x724f4d91 -> :sswitch_4e
        0x72a46bbf -> :sswitch_35
        0x72a492cf -> :sswitch_1c
    .end sparse-switch
.end method
