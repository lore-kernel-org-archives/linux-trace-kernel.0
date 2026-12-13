Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129809;
	b=FJg56dIalzhEsyVT+vQNBTtIxmzxLB7DbC7s3S+F3iuym6hiOIqjZifJ6yID/zrlPXjW
	 U3guSiDvqZEeJhv0DmG8CarEpjVzwJGiNE1B/vGvqcrpBjayqdeCHM0r96gUqGvo2/exx
	 57OkslUd5gYTqYIEGOKsFLPd4jyvHnEa4YqwzUP/3ah7ArdREek7h3M8ECNspJ/joEBX7
	 KMh1ukOTSdz8ozh/J3Fn0M/ulnHNV8+r6vP3vh4ATKvp3mTJG2UjdZB1GmyaKMseRoCKN
	 7R212/4JnSdPPdQ2kQ1B/vaTP3L52XmkwaACffWdCfXRkI2a98Tfs+0ACxD+QhbrypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129809;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id;
	bh=JZ7S829yof5Uxws3zyv1OdPAcM0+b+mZ01VLgp/86sE=;
	b=YaO8IEp3IVcIxR3/l7q3GFx/8s60QLjLA+50sXFAUCOA1abFwNB9i8UFwXGb9BhicFf1
	 e20F571NY8OHD6PJQHvuhWBdxIqh0dL62N1+KH9hg54tu39FCrF9ceoORWNZxfBggbFMK
	 oQZhecMX8Iu6xx4sbT+86MVlxmU7n4U2FOs/1UvV6k693IrqsOW41OnCOzNQCqJTwVhzJ
	 DOQOsIREv9stMMP5+bajTDOTXBqfkYm+7ELnnBssAm4ISt4A+Zga3j+fbH/Mf4bOIspLB
	 G1GWlbtrkpi4Ai9v0Rjo6phticUFvGaTHKrXFA+dExOuCL5RCmrLhDDDnJN89mbZFaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA1A606A31D;
	Sun, 13 Dec 2026 02:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jn70Y0rtmzKnC2;
	Sun, 13 Dec 2026 03:43:25 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=listout@listout.xyz
Date: Sun, 13 Dec 2026 08:13:20 +0530
From: Brahmajit Das <listout@listout.xyz>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] tracefs: Avoid racy redundant owner updates in
 permission checks
Message-ID: <ax4E-Hhvkx5E5JuH@listout.xyz>
References: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
 <20261213015441.3072547-1-listout@listout.xyz>
 <20261212211555.463129cb@robin>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212211555.463129cb@robin>
X-Rspamd-Queue-Id: 4jn70Y0rtmzKnC2

On Sat, Dec 12, 2026 at 21:15:55 -0500, Steven Rostedt wrote:
> On Sun, 13 Dec 2026 07:24:41 +0530
> Brahmajit Das <listout@listout.xyz> wrote:
> 
> > From: Brahmajit Das <bdas@suse.de>
> > 
> > set_tracefs_inode_owner() is called from tracefs_permission() and
> > tracefs_getattr() without any lock. On every call it unconditionally
> > stores inode->i_uid and inode->i_gid for inodes whose ownership was
> > not explicitly set, even when the value is unchanged. These stores
> > race with each other and with lockless readers in the VFS such as
> > inode_permission() and may_delete_dentry(), which KCSAN reports:
> > 
> >   BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission
> > 
> >   write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 1:
> >    set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
> >    tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
> >    inode_permission+0x2b4/0x3c0 fs/namei.c:653
> >    may_open+0x25b/0x350 fs/namei.c:4275
> > 
> >   read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 0:
> >    i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
> >    HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
> >    may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
> >    vfs_unlink+0x43/0x4c0 fs/namei.c:5645
> > 
> > The owner only actually changes after a remount with uid=/gid= or a
> > chown of an instance or events root. Only store the new owner when it
> > differs from the current one, so the common path is reduced to reads,
> > and annotate the remaining accesses with READ_ONCE()/WRITE_ONCE().
> 
> What's wrong with writing all the time? It doesn't happen often.

It runs on every ->permission() and ->getattr() call, so every path
walk, open and stat under tracefs stores to i_uid/i_gid. Those stores
race with the VFS reading them without locks (HAS_UNMAPPED_ID(),
generic_permission(), ...), which is what syzbot flags. Marking the
write with WRITE_ONCE() alone doesn't help, since the VFS reads are
plain. Skipping the store when nothing changed leaves only reads in
the common case.

If you'd rather keep the unconditional stores, I can wrap them in
data_race() instead, but that would also hide the case where the
owner really changes.

