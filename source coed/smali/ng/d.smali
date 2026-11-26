###### Class ng.d (ng.d)
.class public final enum Lng/d;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lng/d;",
        ">;"
    }
.end annotation


# static fields
.field public static final f:Lng/d$a;

.field public static final g:Lcc/n;

.field public static final enum h:Lng/d;

.field public static final enum i:Lng/d;

.field public static final enum j:Lng/d;

.field public static final enum k:Lng/d;

.field public static final enum l:Lng/d;

.field public static final enum m:Lng/d;

.field public static final enum n:Lng/d;

.field public static final enum o:Lng/d;

.field public static final enum p:Lng/d;

.field public static final enum q:Lng/d;

.field public static final enum r:Lng/d;

.field public static final synthetic s:[Lng/d;


# instance fields
.field public final a:Log/i;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:[Ljava/lang/String;

.field public final e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, Lng/d;

    sget-object v3, Log/i;->e:Log/i;

    const-string v1, "\u0411\u0430\u0437\u043e\u0432\u044b\u0435"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x10

    const-string v1, "GENERIC"

    const/4 v2, 0x0

    const-string v4, "\u041e\u0431\u0449\u0438\u0435"

    const-string v5, "Generic"

    invoke-direct/range {v0 .. v7}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v0, Lng/d;->h:Lng/d;

    new-instance v1, Lng/d;

    sget-object v4, Log/i;->l:Log/i;

    const/4 v7, 0x0

    const/16 v8, 0x18

    const-string v2, "FOREIGN"

    const/4 v3, 0x1

    const-string v5, "\u0417\u0430\u0440\u0443\u0431\u0435\u0436\u043d\u044b\u0435"

    const-string v6, "Foreign"

    invoke-direct/range {v1 .. v8}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v1, Lng/d;->i:Lng/d;

    new-instance v2, Lng/d;

    sget-object v5, Log/i;->j:Log/i;

    const-string v3, "\u041f\u043e\u0437\u043d\u0430\u0432\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0439"

    const-string v4, "\u0414\u043e\u043a\u0443\u043c\u0435\u043d\u0442\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v6, "\u041c\u0443\u0436\u0441\u043a\u0438\u0435"

    const-string v7, "\u041c\u043e\u0434\u0430"

    filled-new-array {v6, v7, v3, v4}, [Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x10

    const-string v3, "EDUCATIONAL"

    const/4 v4, 0x2

    const-string v6, "\u041f\u043e\u0437\u043d\u0430\u0432\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    const-string v7, "Educational"

    invoke-direct/range {v2 .. v9}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v2, Lng/d;->j:Lng/d;

    new-instance v3, Lng/d;

    sget-object v6, Log/i;->f:Log/i;

    const-string v4, "\u0424\u0438\u043b\u044c\u043c"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x10

    const-string v4, "MOVIES"

    const/4 v5, 0x3

    const-string v7, "\u041a\u0438\u043d\u043e"

    const-string v8, "Movies"

    invoke-direct/range {v3 .. v10}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v3, Lng/d;->k:Lng/d;

    new-instance v4, Lng/d;

    sget-object v7, Log/i;->k:Log/i;

    const/4 v10, 0x0

    const/16 v11, 0x18

    const-string v5, "SPORTS"

    const/4 v6, 0x4

    const-string v8, "\u0421\u043f\u043e\u0440\u0442"

    const-string v9, "Sports"

    invoke-direct/range {v4 .. v11}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v4, Lng/d;->l:Lng/d;

    new-instance v5, Lng/d;

    sget-object v8, Log/i;->g:Log/i;

    const-string v6, "\u0414\u0435\u0442\u0441\u043a\u0438\u0439"

    const-string v7, "\u041c\u0443\u043b\u044c"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x10

    const-string v6, "CHILDREN"

    const/4 v7, 0x5

    const-string v9, "\u0414\u0435\u0442\u0441\u043a\u0438\u0435"

    const-string v10, "Kids"

    invoke-direct/range {v5 .. v12}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v5, Lng/d;->m:Lng/d;

    new-instance v6, Lng/d;

    sget-object v9, Log/i;->h:Log/i;

    const-string v7, "\u041c\u0443\u0437\u044b\u043a\u0430"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x10

    const-string v7, "MUSIC"

    const/4 v8, 0x6

    const-string v10, "\u041c\u0443\u0437\u044b\u043a\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v11, "Music"

    invoke-direct/range {v6 .. v13}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v6, Lng/d;->n:Lng/d;

    new-instance v7, Lng/d;

    sget-object v10, Log/i;->m:Log/i;

    const-string v8, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x10

    const-string v8, "NEWS"

    const/4 v9, 0x7

    const-string v11, "\u041d\u043e\u0432\u043e\u0441\u0442\u043d\u044b\u0435"

    const-string v12, "News"

    invoke-direct/range {v7 .. v14}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v7, Lng/d;->o:Lng/d;

    new-instance v8, Lng/d;

    sget-object v11, Log/i;->i:Log/i;

    const/4 v14, 0x0

    const/16 v15, 0x18

    const-string v9, "ADULT"

    const/16 v10, 0x8

    const-string v12, "\u0414\u043b\u044f \u0432\u0437\u0440\u043e\u0441\u043b\u044b\u0445"

    const-string v13, "Adult"

    invoke-direct/range {v8 .. v15}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v8, Lng/d;->p:Lng/d;

    new-instance v9, Lng/d;

    sget-object v12, Log/i;->o:Log/i;

    const/4 v15, 0x0

    const/16 v16, 0x8

    const-string v10, "ALL"

    const/16 v11, 0x9

    const-string v13, "\u0412\u0441\u0435 \u043a\u0430\u043d\u0430\u043b\u044b"

    const-string v14, "All channels"

    invoke-direct/range {v9 .. v16}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    new-instance v10, Lng/d;

    sget-object v13, Log/i;->n:Log/i;

    const/16 v16, 0x0

    const/16 v17, 0x18

    const-string v11, "GAMES"

    const/16 v12, 0xa

    const-string v14, "\u0418\u0433\u0440\u044b"

    const-string v15, "Games"

    invoke-direct/range {v10 .. v17}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v10, Lng/d;->q:Lng/d;

    new-instance v11, Lng/d;

    sget-object v14, Log/i;->p:Log/i;

    const/16 v17, 0x0

    const/16 v18, 0x18

    const-string v12, "RADIO"

    const/16 v13, 0xb

    const-string v15, "\u0420\u0430\u0434\u0438\u043e"

    const-string v16, "Radio"

    invoke-direct/range {v11 .. v18}, Lng/d;-><init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    sput-object v11, Lng/d;->r:Lng/d;

    const/16 v12, 0xc

    new-array v12, v12, [Lng/d;

    const/4 v13, 0x0

    aput-object v0, v12, v13

    const/4 v0, 0x1

    aput-object v1, v12, v0

    const/4 v0, 0x2

    aput-object v2, v12, v0

    const/4 v0, 0x3

    aput-object v3, v12, v0

    const/4 v0, 0x4

    aput-object v4, v12, v0

    const/4 v0, 0x5

    aput-object v5, v12, v0

    const/4 v0, 0x6

    aput-object v6, v12, v0

    const/4 v0, 0x7

    aput-object v7, v12, v0

    const/16 v0, 0x8

    aput-object v8, v12, v0

    const/16 v0, 0x9

    aput-object v9, v12, v0

    const/16 v0, 0xa

    aput-object v10, v12, v0

    const/16 v0, 0xb

    aput-object v11, v12, v0

    sput-object v12, Lng/d;->s:[Lng/d;

    new-instance v0, Lng/d$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lng/d;->f:Lng/d$a;

    new-instance v0, Lah/s;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lah/s;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/d;->g:Lcc/n;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;ILog/i;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 10

    and-int/lit8 v0, p7, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    new-array p6, v1, [Ljava/lang/String;

    :cond_7
    and-int/lit8 p7, p7, 0x10

    if-eqz p7, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x1

    :goto_d
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lng/d;->a:Log/i;

    iput-object p4, p0, Lng/d;->b:Ljava/lang/String;

    iput-object p5, p0, Lng/d;->c:Ljava/lang/String;

    iput-object p6, p0, Lng/d;->d:[Ljava/lang/String;

    iput-boolean v1, p0, Lng/d;->e:Z

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lng/d;
    .registers 2

    const-class v0, Lng/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lng/d;

    return-object p0
.end method

.method public static values()[Lng/d;
    .registers 1

    sget-object v0, Lng/d;->s:[Lng/d;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lng/d;

    return-object v0
.end method

###### Class ng.d.a (ng.d$a)
.class public final Lng/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Lng/d;)Lng/d;
    .registers 14

    invoke-static {}, Lvh/z;->c()Z

    move-result v0

    sget-object v1, Lng/d;->g:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lng/d;

    iget-object v6, v5, Lng/d;->c:Ljava/lang/String;

    iget-object v7, v5, Lng/d;->b:Ljava/lang/String;

    invoke-static {p0, v6, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_2c

    goto :goto_48

    :cond_2c
    if-eqz v0, :cond_35

    invoke-static {p0, v7, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_35

    goto :goto_48

    :cond_35
    iget-object v5, v5, Lng/d;->c:Ljava/lang/String;

    invoke-static {p0, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_3e

    goto :goto_48

    :cond_3e
    if-eqz v0, :cond_12

    invoke-static {p0, v7, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_12

    goto :goto_48

    :cond_47
    move-object v2, v3

    :goto_48
    check-cast v2, Lng/d;

    if-eqz v2, :cond_4d

    return-object v2

    :cond_4d
    sget-object v0, Lng/d;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_152

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lng/d;

    iget-object v5, v2, Lng/d;->d:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_6d
    if-ge v8, v6, :cond_82

    aget-object v9, v5, v8

    invoke-static {p0, v9, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_151

    invoke-static {p0, v9, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_7f

    goto/16 :goto_151

    :cond_7f
    add-int/lit8 v8, v8, 0x1

    goto :goto_6d

    :cond_82
    sget-object v5, Lng/d;->p:Lng/d;

    if-ne v2, v5, :cond_5b

    sget-object v2, Lng/d;->f:Lng/d$a;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_90

    move-object v5, p0

    goto :goto_98

    :cond_90
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {p0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_98
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "adult"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_a5

    goto/16 :goto_151

    :cond_a5
    const-string v2, "xxx"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_af

    goto/16 :goto_151

    :cond_af
    const-string v2, "private"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_b9

    goto/16 :goto_151

    :cond_b9
    const-string v2, "18"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_125

    new-instance v6, Luc/c;

    const/16 v8, 0x30

    const/16 v9, 0x39

    invoke-direct {v6, v8, v9}, Luc/a;-><init>(CC)V

    invoke-static {v5, v2}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_d6

    move-object v10, v3

    goto :goto_e3

    :cond_d6
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v4

    invoke-virtual {v10, v11}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v10

    :goto_e3
    if-eqz v10, :cond_f8

    invoke-virtual {v10}, Ljava/lang/Character;->charValue()C

    move-result v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v11

    if-gtz v11, :cond_f8

    iget-char v6, v6, Luc/a;->b:C

    invoke-static {v10, v6}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v6

    if-gtz v6, :cond_f8

    goto :goto_125

    :cond_f8
    new-instance v6, Luc/c;

    invoke-direct {v6, v8, v9}, Luc/a;-><init>(CC)V

    invoke-static {v5, v2}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_109

    move-object v2, v3

    goto :goto_111

    :cond_109
    invoke-virtual {v2, v7}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    :goto_111
    if-eqz v2, :cond_151

    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    move-result v2

    invoke-static {v8, v2}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v8

    if-gtz v8, :cond_151

    iget-char v6, v6, Luc/a;->b:C

    invoke-static {v2, v6}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    if-gtz v2, :cond_151

    :cond_125
    :goto_125
    const-string v2, "erotic"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_12e

    goto :goto_151

    :cond_12e
    const-string v2, "er\u00f3tico"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_137

    goto :goto_151

    :cond_137
    const-string v2, "\u043a\u043b\u0443\u0431\u043d\u0438"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_140

    goto :goto_151

    :cond_140
    const-string v2, "\u0432\u0437\u0440\u043e\u0441\u043b"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_149

    goto :goto_151

    :cond_149
    const-string v2, "\u044d\u0440\u043e\u0442\u0438"

    invoke-static {v5, v2, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_5b

    :cond_151
    :goto_151
    move-object v3, v1

    :cond_152
    check-cast v3, Lng/d;

    if-nez v3, :cond_157

    return-object p1

    :cond_157
    return-object v3
.end method

.method public static synthetic b(Lng/d$a;Ljava/lang/String;)Lng/d;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lng/d$a;->a(Ljava/lang/String;Lng/d;)Lng/d;

    move-result-object p0

    return-object p0
.end method
