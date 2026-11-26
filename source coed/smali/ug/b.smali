###### Class ug.b (ug.b)
.class public final Lug/b;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Lng/e;Ljava/lang/Integer;Ljh/j;I)V
    .registers 8

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p0, v1

    :cond_6
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_b

    move-object p1, v1

    :cond_b
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_10

    move-object p2, v1

    :cond_10
    const-string p3, "lz-at-ur"

    if-eqz p0, :cond_1a

    invoke-virtual {p0, p3}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_27

    :cond_1a
    if-eqz p2, :cond_22

    invoke-virtual {p2, p3}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    move-object v0, p3

    goto :goto_23

    :cond_22
    move-object v0, v1

    :goto_23
    if-nez v0, :cond_27

    goto/16 :goto_dc

    :cond_27
    const-string p3, "{fromUnix}"

    const/4 v2, 0x0

    invoke-static {v0, p3, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-eqz v3, :cond_3c

    if-nez p1, :cond_34

    const-string p1, ""

    :cond_34
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p3, p1, v2}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    :cond_3c
    new-instance p1, Lkotlin/jvm/internal/a0;

    invoke-direct {p1}, Lkotlin/jvm/internal/a0;-><init>()V

    if-eqz p0, :cond_47

    iget-object p3, p0, Lng/e;->g:Ljava/lang/String;

    if-nez p3, :cond_4d

    :cond_47
    if-eqz p2, :cond_4c

    iget-object p3, p2, Ljh/j;->j:Ljava/lang/String;

    goto :goto_4d

    :cond_4c
    move-object p3, v1

    :cond_4d
    :goto_4d
    iput-object p3, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object p3, Lag/g0;->c:Lcc/n;

    const/16 p3, 0x3e

    invoke-static {v0, v1, v1, p3}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_5f

    goto/16 :goto_dc

    :cond_5f
    const-string v0, "^[a-zA-Z0-9+/=\\n]+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_89

    :try_start_6f
    invoke-static {p3, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    new-instance v2, Ljava/lang/String;

    sget-object v3, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_7e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6f .. :try_end_7e} :catch_84
    .catch Ljava/io/IOException; {:try_start_6f .. :try_end_7e} :catch_84
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_7e} :catch_82

    if-eqz v0, :cond_89

    move-object p3, v0

    goto :goto_89

    :catch_82
    move-exception v0

    goto :goto_86

    :catch_84
    nop

    goto :goto_89

    :goto_86
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_89
    :goto_89
    new-instance v0, Lgh/f;

    new-instance v2, Lug/a;

    invoke-direct {v2, p1, p0, p2}, Lug/a;-><init>(Lkotlin/jvm/internal/a0;Lng/e;Ljh/j;)V

    const/16 v3, 0xb

    invoke-direct {v0, v1, v2, v3}, Lgh/f;-><init>(Lch/m;Lpc/p;I)V

    const/16 v1, 0x7b

    invoke-static {p3, v1}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-eqz v1, :cond_bd

    new-instance v1, Lgh/d;

    invoke-direct {v1, v0}, Lgh/d;-><init>(Lgh/f;)V

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p3}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object p3

    invoke-virtual {v1, p3}, Lgh/d;->b(Landroid/util/JsonReader;)Lcc/j;

    move-result-object p3

    if-nez p3, :cond_af

    goto :goto_ba

    :cond_af
    iget-object v0, p3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object p3, p3, Lcc/j;->b:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    invoke-interface {v2, v0, p3}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_ba
    sget-object p3, Lcc/r;->a:Lcc/r;

    goto :goto_cc

    :cond_bd
    new-instance v1, Lfh/g;

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/StringReader;

    invoke-direct {v3, p3}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v1, v2, v0}, Lfh/g;-><init>(Ljava/io/BufferedReader;Lgh/f;)V

    :goto_cc
    if-eqz p0, :cond_d4

    iget-object p3, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    iput-object p3, p0, Lng/e;->g:Ljava/lang/String;

    :cond_d4
    if-eqz p2, :cond_dc

    iget-object p0, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iput-object p0, p2, Ljh/j;->j:Ljava/lang/String;

    :cond_dc
    :goto_dc
    return-void
.end method

###### Class ug.a (ug.a)
.class public final synthetic Lug/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Ljh/j;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Lng/e;Ljh/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lug/a;->a:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Lug/a;->b:Lng/e;

    iput-object p3, p0, Lug/a;->c:Ljh/j;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/util/Map;

    check-cast p2, Ljava/lang/String;

    sget-object v0, Lfh/g;->a:Lcc/n;

    invoke-static {p2, p1}, Lfh/g$a;->a(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lug/a;->a:Lkotlin/jvm/internal/a0;

    iput-object p2, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object p2, Lfh/g$b;->W:Ljc/a;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_14
    :goto_14
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfh/g$b;

    iget-object v1, v0, Lfh/g$b;->c:Ljava/lang/String;

    if-eqz v1, :cond_14

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_14

    iget-object v2, p0, Lug/a;->b:Lng/e;

    if-eqz v2, :cond_33

    invoke-virtual {v2, v1, v0}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    iget-object v2, p0, Lug/a;->c:Ljh/j;

    if-eqz v2, :cond_14

    invoke-virtual {v2, v1, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_14

    :cond_3b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
