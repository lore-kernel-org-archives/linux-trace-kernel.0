Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128168;
	b=X0V5m8Ylg2wYRy7U+qEkiR8krKiLlKvCpfdXAclrXSVnFurL570oR7RRS4UsMEzuFyuF
	 Qp4E5J4iDM49C6+9nQ+GfDwOBY37Fvr/7OgjUPeJlNvQd2TrkZwyGAHdvVEVBHF1GO3Bw
	 H1TF/n3KBob5juX73/Ld1Z3fB2+zQJKeNSdbjweiaN36F3c8LFnL1/Mj95WaNXEiPC/yd
	 m6SpxchKsliTq0Y2CoIsJdj6/PA82v8D9Bo9aPfwW+2xPDq9onw19O0p1ihxf6mqSmFEW
	 buDxDTKf/hbhrkU5DT1d49Ny79IZiF/f4LFbM1dleyYFqIUUmXR+yxpnwiwLOwDpfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128168;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=biHy4HEtqbMbyWxIwdk5VPYSadpFsM3ue2cpOKQjx+8=;
	b=pWIIisNvKBMDq0Y3lVsmQJ4gC80UtmFqPX/rGPQlY9vyOifckRAXIUxVHlQ+uuF2v+F4
	 KUuNMQseB3DktHs/gxK6h4vLUrJgWKUeV3zB+Yvid7K5ElgTYc9nFovZ70xJt/F7jypH1
	 f3rzloIztQUMwOLEo3yTcIXB4jxnt6g7YbJGYXGXSBuQRvm96t3SwUNSOZGLW0lYYoah3
	 Tc2/cFIM+hFG58hF+dDRnMAEeI4tniXm5YIYyF8ez7E8Y60mN4a4aA8spXn52C/DSA1Sf
	 m2rO8x4YkUZo1Fc8OEXrgpjsjACtjwUwSvTsK31MT20jeDvwGTkbWznz4UAWv8dKhBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=aC2hYQaU;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC00606A31A;
	Sun, 13 Dec 2026 02:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=aC2hYQaU
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 382E64052A;
	Sun, 13 Dec 2026 02:15:59 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 0A48D2000F;
	Sun, 13 Dec 2026 02:15:56 +0000 (UTC)
Date: Sat, 12 Dec 2026 21:15:55 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Brahmajit Das <listout@listout.xyz>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com,
 syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>
Subject: Re: [PATCH] tracefs: Avoid racy redundant owner updates in
 permission checks
Message-ID: <20261212211555.463129cb@robin>
In-Reply-To: <20261213015441.3072547-1-listout@listout.xyz>
References: <6b1db2b0.77af066b.f53e0.00f6.GAE@google.com>
	<20261213015441.3072547-1-listout@listout.xyz>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 0A48D2000F
X-Stat-Signature: jgfi4cikjcwocm4p5qnaffrhdiruneqx
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1++YUIfFxopkLy3flwBZuVc1NKiIj1CDxU=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=biHy4HEtqbMbyWxIwdk5VPYSadpFsM3ue2cpOKQjx+8=; b=aC2hYQaUq8lv7v8fVAKjEyNQLylpWA7kI4Q7R0GODwH8DivQAfBuUE6O+1lY8yPmfJBHBeA5I5ai1pyeBraMqN02OHGaWUVvDpEqdXbm90c0dCkZpng1Fb1L73IL8+T2hcFYd5PW5gSMxYI0AdaSirP5LSSFqM08CkF/wsQXwGY=
X-HE-Tag: 1797128156-177695
X-HE-Meta: U2FsdGVkX19t5R4dcJE1Kp2KrAi+QyHAI58qQGKXHVWYv/XuWrDtdHQPn9vq0zErOASV3w2SHaWiT/FizTo4BN1oIW4hHUoOjbbvZrbsoAjpfBwUqg/q3MuNu5m9kLLKw0ndQvsHHb/T/tVS6UbZi6aKr+ZdmskWGyTmy1gxwzau7V8zrX2VobJ7+OQR6BtlnrwlIDLGRp4I+qmNPjI1Aj6RN3Zs37YVgNLJkhuMt4/xjmFzTMphttJO+ThjaXRHxPfdO9GY0He1O6LLCO9JuBH2fkFewCShJlHgc0jeGQBySPqBTpNLCZVoztP4tOzW0i4+VYVypc7KhWi2NO7xzvb4osbIpCzdT4QozkAxpN8WVkXqIqCosHTUqxo3Q/6J2lOdGtR0QvOI0yiBSpju0bI+nvu5gdoUSeCWF8S1i2sGO93nuZSjRAQuMR12sIAdKeyoxCvWu1nSyWlehk+lTMLf1GNnTYrLyWPAoKuxdkVOepoXVvpAYA==

