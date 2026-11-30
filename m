Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071114;
	b=nM/l2LUaw8qFCVCUL2mjXlfMn1rEaSladWM1j1gOFCfJ8cO/a/qTTqZpcGg8zox7pS7M
	 D87dwo51ZZXepXKFoPE+gTbgBz3SdNQjm+lpTT5ytwLuQkbJua3PznokAlX1LPmlzf8JP
	 LF3pLjrdztEPaEtYXdL2l1sOdAHW7qNRS5MVpo2KO69e70mP7my0h+vzfiY8fLW/ocwG1
	 csBo9MzwE8StuQ4Hjc1cYYBgexNoLgYC+8asJrQOt+ZFj59eVO0EY+xipwrUC7xDy4QWI
	 cttkr174uK99dKxpP8ARfHdXVP/3e/O/hvF3QPrO4a00Mc0w1uXg8j19Q1JgaQIUXfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071114;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Status:
	 X-Rspamd-Server:X-Stat-Signature:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=nRDKC3SPO5MjzQZYnMgQAqZAXWkBs3fEuZpq/ybIneg=;
	b=UC+o5glc1oKBhhis9Ys6eI5fB1tsXSV4U4eZwHwZwQ5bayXv7KIN96fa0F09t1IZLjsR
	 TvD+JM37HxZ7BahrUiBVr88A6PNEUFufInJ9hjW278LX/VQgB/tqVEC8df/yFKzOZGHUW
	 tGQ/F7bgLVOFlFholCXow1tt9l3wenwdJnztyf794LLEpm4w5bdsaWhLWhfyOoG5TAXXZ
	 +jKYfiOyF5DxmWzZ2hrzpBH/EYVTPiGZKvLCoA7r/1t3StmDmPCjQbKQLq2gZgF1+m3oE
	 gnmT/n1Pq/fFWv9zAj9rVFR/JvhzeTaJcde3p/Io5ZCWDH/O1M1JSD4aKLl8cGTE4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xrThrxgt;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22736606A31A;
	Mon, 30 Nov 2026 20:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22736606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=xrThrxgt
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 84F17160C27;
	Mon, 30 Nov 2026 20:38:32 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id C0D9017;
	Mon, 30 Nov 2026 20:38:30 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:38:29 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Manuel Ebner <manuelebnerli@mailbox.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Anubhav Shelat <ashelat@redhat.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracefs: fix kernel-doc
Message-ID: <20261130153829.6e0a6024@gandalf.local.home>
In-Reply-To: <20261130195627.1893730-1-manuelebnerli@mailbox.org>
References: <20261130195627.1893730-1-manuelebnerli@mailbox.org>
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
X-Rspamd-Queue-Id: C0D9017
X-Rspamd-Server: rspamout08
X-Stat-Signature: 9ma6r1isao7cc7fbuuebzpuszdf6atkj
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18SY4f3enS2PQEAiUNfNnVlyJuMv7SL2lA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nRDKC3SPO5MjzQZYnMgQAqZAXWkBs3fEuZpq/ybIneg=; b=xrThrxgtkxMnGNz0rUuXjJV32u6YSCmAApnp8G8Ky0Ml1ST0gJvLv5Aemd9tzD57WaDJazPnXsfHYyomQAyamHr+nlZCU8ysNeo21BzmfkRAKtzQ+6+5OPVM1dILMuRY7kzqqcWn7FAUgXZV2KoFIZ5qHuj9kbCSlugQjZpKTKE=
X-HE-Tag: 1796071110-722607
X-HE-Meta: U2FsdGVkX18dJ+V6CcL0P4zU4ScUrSL8Swq58kesVqMRlaVxq4gz6Ab79ImucupfQ4EvzILp4MjUrZcP0XT2He1M4LVp83r1G8K2znLUB3/7/4LI4irHPkm+mcThwAwRbqCFjFdbZIoStRcZlCuB3Y2flJe0k0Idx4AWqYAu4mN1DIek0+K0MLw5T2Q68WhJDYkuQziCNfBFDo3hxHm4h+nVdnQQ74ZQYtubD28yIGGJiE8EGZHRnKYRjgCN12sYhmOjtBMistHQFvx5ivNpElchTQi/VEMY1BWVzZXXJeTkgc9Z02RgMPRQRRWCjApq2L29jCw+a6eMVZ0z/uuMFrD3fiqL9aBpWyRlk/dgZOy8X7JZMYpi7KQRtb3dROIl2PiLtljScUcXOp2lt2dYgQ==

On Mon, 30 Nov 2026 20:56:26 +0100
Manuel Ebner <manuelebnerli@mailbox.org> wrote:

> Update function name, fixing:
>   ./scripts/kernel-doc --none fs/tracefs/event_inode.c
>   Warning: fs/tracefs/event_inode.c:667 expecting prototype for eventfs_root_lookup(). Prototype was for __eventfs_root_lookup() instead
> 
> Fixes: 42ecc8eec338 ("tracefs: Add read-only eventfs filesystem at /sys/kernel/events")
> CC: Anubhav Shelat <ashelat@redhat.com>
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> ---
>  fs/tracefs/event_inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/tracefs/event_inode.c b/fs/tracefs/event_inode.c
> index e57c962ca4..8c7f94420e 100644
> --- a/fs/tracefs/event_inode.c
> +++ b/fs/tracefs/event_inode.c
> @@ -651,7 +651,7 @@ lookup_file_dentry(struct dentry *dentry,
>  }
>  
>  /**
> - * eventfs_root_lookup - lookup routine to create file/dir
> + * __eventfs_root_lookup - lookup routine to create file/dir
>   * @dir: in which a lookup is being done
>   * @dentry: file/dir dentry
>   * @flags: Just passed to simple_lookup()

This is rather short sighted to what should be fixed. The bug is that we
added a another way to do updates. I'll write up a patch and give you
reported-by.

Thanks,

-- Steve
