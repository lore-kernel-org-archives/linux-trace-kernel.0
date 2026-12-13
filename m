Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129437;
	b=hbvVuC69vFkkDwAaigBu4XtylgmR9Jc6gfcb7FZ5GQL5xBEijOTvcVo3aBQpWIGvAJQh
	 egPMQ0+Ko8JRvVKcMr9GxKo7G4wvyD4c63nVbRRxL8OzYO3+9pky2Yi/gZsWoNDolpQWs
	 X6ZsaHEDJQBypm4hsCQN6s1tBVA8tQcFqmmNfD7xi0OVeTYgWdkT3jy546OiWAealSb9R
	 AZ1FBYs5XwO4W73YUiKvOU6AXE051PjwAeFszXXdLPWwQDuLkZ9TAI/6boXCry1MIiwM0
	 vGrj9Of6UxmaeXEHlM3lyonrq+QbTW/9l3w70tCipGfRYPhNz8ye3jONEiOcGlPlUdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129437;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Rspamd-Queue-Id;
	bh=1m9GKH4nTHD+WxgkIJRIHFF+rYMIbSLWCq7cy0DWlvM=;
	b=hsV/t8zZoDXOrgU/OdtuFEqUAhEAgbOGGABPNs8VEQWgWamkyQzQyE0FayDVzEnOLIUR
	 6Q6/898wtUCTFxvwskK32mAo1rvn67EmHfufZIR2UezW05R/iHfRku2Aslwe71LajLaUH
	 NIdJzP3NcFloVT1E6aFV0f4KwSPV6zpq+jQk39fyQp9RSrHpLZRgLOwyN4gslgvUI9qPJ
	 gf5+9iaWbELfBFrCWdmnWMcsSW/sHtvUi3NQOt0kiK6YlZXSyYwK2azoD23c10TPLmGxh
	 umPBlcu0edLfZYdbOdrq7+pJwgVD7NB6SAFldf0tBIp7IjL2eW/83Wr+V3W/NsNDKCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E57606A31D;
	Sun, 13 Dec 2026 02:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jn6sP5Ln4zKnfv;
	Sun, 13 Dec 2026 03:37:13 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
Date: Sun, 13 Dec 2026 08:07:06 +0530
From: Brahmajit Das <listout@listout.xyz>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com, syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH] tracefs: Avoid racy redundant owner updates in
 permission checks
Message-ID: <ax4EtnhbsVXyFKi0@listout.xyz>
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
X-Rspamd-Queue-Id: 4jn6sP5Ln4zKnfv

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
> >  	 */
> > -	if (!(ti->flags & TRACEFS_UID_PERM_SET))
> > -		inode->i_uid = uid;
> > +	if (!(ti->flags & TRACEFS_UID_PERM_SET) &&
> > +	    !uid_eq(READ_ONCE(inode->i_uid), uid))
> > +		WRITE_ONCE(inode->i_uid, uid);
> >  
> > -	if (!(ti->flags & TRACEFS_GID_PERM_SET))
> > -		inode->i_gid = gid;
> > +	if (!(ti->flags & TRACEFS_GID_PERM_SET) &&
> > +	    !gid_eq(READ_ONCE(inode->i_gid), gid))
> > +		WRITE_ONCE(inode->i_gid, gid);
> >  }
> >  
> >  static int tracefs_permission(const struct mnt_idmap *idmap,
> 
> -- 
> You received this message because you are subscribed to the Google Groups "syzkaller-bugs" group.
> To unsubscribe from this group and stop receiving emails from it, send an email to syzkaller-bugs+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller-bugs/20261212211555.463129cb%40robin.

Let me see. Sorry the v2 without seeing your email.

-- 
Regards,
listout