> > 
> > This patch was developed with assistance from Claude (claude-opus-5-5).
> 
> Obviously.
> 
> > 
> > Fixes: 8186fff7ab64 ("tracefs/eventfs: Use root and instance inodes as default ownership")
> > Reported-by: syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=2001d5c1c7b202318c13
> > Signed-off-by: Brahmajit Das <bdas@suse.de>
> > ---
> >  fs/tracefs/inode.c | 26 +++++++++++++++++---------
> >  1 file changed, 17 insertions(+), 9 deletions(-)
> > 
> > diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> > index 5020365ca704..7cd556beb695 100644
> > --- a/fs/tracefs/inode.c
> > +++ b/fs/tracefs/inode.c
> > @@ -157,8 +157,13 @@ static void set_tracefs_inode_owner(struct inode *inode)
> >  	kuid_t uid;
> >  	kgid_t gid;
> >  
> > -	uid = root_inode->i_uid;
> > -	gid = root_inode->i_gid;
> > +	/*
> > +	 * This runs from ->permission() and ->getattr() without any lock,
> > +	 * so the owner of any of these inodes can be read and updated
> > +	 * concurrently by other callers and by the VFS.
> > +	 */
> 
> AI loves to add very verbose comments where much simpler (and easier to
> read) ones would suffice.
> 
> 	/* These values are read locklessly */
> 
> There, simple and to the point :-p
> 
> 

Fair point, will use your comment in v3.
> > +	uid = READ_ONCE(root_inode->i_uid);
> > +	gid = READ_ONCE(root_inode->i_gid);
> >  
> >  	/*
> >  	 * If the root is not the mount point, then check the root's
> > @@ -172,21 +177,24 @@ static void set_tracefs_inode_owner(struct inode *inode)
> >  		root_inode = d_inode(root_inode->i_sb->s_root);
> >  
> >  		if (!(rti->flags & TRACEFS_UID_PERM_SET))
> > -			uid = root_inode->i_uid;
> > +			uid = READ_ONCE(root_inode->i_uid);
> >  
> >  		if (!(rti->flags & TRACEFS_GID_PERM_SET))
> > -			gid = root_inode->i_gid;
> > +			gid = READ_ONCE(root_inode->i_gid);
> >  	}
> >  
> >  	/*
> >  	 * If this inode has never been referenced, then update
> > -	 * the permissions to the superblock.
> > +	 * the permissions to the superblock. Only store when the
> > +	 * owner actually changes.
> 
> Why?
> 
> -- Steve
> 

I'm guessing this is the same as the first question.

Steven, I came up with this, does this look right to you?

--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -157,8 +157,9 @@ static void set_tracefs_inode_owner(struct inode *inode)
 	kuid_t uid;
 	kgid_t gid;

-	uid = root_inode->i_uid;
-	gid = root_inode->i_gid;
+	/* These values are read locklessly */
+	uid = KUIDT_INIT(READ_ONCE(root_inode->i_uid.val));
+	gid = KGIDT_INIT(READ_ONCE(root_inode->i_gid.val));

 	/*
 	 * If the root is not the mount point, then check the root's
@@ -172,21 +173,24 @@ static void set_tracefs_inode_owner(struct inode *inode)
 		root_inode = d_inode(root_inode->i_sb->s_root);

 		if (!(rti->flags & TRACEFS_UID_PERM_SET))
-			uid = root_inode->i_uid;
+			uid = KUIDT_INIT(READ_ONCE(root_inode->i_uid.val));

 		if (!(rti->flags & TRACEFS_GID_PERM_SET))
-			gid = root_inode->i_gid;
+			gid = KGIDT_INIT(READ_ONCE(root_inode->i_gid.val));
 	}

 	/*
 	 * If this inode has never been referenced, then update
-	 * the permissions to the superblock.
+	 * the permissions to the superblock. Skip redundant stores,
+	 * as they race with lockless readers in the VFS.
 	 */
-	if (!(ti->flags & TRACEFS_UID_PERM_SET))
-		inode->i_uid = uid;
+	if (!(ti->flags & TRACEFS_UID_PERM_SET) &&
+	    !uid_eq(KUIDT_INIT(READ_ONCE(inode->i_uid.val)), uid))
+		WRITE_ONCE(inode->i_uid.val, __kuid_val(uid));

-	if (!(ti->flags & TRACEFS_GID_PERM_SET))
-		inode->i_gid = gid;
+	if (!(ti->flags & TRACEFS_GID_PERM_SET) &&
+	    !gid_eq(KGIDT_INIT(READ_ONCE(inode->i_gid.val)), gid))
+		WRITE_ONCE(inode->i_gid.val, __kgid_val(gid));
 }

 static int tracefs_permission(const struct mnt_idmap *idmap,

If this looks good to you I'm happy to send in a V3

-- 
Regards,
listout
