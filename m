Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071323;
	b=QceOnR41CMV6vvsd4HJv7wB9+RhwLm+uJCbAHGAbxcuxtTi73zwcNkdtr+QOjmq16vSQ
	 4uc/ThWK/1n+uiTU8Mf6tlzP5cNYqUSrt1rDM80UnH8ej3n5ggafutduT70OWBsOddriI
	 JB/8HkolZ8v2/E2Pf46HTSkF7fYu9rgT6mHyjokSVE94RZfL64lb1hePv72somnduqZjG
	 WywgIp8i34hC9O33RViK5gVZ7xmxeD5JkagPnTkUGi27Iq6IZRPpY6maSKLm+2Na52UTC
	 j/sUaqy2ARW5Hd6y2/TgikvvAK6tG0Zo8x6juPq5o/fDN9hgHwBly48oyPHqoC7TTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071323;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=iTY6nnEuqtzO3wdvVg9mVyLo2PBq4NmaJco0gdcRlq0=;
	b=Sgvi+NhpT1J2gW4RjFvH+V/2oX1Mh4tTSyUQHtA2TfkmBbHpMxR9h9hbDSy7MVfSsZms
	 ZAbsjy+pelSPlOH/UPqQ68eYA6fIgL4jkdfqPmBUSXEru6MQLX0m4dT6n3VvvghdaZAbo
	 MGVfzjH0xJ2HRpUqeu+pKQhgH8iycpFYZgOAQ94VsuKeR2isTZQPGDQSVI5EamqbWwIuZ
	 VhB0wQCi3yGWXPwMMQgK4mo6E5mmrSri+43s0Mu6TuwFuMCkEoWJG/v/6qBe7I8MNU7qQ
	 bKYQ2wE84q8H6fvkWFKsUOPqww+UFhmmW7clk1qvCxu6li88mwwUQIhZ87ymxYFfT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6rjs39Ei;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B03606A320;
	Mon, 30 Nov 2026 20:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B03606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=6rjs39Ei
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9969C1C4665;
	Mon, 30 Nov 2026 20:42:01 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id EB6092000F;
	Mon, 30 Nov 2026 20:41:59 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:41:58 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Manuel Ebner <manuelebnerli@mailbox.org>
Subject: [PATCH] eventfs: Add kernel doc to eventfs_root_lookup_ro()
Message-ID: <20261130154158.30cfa3d5@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: EB6092000F
X-Stat-Signature: 5mzegkhcci7h1xpyz1kozbu15jxrk7oy
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/NF0P1diulL7v3WFqAIZsntsyZNvBwvq0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=iTY6nnEuqtzO3wdvVg9mVyLo2PBq4NmaJco0gdcRlq0=; b=6rjs39EiTUIO6ppwDHuA3O8KAdx+fTxuWYasOHfQ6qPnIi+FBPjnu4qdZQV+nO/tr5Sg6Ycj5mtZKlkTju3/x6g9NXlnjiSgqzOcQMObiA5s8ul0eqSjBACKUu2W2AscsPAMCcxX06eJKu8i+Iwky3l3nu6/R/yUqXxPvUGAOdk=
X-HE-Tag: 1796071319-762784
X-HE-Meta: U2FsdGVkX19pBoQCd2awrkefXSCSpYel56SHpZU3XkgGnD5rDmDxi83pCoqB9+DEtMO2+dD8kSzsCdIGb6GMZfqoBFBCFEHgwlOQx9NxalPK6M3X19up1YNqrDmdrHEOoTY4sNmo+Rg4OZefjfCZ3ErqsHL9O9Fa4ykzWztp10YUDhG5/DB02uVJ9+Zn0OXDCdxa8O53K40EKFFj+pWlfiF+WZcyQ82f3+xWYDSJXOp6SMk3xm2NIHbz86Mq9n4dnfjI888s7fFaPdDeH2GzHVPHYfBcTeJNBf5j5KFh6pUHdnvDPgBmLw5fLz2mPOOy6U3oU0SUzF4kJh+dfY1cKJQvdkcv2kDzxxbQC1YBouGde5ogJhmYp6ejmLWC0dZjYoEmIXau856tO3/m6UKrW2N4TyY/1Hyk4s+kQVJwoxJCArbxEUbCrlmI1apoWkYBaWEY59tZNCNHuQ6FTrbsow==

From: Steven Rostedt <rostedt@goodmis.org>

When eventfs_root_lookup() was split to have a read-only version, the
kerneldoc stayed with the helper function and just added the @ro
parameter. But what really should have been done was add a kerneldoc to
the new eventfs_root_lookup_ro() function.

Also fix up the description to mention the creation of inodes and
dentries.

Reported-by: Manuel Ebner <manuelebnerli@mailbox.org>
Link: https://lore.kernel.org/all/20261130195627.1893730-1-manuelebnerli@mailbox.org/
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 fs/tracefs/event_inode.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/fs/tracefs/event_inode.c b/fs/tracefs/event_inode.c
index e57c962ca441..8f5e714f267e 100644
--- a/fs/tracefs/event_inode.c
+++ b/fs/tracefs/event_inode.c
@@ -650,17 +650,6 @@ lookup_file_dentry(struct dentry *dentry,
 	return lookup_file(ei, dentry, mode, attr, data, fops, ro);
 }
 
-/**
- * eventfs_root_lookup - lookup routine to create file/dir
- * @dir: in which a lookup is being done
- * @dentry: file/dir dentry
- * @flags: Just passed to simple_lookup()
- * @ro: Denote if this is from a read-only eventfs
- *
- * Used to create dynamic file/dir with-in @dir, search with-in @ei
- * list, if @dentry found go ahead and create the file/dir
- */
-
 static struct dentry *__eventfs_root_lookup(struct inode *dir,
 					    struct dentry *dentry,
 					    unsigned int flags,
@@ -712,6 +701,16 @@ static struct dentry *__eventfs_root_lookup(struct inode *dir,
 	return NULL;
 }
 
+/**
+ * eventfs_root_lookup - lookup routine to create file/dir
+ * @dir: in which a lookup is being done
+ * @dentry: file/dir dentry
+ * @flags: Just passed to simple_lookup()
+ *
+ * Used to create dynamic file/dir with-in @dir, search with-in @ei
+ * list, if @dentry found go ahead and create the file/dir inode and
+ * dentries.
+ */
 static struct dentry *eventfs_root_lookup(struct inode *dir,
 					  struct dentry *dentry,
 					  unsigned int flags)
@@ -719,6 +718,19 @@ static struct dentry *eventfs_root_lookup(struct inode *dir,
 	return __eventfs_root_lookup(dir, dentry, flags, false);
 }
 
+/**
+ * eventfs_root_lookup_ro - lookup routine to create read only file/dir
+ * @dir: in which a lookup is being done
+ * @dentry: file/dir dentry
+ * @flags: Just passed to simple_lookup()
+ *
+ * Used to create dynamic file/dir with-in @dir, search with-in @ei
+ * list, if @dentry found go ahead and create the file/dir inode and
+ * dentries.
+ *
+ * This is used only for read only eventfs file system that displays
+ * only inframtion files for trace events.
+ */
 static struct dentry *eventfs_root_lookup_ro(struct inode *dir,
 					     struct dentry *dentry,
 					     unsigned int flags)
-- 
2.53.0

