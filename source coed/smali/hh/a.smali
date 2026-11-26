###### Class hh.a (hh.a)
.class public final Lhh/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lag/l;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/s;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lah/s;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lhh/a;->a:Lcc/n;

    new-instance v0, Lag/l;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lag/l;-><init>(I)V

    sput-object v0, Lhh/a;->b:Lag/l;

    return-void
.end method

.method public static a()Ljava/io/File;
    .registers 1

    sget-object v0, Lhh/a;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    return-object v0
.end method

.method public static b(Ljava/lang/String;Lhh/a$a;J)Z
    .registers 9

    iget-object v0, p1, Lhh/a$a;->a:Ljava/lang/String;

    const/4 v1, 0x1

    :try_start_3
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_74

    iget-object p1, p1, Lhh/a$a;->b:Ljava/lang/String;

    if-eqz v0, :cond_11

    :try_start_c
    const-string v3, "If-None-Match"

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    if-eqz p1, :cond_18

    const-string v3, "If-Modified-Since"

    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    sget-object v3, Lbg/f;->a:Lbg/f;

    invoke-static {v2, p0}, Lbg/f;->b(Ljava/util/LinkedHashMap;Ljava/lang/String;)Lcc/j;

    move-result-object p0

    iget-object v2, p0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object p0, p0, Lcc/j;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/Map;

    if-gez v2, :cond_2f

    sget-object p0, Lag/g0;->c:Lcc/n;

    return v1

    :cond_2f
    const/16 v3, 0x130

    const/4 v4, 0x0

    if-ne v2, v3, :cond_37

    sget-object p0, Lag/g0;->c:Lcc/n;

    return v4

    :cond_37
    const/16 v3, 0xc8

    if-ne v2, v3, :cond_72

    const-string v2, "Content-Length"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_52

    invoke-static {p0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_52

    invoke-static {p0}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    goto :goto_53

    :cond_52
    const/4 p0, 0x0

    :goto_53
    if-eqz p0, :cond_68

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    cmp-long v0, p0, p2

    if-nez v0, :cond_5e

    const/4 v4, 0x1

    :cond_5e
    if-eqz v4, :cond_63

    sget-object p0, Lag/g0;->c:Lcc/n;

    goto :goto_65

    :cond_63
    sget-object p0, Lag/g0;->c:Lcc/n;

    :goto_65
    xor-int/lit8 p0, v4, 0x1

    return p0

    :cond_68
    if-nez v0, :cond_6f

    if-nez p1, :cond_6f

    sget-object p0, Lag/g0;->c:Lcc/n;

    return v1

    :cond_6f
    sget-object p0, Lag/g0;->c:Lcc/n;

    return v1

    :cond_72
    sget-object p0, Lag/g0;->c:Lcc/n;
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_74} :catch_74

    :catch_74
    return v1
.end method

###### Class hh.a.C0243a (hh.a$a)
.class public final Lhh/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lhh/a$a$a;
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/Long;

.field public final d:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/a$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lhh/a$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lhh/a$a;->c:Ljava/lang/Long;

    iput-wide p4, p0, Lhh/a$a;->d:J

    return-void
.end method


# virtual methods
.method public final a()[B
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    iget-object v2, p0, Lhh/a$a;->a:Ljava/lang/String;

    if-nez v2, :cond_c

    move-object v2, v1

    :cond_c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lhh/a$a;->b:Ljava/lang/String;

    if-nez v3, :cond_19

    move-object v3, v1

    :cond_19
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lhh/a$a;->c:Ljava/lang/Long;

    if-eqz v3, :cond_2b

    invoke-virtual {v3}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v1, v3

    :cond_2b
    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lhh/a$a;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    sget-object v1, Lag/v;->a:Lag/v;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v1, v0}, Lag/w;->m(Lk7/c;[B)[B

    move-result-object v0

    return-object v0
.end method

###### Class hh.a.C0243a.C0244a (hh.a$a$a)
.class public final Lhh/a$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a([B)Lhh/a$a;
    .registers 10

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lag/v;->a:Lag/v;

    invoke-static {v1, p0}, Lag/w;->v(Lk7/c;[B)[B

    move-result-object p0

    if-nez p0, :cond_b

    goto/16 :goto_82

    :cond_b
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 p0, 0x1

    new-array v1, p0, [C

    const/4 v3, 0x0

    const/16 v4, 0xa

    aput-char v4, v1, v3

    const/4 v4, 0x6

    invoke-static {v2, v1, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x4

    if-ge v2, v4, :cond_27

    goto :goto_82

    :cond_27
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_35

    goto :goto_36

    :cond_35
    move-object v2, v0

    :goto_36
    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_47

    goto :goto_48

    :cond_47
    move-object p0, v0

    :goto_48
    move-object v5, p0

    check-cast v5, Ljava/lang/String;

    const/4 p0, 0x2

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_5a

    goto :goto_5b

    :cond_5a
    move-object p0, v0

    :goto_5b
    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_65

    invoke-static {p0}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    move-object v6, p0

    goto :goto_66

    :cond_65
    move-object v6, v0

    :goto_66
    const/4 p0, 0x3

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lxc/k;->o(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0

    if-eqz p0, :cond_79

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :goto_77
    move-wide v7, v1

    goto :goto_7c

    :cond_79
    const-wide/16 v1, 0x0

    goto :goto_77

    :goto_7c
    new-instance v3, Lhh/a$a;

    invoke-direct/range {v3 .. v8}, Lhh/a$a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;J)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_81} :catch_82

    return-object v3

    :catch_82
    :goto_82
    return-object v0
.end method
