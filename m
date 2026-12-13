Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126908;
	b=N0ReK60KP6A5J/4T7diR4++w+LPfDhfVnOsBxGXfyXVfP6/EyVQ+DCEJVhBRUAGc1Cvy
	 0ukeeMz6Ynn00LOPQ79zRbClJawwLlnDptg5LcPTBfeRNd8UqLGPLPwe1ArPNuqXiC1FL
	 EHz1ZWHK7r05rPZGnXfTZuqOqORuOPTggMG3Xqp9GaAKHQZ6x50MhO7GMjL95qHZLcFoi
	 qdflq1MmJf4lsr+nqe9AIzFQap6TeDNvVVglbB3hQ0kLVpcdl7fiETxKFOYdXSDM8V5HR
	 tTBJ0RyOQowO4LjDTuZuwzgsmQDTJ+oTH70sDVf95CAJgj6p3jcpROPjnI1MpnPXnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126908;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=4AHBvQzdBAPyoEnJ8KrKP6HdBv3H3p85tejyDDUwwb4=;
	b=nPT7a9TP3qliuSVYgi2KfQepkRqMaksVL9QWKPg5srudc42dILJ1ttcniJxo8TQeaCb0
	 UCERDtUkBE+m8jSu4xilOkwy3K/1WRFgr1CBq4AkdkEcyb3+rMctE6CyNpxSFdmv7RHwK
	 yqLRrqQ3dKR1A/XEQbSVeLaqU2/15W1Qt84AcI2YRFCbJ3YBE47kiyT5tTZlA6Lmtnjhd
	 VsagdZn9hBjcITUcLs8arvyI+EoEF53DtLtR4W8sGTYckqufsAHI36uChMfjljZuzZvvx
	 ZrQJXqbmcmCAfw9B7pS2uTd8Fc6OZx3Svtr6Clt7zY/e6LZ1v+bIhDxlIwKIV4iXtRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08217606A697;
	Sun, 13 Dec 2026 01:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08217606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jn5wk5LWgzMljX;
	Sun, 13 Dec 2026 02:55:02 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH] tracefs: Avoid racy redundant owner updates in permission checks
Date: Sun, 13 Dec 2026 07:24:41 +0530
Message-ID: <20261213015441.3072547-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
References: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jn5wk5LWgzMljX

From: Brahmajit Das <bdas@suse.de>

set_tracefs_inode_owner() is called from tracefs_permission() and
tracefs_getattr() without any lock. On every call it unconditionally
stores inode->i_uid and inode->i_gid for inodes whose ownership was
not explicitly set, even when the value is unchanged. These stores
race with each other and with lockless readers in the VFS such as
inode_permission() and may_delete_dentry(), which KCSAN reports:

  BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission

  write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 1:
   set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
   tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
   inode_permission+0x2b4/0x3c0 fs/namei.c:653
   may_open+0x25b/0x350 fs/namei.c:4275

  read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 0:
   i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
   HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
   may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
   vfs_unlink+0x43/0x4c0 fs/namei.c:5645

The owner only actually changes after a remount with uid=/gid= or a
chown of an instance or events root. Only store the new owner when it
differs from the current one, so the common path is reduced to reads,
and annotate the remaining accesses with READ_ONCE()/WRITE_ONCE().

This patch was developed with assistance from Claude (claude-opus-5-5).

Fixes: 8186fff7ab64 ("tracefs/eventfs: Use root and instance inodes as default ownership")
Reported-by: syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2001d5c1c7b202318c13
Signed-off-by: Brahmajit Das <bdas@suse.de>
---
 fs/tracefs/inode.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
index 5020365ca704..7cd556beb695 100644
--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -157,8 +157,13 @@ static void set_tracefs_inode_owner(struct inode *inode)
 	kuid_t uid;
 	kgid_t gid;
 
-	uid = root_inode->i_uid;
-	gid = root_inode->i_gid;
+	/*
+	 * This runs from ->permission() and ->getattr() without any lock,
+	 * so the owner of any of these inodes can be read and updated
+	 * concurrently by other callers and by the VFS.
+	 */
+	uid = READ_ONCE(root_inode->i_uid);
+	gid = READ_ONCE(root_inode->i_gid);
 
 	/*
 	 * If the root is not the mount point, then check the root's
@@ -172,21 +177,24 @@ static void set_tracefs_inode_owner(struct inode *inode)
 		root_inode = d_inode(root_inode->i_sb->s_root);
 
 		if (!(rti->flags & TRACEFS_UID_PERM_SET))
-			uid = root_inode->i_uid;
+			uid = READ_ONCE(root_inode->i_uid);
 
 		if (!(rti->flags & TRACEFS_GID_PERM_SET))
-			gid = root_inode->i_gid;
+			gid = READ_ONCE(root_inode->i_gid);
 	}
 
 	/*
 	 * If this inode has never been referenced, then update
-	 * the permissions to the superblock.
+	 * the permissions to the superblock. Only store when the
+	 * owner actually changes.
 	 */
-	if (!(ti->flags & TRACEFS_UID_PERM_SET))
-		inode->i_uid = uid;
+	if (!(ti->flags & TRACEFS_UID_PERM_SET) &&
+	    !uid_eq(READ_ONCE(inode->i_uid), uid))
+		WRITE_ONCE(inode->i_uid, uid);
 
-	if (!(ti->flags & TRACEFS_GID_PERM_SET))
-		inode->i_gid = gid;
+	if (!(ti->flags & TRACEFS_GID_PERM_SET) &&
+	    !gid_eq(READ_ONCE(inode->i_gid), gid))
+		WRITE_ONCE(inode->i_gid, gid);
 }
 
 static int tracefs_permission(const struct mnt_idmap *idmap,
-- 
2.56.1

