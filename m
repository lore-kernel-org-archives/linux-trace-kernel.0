Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101628;
	b=dzDAdWTptPGLD0x0mwVQsTm56lvdUAQw1MHT1NMlqpEdA3VKyZcO21gv6KvkyhyS7In+
	 4pJqtkpD9+s+EvSH7tB8tb6VqLF9aOAXS59+Z+nbrlG6GWjNAhzdh0D7PU+4h42+0s1Ld
	 xSIWMVisYRf4lN25MTztTQfpKZuRevdkbMlyOGRD/vIouyWUhTJAvOLDXU1UsBkCLjv1C
	 RTJGC8yFJgW8PgarjT66Rx7ICNMCowYtSl0L9e1spUSg2Iz7O53Pe0LgXgyqAaXmq7gy0
	 CZli4wkauP2vjTOb3GLM+Vbx16zAGoAS2Ki/jPU7Gge4GtBNaI5Jh9U+t7ajcUKPRYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KdD2PVnQMAOvWyS0RTMVwrgktQy30PO6Ryctb2QWXUg=;
	b=fV95lNDsTX89CYtuW0JV5xa3e1FBnGN5pxBoWZctyouyz21Q7VvarH7xDinicrLr4NLB
	 LKea2YrdILdyr14SZ5AC0V3pEY4/d/uRqMPwGoztaUKIRel5Rklfrq9wV5hYDvYzPZBnf
	 m/zQZXSBs8XArA2qLUzggDAs0snutJNLyCgj967fuwHdqDeJRhLg4FRFeGqUI3V6FiGYn
	 QM+XonesKpwy+Wpq22/PAOMi3dnfnNLjkbieAyX2cVObkn5Os41V5yczKovwu8Ujvclob
	 INs+F/4Z9gWzn5E70ZcJstsHs1p3tBUjuyT97ZxTeQZaSYJBtv78TqU4Ep+7pxFIa7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeoD7g+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F3F606A31A;
	Thu, 24 Dec 2026 08:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeoD7g+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ADEB1F000D9;
	Thu, 24 Dec 2026 08:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101627;
	bh=KdD2PVnQMAOvWyS0RTMVwrgktQy30PO6Ryctb2QWXUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DeoD7g+4+Y6Hp0Seck1SawldjgUXkorO7//FS82000C99DCetdPs4Z/yb+AX49RWO
	 7rHbXhszArrZkePo/wLiFuJY9EYIe/FKeabSs0y4+94HaCdzEq+di5KLNkF/caIQ2m
	 AFhijJmEfbNTQPUQGWuPbhcipo/CgWjPX8js/G7THvKEsEbkzQcaGCcP1W1NPgSLRm
	 GcjegUa+RjKlgcumTg41kcl5xwIrle7yMGGDfxJuFYRTQ70CkVgwPM5IIxDHBVFlMO
	 Ir4O9s9Q4odwQ6LxNKkTsdISKTCuzHNG31LMlCNBhcO0OvPxPTU2XDt3m87d6ZPdBL
	 2Ka21jDrA7NiQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eren Sen <contact.sen.eren@gmail.com>
Cc: rostedt@goodmis.org, mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracefs: make the root inode a tracefs_inode
Date: Thu, 24 Dec 2026 17:40:24 +0900
Message-ID: <undine-1798101624632331510-d9ba1302f70ae1b5@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261222095423.5255-1-contact.sen.eren@gmail.com>
References: <20261222095423.5255-1-contact.sen.eren@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 12:54:23 +0300, Eren Sen <contact.sen.eren@gmail.com> wrote:
> tracefs_fill_super() calls simple_fill_super(), which allocates the
> root inode while sb->s_op is still the default, that is from the
> generic inode_cache, and only then switches s_op to
> tracefs_super_operations. When the superblock is shut down, the root
> inode goes through tracefs_drop_inode(), tracefs_destroy_inode() and
> tracefs_free_inode(). These treat it as a struct tracefs_inode: they
> access ti->flags and unlink ti->list beyond the end of the object, and
> free it into tracefs_inode_cachep.
> 
> This is normally hidden because tracefs is pinned once the tracing
> code creates its files at boot. With lockdown=confidentiality on the
> kernel command line, tracing_init_dentry() is refused, nothing pins
> tracefs, and mounting and unmounting it as root oopses (arm64, master
> at c912c0c963de):
> 
>   pc : tracefs_destroy_inode+0x3c/0x5c
>   lr : tracefs_destroy_inode+0x24/0x5c
>   ...
>   evict
>   iput
>   dentry_unlink_inode
>   shrink_dcache_for_umount
>   kill_anon_super
> 
> Reproducer: boot with lockdown=confidentiality, then as root:
> 
>   mount -t tracefs nodev /mnt && umount /mnt
> 
> LTP's fanotify25 reaches the same path.
> 
> Allocate the root inode with tracefs_get_inode() after s_op is set, so
> that it comes from tracefs_alloc_inode() like every other tracefs
> inode.
> 
> Tested on arm64 with v6.18.70 and with master at c912c0c963de: without
> the patch the umount oopses under lockdown=confidentiality; with it,
> mount and umount succeed with and without lockdown.
> 
> Fixes: ba37ff75e04b ("eventfs: Implement tracefs_inode_cache")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eren Sen <contact.sen.eren@gmail.com>

This looks good to me.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks,

> ---
>  fs/tracefs/inode.c | 31 +++++++++++++++++++++++++------
>  1 file changed, 25 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> index e0832b2..5d6bc23 100644
> --- a/fs/tracefs/inode.c
> +++ b/fs/tracefs/inode.c
> @@ -464,15 +464,34 @@ static const struct dentry_operations tracefs_dentry_operations = {
>  
>  static int tracefs_fill_super(struct super_block *sb, struct fs_context *fc)
>  {
> -	static const struct tree_descr trace_files[] = {{""}};
> -	int err;
> -
> -	err = simple_fill_super(sb, TRACEFS_MAGIC, trace_files);
> -	if (err)
> -		return err;
> +	struct inode *inode;
>  
> +	sb->s_blocksize = PAGE_SIZE;
> +	sb->s_blocksize_bits = PAGE_SHIFT;
> +	sb->s_magic = TRACEFS_MAGIC;
> +	sb->s_time_gran = 1;
>  	sb->s_op = &tracefs_super_operations;
>  	sb->s_iflags |= SB_I_NO_ATOMIC_MKDIR;
> +
> +	/*
> +	 * The root inode is dropped, destroyed and freed through
> +	 * tracefs_super_operations like every other inode of this
> +	 * filesystem, so it must come from tracefs_alloc_inode() too.
> +	 * simple_fill_super() would allocate it from the generic inode
> +	 * cache before s_op is set.
> +	 */
> +	inode = tracefs_get_inode(sb);
> +	if (!inode)
> +		return -ENOMEM;
> +	inode->i_ino = 1;
> +	inode->i_mode = S_IFDIR | 0755;
> +	inode->i_op = &simple_dir_inode_operations;
> +	inode->i_fop = &simple_dir_operations;
> +	set_nlink(inode, 2);
> +	sb->s_root = d_make_root(inode);
> +	if (!sb->s_root)
> +		return -ENOMEM;
> +
>  	tracefs_apply_options(sb, false);
>  	set_default_d_op(sb, &tracefs_dentry_operations);
>  
> 
> base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
> 
> -- 
> 2.54.0 (Apple Git-157)
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
