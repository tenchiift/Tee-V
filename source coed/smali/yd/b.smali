###### Class yd.b (yd.b)
.class public Lyd/b;
.super Lyd/a;


# static fields
.field public static final l:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public static final m:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public static final n:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public static final o:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final j:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    sget-object v0, Lyd/a;->h:Ljava/util/logging/Logger;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v1, Lyd/b;->l:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v1, Lyd/b;->m:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v2, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v2, Lyd/b;->n:Ljava/util/concurrent/CopyOnWriteArraySet;

    sget-object v2, Lhe/b;->d:Lhe/b;

    invoke-static {v2}, Lyd/b;->h(Lhe/d;)V

    sget-object v2, Lhe/c;->e:Lhe/c;

    invoke-static {v2}, Lyd/b;->h(Lhe/d;)V

    sget-object v2, Lhe/e;->d:Lhe/e;

    invoke-static {v2}, Lyd/b;->h(Lhe/d;)V

    :try_start_26
    const-string v2, "8.8.8.8"

    sget-object v3, Lne/c;->a:Ljava/util/regex/Pattern;
    :try_end_2a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_26 .. :try_end_2a} :catch_38

    :try_start_2a
    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2
    :try_end_2e
    .catch Ljava/net/UnknownHostException; {:try_start_2a .. :try_end_2e} :catch_40
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2a .. :try_end_2e} :catch_38

    :try_start_2e
    instance-of v3, v2, Ljava/net/Inet4Address;

    if-eqz v3, :cond_3a

    check-cast v2, Ljava/net/Inet4Address;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    :catch_38
    move-exception v1

    goto :goto_47

    :cond_3a
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    :catch_40
    move-exception v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_47
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_47} :catch_38

    :goto_47
    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "Could not add static IPv4 DNS Server"

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4e
    :try_start_4e
    const-string v1, "[2001:4860:4860::8888]"

    sget-object v2, Lne/c;->a:Ljava/util/regex/Pattern;
    :try_end_52
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4e .. :try_end_52} :catch_62

    :try_start_52
    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1
    :try_end_56
    .catch Ljava/net/UnknownHostException; {:try_start_52 .. :try_end_56} :catch_6a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_52 .. :try_end_56} :catch_62

    :try_start_56
    instance-of v2, v1, Ljava/net/Inet6Address;

    if-eqz v2, :cond_64

    check-cast v1, Ljava/net/Inet6Address;

    sget-object v2, Lyd/b;->n:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_78

    :catch_62
    move-exception v1

    goto :goto_71

    :cond_64
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    :catch_6a
    move-exception v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_71
    .catch Ljava/lang/IllegalArgumentException; {:try_start_56 .. :try_end_71} :catch_62

    :goto_71
    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "Could not add static IPv6 DNS Server"

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_78
    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lyd/b;->o:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lk7/c;)V
    .registers 3

    invoke-direct {p0, p1}, Lyd/a;-><init>(Lk7/c;)V

    new-instance p1, Lj$/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>(I)V

    invoke-static {p1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lyd/b;->j:Ljava/util/Set;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lyd/b;->k:Z

    return-void
.end method

.method public static h(Lhe/d;)V
    .registers 4

    invoke-interface {p0}, Lhe/d;->d0()Z

    move-result v0

    if-nez v0, :cond_23

    sget-object v0, Lyd/a;->h:Ljava/util/logging/Logger;

    invoke-interface {p0}, Lhe/d;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Not adding "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " as it is not available."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    return-void

    :cond_23
    sget-object v0, Lyd/b;->l:Ljava/util/concurrent/CopyOnWriteArrayList;

    monitor-enter v0

    :try_start_26
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addAll(Ljava/util/Collection;)Z

    monitor-exit v0

    return-void

    :catchall_42
    move-exception p0

    monitor-exit v0
    :try_end_44
    .catchall {:try_start_26 .. :try_end_44} :catchall_42

    throw p0
.end method


# virtual methods
.method public d(Lce/a$a;)Lce/a$a;
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p1, Lce/a$a;->g:Z

    iget-object v0, p1, Lce/a$a;->p:Lie/a$a;

    if-nez v0, :cond_e

    new-instance v0, Lie/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p1, Lce/a$a;->p:Lie/a$a;

    :cond_e
    iget-object v0, p1, Lce/a$a;->p:Lie/a$a;

    iget-object v1, p0, Lyd/a;->e:Lme/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x4d0

    iput v1, v0, Lie/a$a;->a:I

    const/4 v1, 0x0

    iput-boolean v1, v0, Lie/a$a;->b:Z

    return-object p1
.end method

.method public final e(Lce/a$a;)Lee/c;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    invoke-virtual/range {p0 .. p1}, Lyd/b;->d(Lce/a$a;)Lce/a$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lce/a;

    invoke-direct {v2, v0}, Lce/a;-><init>(Lce/a$a;)V

    iget-object v0, v1, Lyd/a;->d:Lk7/c;

    if-nez v0, :cond_14

    const/4 v0, 0x0

    goto :goto_18

    :cond_14
    invoke-virtual {v0, v2}, Lk7/c;->j(Lce/a;)Lee/a;

    move-result-object v0

    :goto_18
    if-eqz v0, :cond_1b

    return-object v0

    :cond_1b
    sget-object v4, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    sget-object v0, Lyd/b;->l:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_23
    const/4 v6, 0x0

    :goto_24
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    sget-object v10, Lyd/a;->h:Ljava/util/logging/Logger;

    if-eqz v0, :cond_124

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lhe/d;

    :try_start_36
    invoke-interface {v11}, Lhe/d;->c0()Ljava/util/List;

    move-result-object v6
    :try_end_3a
    .catch Ljava/lang/SecurityException; {:try_start_36 .. :try_end_3a} :catch_3b

    goto :goto_43

    :catch_3b
    move-exception v0

    sget-object v12, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v13, "Could not lookup DNS server"

    invoke-virtual {v10, v12, v13, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_43
    if-nez v6, :cond_60

    invoke-interface {v11}, Lhe/d;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "DnsServerLookupMechanism \'"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' did not return any DNS server"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v4, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    goto :goto_24

    :cond_60
    invoke-virtual {v10, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_9d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_6f
    :goto_6f
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6f

    const-string v13, ", "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6f

    :cond_8a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v11}, Lhe/d;->getName()Ljava/lang/String;

    move-result-object v12

    new-array v13, v7, [Ljava/lang/Object;

    aput-object v12, v13, v8

    aput-object v0, v13, v9

    const-string v0, "DnsServerLookupMechanism {0} returned the following DNS servers: {1}"

    invoke-virtual {v10, v4, v0, v13}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_9d
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a1
    :goto_a1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const-string v13, "The DNS server lookup mechanism \'"

    if-eqz v12, :cond_103

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    sget-object v14, Lne/c;->a:Ljava/util/regex/Pattern;

    if-nez v12, :cond_b5

    const/4 v14, 0x0

    goto :goto_bf

    :cond_b5
    sget-object v14, Lne/c;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v14, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    :goto_bf
    if-nez v14, :cond_d4

    if-nez v12, :cond_c5

    const/4 v14, 0x0

    goto :goto_cf

    :cond_c5
    sget-object v14, Lne/c;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v14, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v14

    :goto_cf
    if-eqz v14, :cond_d2

    goto :goto_d4

    :cond_d2
    const/4 v14, 0x0

    goto :goto_d5

    :cond_d4
    :goto_d4
    const/4 v14, 0x1

    :goto_d5
    const-string v15, "\'"

    if-nez v14, :cond_ea

    invoke-interface {v11}, Lhe/d;->getName()Ljava/lang/String;

    move-result-object v14

    const-string v3, "\' returned an invalid non-IP address result: \'"

    invoke-static {v13, v14, v3, v12, v15}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_a1

    :cond_ea
    sget-object v3, Lyd/b;->o:Ljava/util/Set;

    invoke-interface {v3, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a1

    invoke-interface {v11}, Lhe/d;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v14, "\' returned a blacklisted result: \'"

    invoke-static {v13, v3, v14, v12, v15}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_a1

    :cond_103
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10a

    goto :goto_124

    :cond_10a
    invoke-interface {v11}, Lhe/d;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' returned not a single valid IP address after sanitazion"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    goto/16 :goto_23

    :cond_124
    :goto_124
    if-nez v6, :cond_12e

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_12b
    move-object v3, v0

    goto/16 :goto_1b9

    :cond_12e
    sget v3, Lyd/a;->i:I

    invoke-static {v3}, Landroidx/appcompat/widget/q;->a(I)Z

    move-result v0

    invoke-static {v3}, Landroidx/appcompat/widget/q;->b(I)Z

    move-result v4

    if-eqz v0, :cond_145

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    move-object v5, v0

    goto :goto_146

    :cond_145
    const/4 v5, 0x0

    :goto_146
    if-eqz v4, :cond_153

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    invoke-direct {v0, v11}, Ljava/util/ArrayList;-><init>(I)V

    move-object v11, v0

    goto :goto_154

    :cond_153
    const/4 v11, 0x0

    :goto_154
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v12, 0x0

    :goto_159
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ac

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/lang/String;

    :try_start_166
    invoke-static {v13}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0
    :try_end_16a
    .catch Ljava/net/UnknownHostException; {:try_start_166 .. :try_end_16a} :catch_19c

    instance-of v13, v0, Ljava/net/Inet4Address;

    if-eqz v13, :cond_17b

    invoke-static {v3}, Landroidx/appcompat/widget/q;->a(I)Z

    move-result v13

    if-nez v13, :cond_175

    goto :goto_1aa

    :cond_175
    check-cast v0, Ljava/net/Inet4Address;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_187

    :cond_17b
    instance-of v13, v0, Ljava/net/Inet6Address;

    if-eqz v13, :cond_18a

    if-nez v4, :cond_182

    goto :goto_1aa

    :cond_182
    check-cast v0, Ljava/net/Inet6Address;

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_187
    add-int/lit8 v12, v12, 0x1

    goto :goto_159

    :cond_18a
    new-instance v2, Ljava/lang/AssertionError;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "The address \'"

    const-string v4, "\' is neither of type Inet(4|6)Address"

    invoke-static {v3, v0, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2

    :catch_19c
    move-exception v0

    sget-object v14, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v15, "Could not transform \'"

    const-string v8, "\' to InetAddress"

    invoke-static {v15, v13, v8}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v14, v8, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1aa
    const/4 v8, 0x0

    goto :goto_159

    :cond_1ac
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_12b

    :goto_1b9
    iget-boolean v0, v1, Lyd/b;->k:Z

    const/4 v4, 0x3

    if-eqz v0, :cond_226

    iget v0, v1, Lyd/a;->f:I

    invoke-static {v0}, Lt1/d;->a(I)I

    move-result v5

    sget-object v6, Lyd/b;->m:Ljava/util/concurrent/CopyOnWriteArraySet;

    iget-object v8, v1, Lyd/a;->c:Ljava/util/Random;

    if-eqz v5, :cond_217

    sget-object v11, Lyd/b;->n:Ljava/util/concurrent/CopyOnWriteArraySet;

    if-eq v5, v9, :cond_20f

    if-eq v5, v7, :cond_202

    if-ne v5, v4, :cond_1df

    invoke-static {v11, v8}, Lcd/q0;->f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    invoke-static {v6, v8}, Lcd/q0;->f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    goto :goto_21e

    :cond_1df
    new-instance v2, Ljava/lang/AssertionError;

    if-eq v0, v9, :cond_1f6

    if-eq v0, v7, :cond_1f3

    if-eq v0, v4, :cond_1f0

    const/4 v3, 0x4

    if-eq v0, v3, :cond_1ed

    const-string v0, "null"

    goto :goto_1f8

    :cond_1ed
    const-string v0, "v6v4"

    goto :goto_1f8

    :cond_1f0
    const-string v0, "v4v6"

    goto :goto_1f8

    :cond_1f3
    const-string v0, "v6only"

    goto :goto_1f8

    :cond_1f6
    const-string v0, "v4only"

    :goto_1f8
    const-string v3, "Unknown ipVersionSetting: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2

    :cond_202
    invoke-static {v6, v8}, Lcd/q0;->f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    invoke-static {v11, v8}, Lcd/q0;->f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    goto :goto_21e

    :cond_20f
    invoke-static {v11, v8}, Lcd/q0;->f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    :goto_215
    const/4 v5, 0x0

    goto :goto_21e

    :cond_217
    invoke-static {v6, v8}, Lcd/q0;->f(Ljava/util/Set;Ljava/util/Random;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/InetAddress;

    goto :goto_215

    :goto_21e
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_226

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_226
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :cond_234
    :goto_234
    if-ge v8, v6, :cond_2ec

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v8, v8, 0x1

    check-cast v0, Ljava/net/InetAddress;

    iget-object v7, v1, Lyd/b;->j:Ljava/util/Set;

    invoke-interface {v7, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_261

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Skipping "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " because it was marked as \"recursion not available\""

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    goto :goto_234

    :cond_261
    :try_start_261
    invoke-virtual {v1, v2, v0}, Lyd/a;->f(Lce/a;Ljava/net/InetAddress;)Lee/c;

    move-result-object v9
    :try_end_265
    .catch Ljava/io/IOException; {:try_start_261 .. :try_end_265} :catch_2e7

    iget-object v11, v9, Lee/c;->a:Lce/a;

    iget-boolean v12, v11, Lce/a;->h:Z

    iget-object v13, v11, Lce/a;->c:Lce/a$c;

    if-nez v12, :cond_28e

    invoke-interface {v7, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_234

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "The DNS server "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " returned a response without the \"recursion available\" (RA) flag set. This likely indicates a misconfiguration because the server is not suitable for DNS resolution"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    goto :goto_234

    :cond_28e
    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    if-eqz v7, :cond_2e6

    if-eq v7, v4, :cond_2e6

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lce/a;->d()Lce/b;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v14, " asked for "

    const-string v15, " with error code: "

    const-string v4, "Response from "

    invoke-static {v4, v0, v14, v7, v15}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "."

    invoke-static {v0, v12, v4}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v10, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v4

    if-nez v4, :cond_2c8

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "\n"

    invoke-static {v0, v7, v4}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2c8
    invoke-virtual {v10, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    new-instance v0, Lyd/c$a;

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "Received "

    const-string v11, " error response\n"

    invoke-static {v9, v4, v11, v7}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2e3
    const/4 v4, 0x3

    goto/16 :goto_234

    :cond_2e6
    return-object v9

    :catch_2e7
    move-exception v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e3

    :cond_2ec
    invoke-static {v5}, Lne/d;->a(Ljava/util/ArrayList;)V

    new-instance v0, Lyd/c$c;

    const-string v2, "No DNS server could be queried"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
