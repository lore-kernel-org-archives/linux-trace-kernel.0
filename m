Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726152;
	b=i79uuSBIzvD1i89hHzdizzhNgFEcqm4igbyb6KuEwIbH3agQQiv7lFh+M4nR9mAqdgn+
	 PaSwiSVpKrwb885SWcZhP9E6o89RXy/0fEkNB/X8xlLkSti9DjUWJYkZVkbxeidq9IJn0
	 kG8keCO7apv7HCarzQ88g4w4smQ/KlLGwJ1oL+UAeZFCS+2vDm4GZPsRQy3PXPjAbk8E5
	 VnDhOw/RbIOKjy7+YgJFSGl0CaNA79DckwcuQ9dE9dPIhkvaF2kiTZNu/QuyB1PorQ7hs
	 pavgEID+C3EBDfUper7Q6iHA58YlwPScSY/r6Pw9y7r4L313rFlCj9im7hxilRe4lsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726152;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=GycVnMhyAYPclf2VEEKPB3TibsZtMxJEbEmnh8CwjDQ=;
	b=VcMKDOfLoDtSrkYV2DVUnb9X8SzCJiLkHresg1n3EopMMQOoPz/vO/RC3lIUE7UQENcm
	 6u2YzpJ62aRWR6FTI12UeQGEkS+vuOvDo1xgZSvK5H1DkVsmVocfeYimeyaZhCZnC467S
	 elH5XOdS8q/eYjW0rO6WxZOXyGeAYsqXxBP8MCu0I9DBDKdIrITxnB6MLsf2bGSUaKTDE
	 DQan2XSzbbrFBm68rgq1t36s6p0rrtf6YKF5zbfNAtni71Ldb80TADekpQ2Ii1a9kG42O
	 z3Z6VUfS2exq8TneOLfI1UYTsEiGt0poP+8VWoAUl6yNu1a50iFI9vk+o9NHwsk/PyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xFytpUww;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583D9606A31F;
	Thu, 31 Dec 2026 14:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xFytpUww
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F251BC029A;
	Thu, 31 Dec 2026 14:09:03 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id 173956000A;
	Thu, 31 Dec 2026 14:09:02 +0000 (UTC)
Date: Thu, 31 Dec 2026 09:09:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] tracefs: Delay adding inode to tracefs_inodes until
 init succeeds
Message-ID: <20261231090900.5634d43a@gandalf.local.home>
In-Reply-To: <20261231015947.81987-1-mhun512@gmail.com>
References: <20261231015947.81987-1-mhun512@gmail.com>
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
X-Rspamd-Queue-Id: 173956000A
X-Stat-Signature: xbb9i1xaqd6byuomr737ed9xk3zn5ss6
X-Rspamd-Server: rspamout07
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/yYCC50kNutrtGSYB+qaDVYbxtHGOccZ4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=GycVnMhyAYPclf2VEEKPB3TibsZtMxJEbEmnh8CwjDQ=; b=xFytpUwwpPW/AZ9HXIwf1FA72hancqcbRthl7L5OXo3KiRwGg79t8+I0/5OcyH5nA64jqujyTaIcNCWmraDVDpJtwb8g36RCysv8Iu23IRp6vjNDNtY20plpdRXjI2o31A3mxGZCLbziEMICrdufSU85611pN7hD3dPYYGNVhS4=
X-HE-Tag: 1798726142-749281
X-HE-Meta: U2FsdGVkX1/xo8NPdGESBxRJvB/J44XDCATJCluJS0ejpJgzec5JQs54z4PiQA1vwkWOTKVBzD0ImYg1+dLDZEJJ41Xg78aTc5fMaM3WypIlJeg1TbMcKTewSsrCgmUivq+t/O7pVPSYacow+KFcdOM7O3bZaMVnY/TLsn2ONdoxF1982j80ODqgIii9tmtZ5j8OAwFnFmXCWl3bCOKmYCOCW9b1R1JpRy0x4BgFY/ecZwVEcMXQw0Zw3WD6FCJcyi/HNWQ4ixDag+Ogu/V3NGjP7bciGm+McIKxc8HfeziEgyGblznk8MmQ3tQdcL/bJkc5veW4B9CsRlefMPnqaNPkNZ17UCYfbAwZbc8yio+vwjex95mqhQ==

On Wed, 30 Dec 2026 20:59:47 -0500
Myeonghun Pak <mhun512@gmail.com> wrote:

