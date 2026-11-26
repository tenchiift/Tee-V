###### Class vg.a1 (vg.a1)
.class public final Lvg/a1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lvg/e1;


# direct methods
.method public constructor <init>(Lvg/e1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/a1;->a:Lvg/e1;

    return-void
.end method

.method public static b(Landroid/util/JsonReader;)Ljava/util/ArrayList;
    .registers 7

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_9

    const/4 v0, -0x1

    goto :goto_11

    :cond_9
    sget-object v2, Lvg/a1$g;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v2, v0

    :goto_11
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_5b

    const/4 v4, 0x2

    sget-object v5, Ldc/u;->a:Ldc/u;

    if-eq v0, v4, :cond_1e

    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_67

    :cond_1e
    sget-object v0, Lag/k;->a:Lcc/n;

    :try_start_20
    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_23
    .catch Ljava/io/EOFException; {:try_start_20 .. :try_end_23} :catch_58

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/util/JsonReader;->beginArray()V

    :goto_2b
    invoke-virtual {p0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-virtual {p0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_39

    const/4 v0, -0x1

    goto :goto_41

    :cond_39
    sget-object v4, Lvg/a1$g;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v4, v0

    :goto_41
    if-ne v0, v3, :cond_4c

    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_50

    :cond_4c
    invoke-virtual {p0}, Landroid/util/JsonReader;->skipValue()V

    move-object v0, v2

    :goto_50
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_54
    invoke-virtual {p0}, Landroid/util/JsonReader;->endArray()V

    goto :goto_67

    :catch_58
    sget-object p0, Lag/g0;->c:Lcc/n;

    goto :goto_67

    :cond_5b
    invoke-virtual {p0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :goto_67
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Ldc/s;->Z(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_74

    return-object p0

    :cond_74
    return-object v2
.end method

.method public static c(Lvg/a1;Lah/d5$a;I)Ljava/util/List;
    .registers 14

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_f

    const/4 v3, 0x0

    goto :goto_10

    :cond_f
    const/4 v3, 0x1

    :goto_10
    and-int/lit8 v4, p2, 0x4

    if-eqz v4, :cond_15

    const/4 v1, 0x0

    :cond_15
    and-int/lit8 p2, p2, 0x8

    const/4 v2, 0x0

    if-eqz p2, :cond_1b

    move-object p1, v2

    :cond_1b
    iget-object p0, p0, Lvg/a1;->a:Lvg/e1;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v0, :cond_2e

    sget-object v0, Lvh/f1;->r:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_2c
    move-object v1, v0

    goto :goto_44

    :cond_2e
    if-eqz v3, :cond_39

    sget-object v0, Lvh/f1;->s:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_2c

    :cond_39
    if-eqz v1, :cond_ac

    sget-object v0, Lvh/f1;->t:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_2c

    :goto_44
    :try_start_44
    invoke-virtual {p0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_4b

    goto :goto_ac

    :cond_4b
    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    sget-object v3, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "username"

    invoke-virtual {p0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "password"

    invoke-virtual {p0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v3, "action"

    invoke-virtual {v0, v3, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Lag/g;

    const/4 v0, 0x2

    invoke-direct {v9, v0, p2, v1}, Lag/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v10, 0x3e

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v10}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_89} :catch_8a

    return-object p2

    :catch_8a
    move-exception v0

    if-eqz p1, :cond_a8

    iget-object p1, p1, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-eqz p1, :cond_a8

    iget-object p0, p0, Log/m;->a:Log/a0$a;

    if-eqz p0, :cond_96

    goto :goto_97

    :cond_96
    move-object p0, v2

    :goto_97
    iget-object p0, p0, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    const-string v4, ": "

    const-string v5, ": error "

    invoke-static {p0, v4, v1, v5, v3}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    :cond_a8
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object p2

    :cond_ac
    :goto_ac
    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lvg/a1$e;
    .registers 12

    iget-object v0, p0, Lvg/a1;->a:Lvg/e1;

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {v0}, Lvg/e1;->P()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_63

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_10

    goto :goto_63

    :cond_10
    const/4 v3, 0x6

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    sget-object v3, Lvh/f1;->j:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v3, "username"

    invoke-virtual {v0}, Lvg/e1;->U()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "password"

    invoke-virtual {v0}, Lvg/e1;->Q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "action"

    sget-object v3, Lvh/f1;->u:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vod_id"

    invoke-virtual {v2, p1, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance p1, Lvg/a1$e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v8, Lag/f;

    const/4 v0, 0x4

    invoke-direct {v8, v0, p1, p0}, Lag/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/16 v9, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_5d
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_5d} :catch_63
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_5d} :catch_5e

    return-object p1

    :catch_5e
    move-exception v0

    move-object p1, v0

    invoke-static {p1, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_63
    :cond_63
    :goto_63
    return-object v1
.end method

###### Class vg.a1.a (vg.a1$a)
.class public final Lvg/a1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Z

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Z

.field public f:I

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lvg/a1$a;->f:I

    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, p0, Lvg/a1$a;->g:Ljava/lang/Object;

    return-void
.end method

###### Class vg.a1.b (vg.a1$b)
.class public final Lvg/a1$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p0, v0, v1}, Lvg/a1$b;-><init>(Ljava/lang/Integer;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;I)V
    .registers 7

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_e

    const/4 v1, 0x0

    :cond_e
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_13

    const/4 p1, 0x0

    :cond_13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lvg/a1$b;->a:Z

    iput-boolean v1, p0, Lvg/a1$b;->b:Z

    iput-object p1, p0, Lvg/a1$b;->c:Ljava/lang/Integer;

    return-void
.end method

###### Class vg.a1.c (vg.a1$c)
.class public final Lvg/a1$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class vg.a1.d (vg.a1$d)
.class public final Lvg/a1$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/Integer;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/Double;

.field public m:Ljava/util/ArrayList;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class vg.a1.e (vg.a1$e)
.class public final Lvg/a1$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/util/ArrayList;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/Integer;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

###### Class vg.a1.f (vg.a1$f)
.class public final Lvg/a1$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:Ljava/lang/String;

.field public d:I

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Z

.field public h:Ljava/lang/Double;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public m:Ljava/lang/String;

.field public n:Ljava/lang/Integer;

.field public o:Ljava/lang/String;

.field public p:Ljava/lang/String;

.field public q:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "mp4"

    iput-object v0, p0, Lvg/a1$f;->f:Ljava/lang/String;

    return-void
.end method

###### Class vg.a1.g (vg.a1$g)
.class public final synthetic Lvg/a1$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "g"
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
    sget-object v1, Landroid/util/JsonToken;->STRING:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Landroid/util/JsonToken;->BEGIN_ARRAY:Landroid/util/JsonToken;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    sput-object v0, Lvg/a1$g;->a:[I

    return-void
.end method
