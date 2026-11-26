###### Class ng.i (ng.i)
.class public final Lng/i;
.super Lng/c;


# instance fields
.field public final i:Lah/c;

.field public final j:Ljava/lang/Object;

.field public transient k:Ljava/util/HashSet;

.field public final l:Lcc/n;

.field public final m:Lcc/n;


# direct methods
.method public synthetic constructor <init>(Lah/c;Ljava/lang/String;I)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    const/4 v0, 0x0

    if-eqz p3, :cond_6

    move-object p2, v0

    :cond_6
    invoke-direct {p0, p1, p2, v0}, Lng/i;-><init>(Lah/c;Ljava/lang/String;Ljava/lang/Integer;)V

    return-void
.end method

.method public constructor <init>(Lah/c;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 7

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_9

    const-string v1, ""

    goto :goto_f

    :cond_9
    const-string v1, "-"

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_f
    const-string v2, "vt-"

    invoke-static {v2, v0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_e0

    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :pswitch_22
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300be

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_be

    :pswitch_31
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300ad

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_be

    :pswitch_40
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300b3

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto/16 :goto_be

    :pswitch_4f
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300b4

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_5d
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300b2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_6b
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300b0

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_79
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300b5

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_87
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300b1

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_95
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300c1

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_a3
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300c0

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_be

    :pswitch_b1
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1300bd

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    :goto_be
    :pswitch_be
    invoke-direct {p0, v0, p2}, Lng/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lng/i;->i:Lah/c;

    iput-object p3, p0, Lng/i;->j:Ljava/lang/Object;

    new-instance p1, Lgh/k;

    const/4 p2, 0x4

    invoke-direct {p1, p0, p2}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lng/i;->l:Lcc/n;

    new-instance p1, Lah/m2;

    const/4 p2, 0x6

    invoke-direct {p1, p0, p2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lng/i;->m:Lcc/n;

    return-void

    :pswitch_data_e0
    .packed-switch 0x0
        :pswitch_b1
        :pswitch_a3
        :pswitch_95
        :pswitch_be
        :pswitch_87
        :pswitch_87
        :pswitch_87
        :pswitch_79
        :pswitch_79
        :pswitch_79
        :pswitch_6b
        :pswitch_6b
        :pswitch_6b
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_4f
        :pswitch_4f
        :pswitch_4f
        :pswitch_40
        :pswitch_40
        :pswitch_40
        :pswitch_31
        :pswitch_22
    .end packed-switch
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2e

    const-class v2, Lng/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_2e

    :cond_14
    invoke-super {p0, p1}, Lng/c;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    return v1

    :cond_1b
    check-cast p1, Lng/i;

    iget-object v2, p0, Lng/c;->b:Ljava/lang/String;

    iget-object v3, p1, Lng/c;->b:Ljava/lang/String;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget-object v2, p0, Lng/i;->i:Lah/c;

    iget-object p1, p1, Lng/i;->i:Lah/c;

    if-ne v2, p1, :cond_2e

    return v0

    :cond_2e
    :goto_2e
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final k()I
    .registers 3

    iget-object v0, p0, Lng/i;->i:Lah/c;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_24

    const/4 v1, 0x1

    if-eq v0, v1, :cond_21

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1e

    const/16 v1, 0x16

    if-eq v0, v1, :cond_1b

    const/16 v1, 0x17

    if-eq v0, v1, :cond_18

    const/4 v0, 0x0

    return v0

    :cond_18
    const/16 v0, 0x63

    return v0

    :cond_1b
    const/16 v0, 0x64

    return v0

    :cond_1e
    const/16 v0, 0x60

    return v0

    :cond_21
    const/16 v0, 0x62

    return v0

    :cond_24
    const/16 v0, 0x61

    return v0
.end method

.method public final q(Ljava/util/Collection;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lng/i;->k:Ljava/util/HashSet;

    if-nez v0, :cond_e

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lng/i;->k:Ljava/util/HashSet;

    :cond_e
    iget-object v0, p0, Lng/i;->k:Ljava/util/HashSet;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