> tracefs_alloc_inode() adds the new inode to the tracefs_inodes list
> before alloc_inode() has initialized it. If inode_init_always() then
> fails, because security_inode_alloc() returned -ENOMEM, alloc_inode()
> calls ->destroy_inode() and then i_callback() directly, without waiting
> for an RCU grace period. The VFS assumes that nobody else can see the
> inode at this point.
> 
> But a remount with uid= or gid= walks tracefs_inodes under
> rcu_read_lock() and may still use the inode when it is freed:
> 
>   CPU 0                                 CPU 1 (remount uid=)
>   -----                                 --------------------
>   alloc_inode()
>     tracefs_alloc_inode()
>       list_add_rcu(&ti->list)
>                                         tracefs_apply_options()
>                                           rcu_read_lock()
>                                           // finds ti on the list
>     inode_init_always() // -ENOMEM
>     tracefs_destroy_inode()
>       list_del_rcu(&ti->list)
>     i_callback()
>       tracefs_free_inode()
>         kmem_cache_free(ti)
>                                           ti->flags &= ~...      // UAF
>                                           ti->vfs_inode.i_uid =  // UAF
> 
> tracefs_free_inode() used call_rcu() and covered this case too, until
> commit 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing
> freeing") removed it.
> 
> Add the inode to the list in tracefs_get_inode() instead, after
> new_inode() has succeeded. Initialize the list entry in
> tracefs_alloc_inode(), so that the list_del_rcu() in
> tracefs_destroy_inode() is safe for an inode that was never added.
> 
> Found by fault-injection testing and confirmed by code inspection. The
> KASAN report below is from a separate reproducer, which creates tracing
> instances while failslab makes allocations from lsm_inode_cache fail,
> and remounts tracefs with uid=0 in a loop:
> 
>   BUG: KASAN: slab-use-after-free in tracefs_apply_options.isra.0+0x51f/0x590
>   Read of size 8 at addr ffff88800a10eb70 by task tfsrace/129
>   Call Trace:
>    tracefs_apply_options.isra.0+0x51f/0x590
>    reconfigure_super+0x1ed/0xa40
>    path_mount+0x1822/0x1fc0
>    __x64_sys_mount+0x210/0x270
>   Freed by task 130:
>    kmem_cache_free+0x1d8/0x390
>    alloc_inode+0x13a/0x1f0
>    new_inode+0x18/0x180
>    tracefs_create_file+0x9b/0x6b0
>    trace_create_file+0x11/0x40
> 
> The reproducer uses a test module to widen the race. It delays the
> remount by 2 ms after it loaded the first list entry, and
> security_inode_alloc() by 1 ms. With this patch the same test gives no
> report. The ftrace selftests in 00basic, instances and event give the
> same results with and without the patch.
> 
> The patch, the reproducer and this changelog were written with AI
> assistance.
> 
> Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
> Cc: stable@vger.kernel.org

<Off topic>

I never understood why patches put the Cc stable after the fixes tag. I
always reverse this because I think it looks better that way. Is there
someplace in the Documentation directory that states doing it this way?
I don't see it, and I think this way looks really ugly.

Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>

Compared to:

Cc: stable@vger.kernel.org
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>

See how the second one is more aesthetically pleasing ;-)

</Off topic>

> Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> ---
>  fs/tracefs/inode.c | 17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
> index 5020365ca..29ee1da77 100644
> --- a/fs/tracefs/inode.c
> +++ b/fs/tracefs/inode.c
> @@ -40,15 +40,16 @@ static LIST_HEAD(tracefs_inodes);
>  static struct inode *tracefs_alloc_inode(struct super_block *sb)
>  {
>  	struct tracefs_inode *ti;
> -	unsigned long flags;
>  
>  	ti = alloc_inode_sb(sb, tracefs_inode_cachep, GFP_KERNEL);
>  	if (!ti)
>  		return NULL;
>  
> -	spin_lock_irqsave(&tracefs_inode_lock, flags);
> -	list_add_rcu(&ti->list, &tracefs_inodes);
> -	spin_unlock_irqrestore(&tracefs_inode_lock, flags);
> +	/*
> +	 * If alloc_inode() fails after this, it frees the inode without
> +	 * waiting for RCU readers. tracefs_get_inode() adds it to the list.
> +	 */


AI loves to add unnecessary comments. Please remove the above comment as
it's totally useless, and submit a v2.

Thanks,

-- Steve


> +	INIT_LIST_HEAD(&ti->list);
>  
>  	return &ti->vfs_inode;
>  }
> @@ -248,9 +249,17 @@ static const struct inode_operations tracefs_file_inode_operations = {
>  struct inode *tracefs_get_inode(struct super_block *sb)
>  {
>  	struct inode *inode = new_inode(sb);
> +	struct tracefs_inode *ti;
> +	unsigned long flags;
> +
>  	if (inode) {
>  		inode->i_ino = get_next_ino();
>  		simple_inode_init_ts(inode);
> +
> +		ti = get_tracefs(inode);
> +		spin_lock_irqsave(&tracefs_inode_lock, flags);
> +		list_add_rcu(&ti->list, &tracefs_inodes);
> +		spin_unlock_irqrestore(&tracefs_inode_lock, flags);
>  	}
>  	return inode;
>  }
> 
> base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a