On Sun, 13 Dec 2026 07:24:41 +0530
Brahmajit Das <listout@listout.xyz> wrote:

> From: Brahmajit Das <bdas@suse.de>
> 
> set_tracefs_inode_owner() is called from tracefs_permission() and
> tracefs_getattr() without any lock. On every call it unconditionally
> stores inode->i_uid and inode->i_gid for inodes whose ownership was
> not explicitly set, even when the value is unchanged. These stores
> race with each other and with lockless readers in the VFS such as
> inode_permission() and may_delete_dentry(), which KCSAN reports:
> 
>   BUG: KCSAN: data-race in HAS_UNMAPPED_ID / tracefs_permission
> 
>   write to 0xffff88811bc3d534 of 4 bytes by task 11605 on cpu 1:
>    set_tracefs_inode_owner fs/tracefs/inode.c:189 [inline]
>    tracefs_permission+0x158/0x190 fs/tracefs/inode.c:195
>    inode_permission+0x2b4/0x3c0 fs/namei.c:653
>    may_open+0x25b/0x350 fs/namei.c:4275
> 
>   read to 0xffff88811bc3d534 of 4 bytes by task 11309 on cpu 0:
>    i_gid_into_vfsgid include/linux/fs.h:1502 [inline]
>    HAS_UNMAPPED_ID+0x90/0xd0 include/linux/fs.h:2191
>    may_delete_dentry+0x389/0x4b0 fs/namei.c:3711
>    vfs_unlink+0x43/0x4c0 fs/namei.c:5645
> 
> The owner only actually changes after a remount with uid=/gid= or a
> chown of an instance or events root. Only store the new owner when it
> differs from the current one, so the common path is reduced to reads,
> and annotate the remaining accesses with READ_ONCE()/WRITE_ONCE().

What's wrong with writing all the time? It doesn't happen often.
> 
> This patch was developed with assistance from Claude (claude-opus-5-5).

Obviously.

> 
> Fixes: 8186fff7ab64 ("tracefs/eventfs: Use root and instance inodes as default ownership")
> Reported-by: syzbot+2001d5c1c7b202318c13@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=2001d5c1c7b202318c13
> Signed-off-by: Brahmajit Das <bdas@suse.de>
> ---
>  fs/tracefs/inode.c | 26 +++++++++++++++++---------
>  1 file changed, 17 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> index 5020365ca704..7cd556beb695 100644
> --- a/fs/tracefs/inode.c
> +++ b/fs/tracefs/inode.c
> @@ -157,8 +157,13 @@ static void set_tracefs_inode_owner(struct inode *inode)
>  	kuid_t uid;
>  	kgid_t gid;
>  
> -	uid = root_inode->i_uid;
> -	gid = root_inode->i_gid;
> +	/*
> +	 * This runs from ->permission() and ->getattr() without any lock,
> +	 * so the owner of any of these inodes can be read and updated
> +	 * concurrently by other callers and by the VFS.
> +	 */

AI loves to add very verbose comments where much simpler (and easier to
read) ones would suffice.

	/* These values are read locklessly */

There, simple and to the point :-p


> +	uid = READ_ONCE(root_inode->i_uid);
> +	gid = READ_ONCE(root_inode->i_gid);
>  
>  	/*
>  	 * If the root is not the mount point, then check the root's
> @@ -172,21 +177,24 @@ static void set_tracefs_inode_owner(struct inode *inode)
>  		root_inode = d_inode(root_inode->i_sb->s_root);
>  
>  		if (!(rti->flags & TRACEFS_UID_PERM_SET))
> -			uid = root_inode->i_uid;
> +			uid = READ_ONCE(root_inode->i_uid);
>  
>  		if (!(rti->flags & TRACEFS_GID_PERM_SET))
> -			gid = root_inode->i_gid;
> +			gid = READ_ONCE(root_inode->i_gid);
>  	}
>  
>  	/*
>  	 * If this inode has never been referenced, then update
> -	 * the permissions to the superblock.
> +	 * the permissions to the superblock. Only store when the
> +	 * owner actually changes.

Why?

-- Steve

>  	 */
> -	if (!(ti->flags & TRACEFS_UID_PERM_SET))
> -		inode->i_uid = uid;
> +	if (!(ti->flags & TRACEFS_UID_PERM_SET) &&
> +	    !uid_eq(READ_ONCE(inode->i_uid), uid))
> +		WRITE_ONCE(inode->i_uid, uid);
>  
> -	if (!(ti->flags & TRACEFS_GID_PERM_SET))
> -		inode->i_gid = gid;
> +	if (!(ti->flags & TRACEFS_GID_PERM_SET) &&
> +	    !gid_eq(READ_ONCE(inode->i_gid), gid))
> +		WRITE_ONCE(inode->i_gid, gid);
>  }
>  
>  static int tracefs_permission(const struct mnt_idmap *idmap,

