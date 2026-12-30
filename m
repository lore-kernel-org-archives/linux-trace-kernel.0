Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639238;
	b=dx/6XLyWfUAh9IofD5jU95rt4dVvRVCpse6hvdClWpF/Qygf50YcS/fYO3xJy8+JjDRw
	 AZiruz+PYNeRV2i+fmwIBDIt1QozZRfvYNSyAOLm9buc8oS1llyGQrFsidWraQPHb5IJ7
	 s9GYLGIYmf9bbZMjfF+Zw3VvcPj6U3+0W6a+GzSMYFDIkZSfP2dc5/AQUWQW9mdbok4RY
	 EEHecsBFmmnI1zJouAlqWDcJaUIDO1ZTQjTWlW5ub/ujZLQfFtBgnmdCdaafKixpAWs2O
	 +rtqQAtTp/ifolei2nOY1iScC8ie/445aP3U21pq06xLH0O8fqUwBvqYoJPi3kAc7Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CbxZheT8AwYll5V0EkMx+X5sanHjIDvNmvvla/vFkrg=;
	b=oQu50voeYrunN1luzDlESOQOg2lHUvhHGkBFkuDbsgFccGKSiPnB45+tZ4FlD0rxVTm5
	 Ove4VH0bO0G92uGFNfgliJ/nm84ukyo6VR6gn2JpaPYywH9PATeyRCz3WxERfRuGVLgPk
	 6RyCf7ajCIE0sTrC4eojkEgm3UQLhegPd/OyFCss3DJv9pD+68Qv5s7EYYOKkP8jPnjGy
	 kXFQ8sfNpqxG2FtdTqnQnCO9Uf3d2/LuByeV4FQQIiJWutW/d7v8Tc04rM5CXxRQJ2R2Y
	 HNqIOuNbF3X8mS6FNU5sauH3tIKwUE5raPPEoafGJy+7r1bkq40SzX0r4LOH9YGBPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5xkgoK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE31606A31F;
	Wed, 30 Dec 2026 14:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5xkgoK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750711F000D9;
	Wed, 30 Dec 2026 14:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798639238;
	bh=CbxZheT8AwYll5V0EkMx+X5sanHjIDvNmvvla/vFkrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5xkgoK9dTe+6ZWThDmY1+XyXrs9dw0e1yP+KYqYD4XetHjb6LCmr/nLjiyNxwYvV
	 T7Aid3M46k4gFDMCG+T1udZ549T1J1xeOqwqYSJ8ILg98hFLmSt/6rWJNox5E5tJS0
	 FbAeuiZdHZlezF+mSm90ejNafMQOtlBgMYQ9wZJcx4CU5fqMdLGd8bMvsvgNuMtns3
	 kwC/JnI0YvLyR+sL5I5gtfnSHiT3KfAo91vBtL8MnOj0O6O+p7Uzz6PirEMzzIUdVR
	 SqHQcfch8PBp6yZNhuigWUwRjKHrEZxUz9IJubuGE2eYZTqQ02nSdTbW2B4DctgenA
	 LCbXRVrWlTVSg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 14/26] fprobe: Use default rhashtable hash and cmp functions
Date: Wed, 30 Dec 2026 23:00:36 +0900
Message-ID: <undine-1798639236011027858-5b740fb9411c80b1@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291902@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-15-mhiramat@kernel.org> <sashiko-outbox-291902@kernel.org>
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

On Tue, 29 Dec 2026 17:12:09 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] fprobe: dropping obj_cmpfn makes rhltable_lookup() call
>   out-of-line memcmp()
> --
> 
> commit 96761bd62aef8e6311de3c238462fbafe745d2ee
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> fprobe: Use default rhashtable hash and cmp functions
> 
> This commit removes the custom hash and comparison callbacks from
> fprobe_rht_params so rhashtable uses its default seeded hash and key
> comparison, and drops the unused FPROBE_IP_HASH_BITS and
> FPROBE_IP_TABLE_SIZE macros.
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 9ff666255f915..016d3afe3520e 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> 
> [ ... ]
> 
> > @@ -52,34 +49,10 @@ DEFINE_LOCK_GUARD_0(rcu_sched_notrace,
> >  		    rcu_read_lock_sched_notrace(),
> >  		    rcu_read_unlock_sched_notrace())
> >  
> > -static u32 fprobe_node_hashfn(const void *data, u32 len, u32 seed)
> > -{
> > -	return hash_ptr(*(unsigned long **)data, 32);
> > -}
> > -
> > -static int fprobe_node_cmp(struct rhashtable_compare_arg *arg,
> > -			   const void *ptr)
> > -{
> > -	unsigned long key = *(unsigned long *)arg->key;
> > -	const struct fprobe_hlist_node *n = ptr;
> > -
> > -	return n->addr != key;
> > -}
> > -
> > -static u32 fprobe_node_obj_hashfn(const void *data, u32 len, u32 seed)
> > -{
> > -	const struct fprobe_hlist_node *n = data;
> > -
> > -	return hash_ptr((void *)n->addr, 32);
> > -}
> > -
> >  static const struct rhashtable_params fprobe_rht_params = {
> >  	.head_offset		= offsetof(struct fprobe_hlist_node, hlist),
> >  	.key_offset		= offsetof(struct fprobe_hlist_node, addr),
> >  	.key_len		= sizeof_field(struct fprobe_hlist_node, addr),
> > -	.hashfn			= fprobe_node_hashfn,
> > -	.obj_hashfn		= fprobe_node_obj_hashfn,
> > -	.obj_cmpfn		= fprobe_node_cmp,
> >  	.automatic_shrinking	= true,
> >  };
> 
> [Severity: Medium]
> Can dropping obj_cmpfn cause rhltable_lookup() in fprobe_ftrace_entry() and
> fprobe_fgraph_entry() to call out-of-line memcmp()?
> 
> Without obj_cmpfn, rhashtable_compare() falls back to memcmp().  Under
> CONFIG_KASAN and CONFIG_FORTIFY_SOURCE, fortify-string.h routes memcmp() to
> extern __underlying_memcmp() (__RENAME(memcmp)), forcing an out-of-line call
> to lib/string.c:memcmp() in these NOKPROBE_SYMBOL hot-path callbacks.

Ah, yeah, memcmp() is not protected. OK, let's keep fprobe_node_cmp().

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
