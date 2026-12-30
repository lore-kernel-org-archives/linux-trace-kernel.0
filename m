Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635213;
	b=Ba7VSg834yTrEpvlxxn5TzBofPc2LtVbE5ciFIDR9zYvKa10VRwVkWvEsi3cup7NocaZ
	 1Z/ULLpNSqres7ha8ye5wAMdd/Uc6EFdJRZUwhtC0dcWoewSrWs83U4KL0suIz4nSgIbD
	 l8lTln2GpFYnGs4TXii2uL1q+IrmtZQWKuNUDUnRSDgr0IIerLiMJpTMKBwa8CquVRih5
	 7SOKD5CeE97pmHV0MjxCNrAhvz6ycW9L1VIJeeFBcf7GuM+olRSJUAzLRl7NS5mVqv9wp
	 oOgxcKNdbBk6kx80btvw94LS5ucxxlPfQM6K5PbZnZ+nd6BCsMz3kgYqppP1A0AJT4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9LksXGABTyWwfrCuoh746Tv+jKqNH6hzsX9UTW1c3sA=;
	b=wi8k6CcThQdEfVYrlPdJwx22rbWi7dyIN3ty/bY7YWR4Gt2l1/XPW0DGkkzRoqcDrzep
	 HwyP1rIJlPiwLjq6dB8zPOjnWxBtgu37XmBI2fOhW5IJlavUN0pPBq/7IxuWCuA/yMGHT
	 mSK9IrxWrvmw1DcLPbRn1vZ98/2YMj25s1RQ/awIi3I4Y1mw0dPCi7ZFA37A6sFswCV6T
	 hUs3cA+DeLXKBg97Sg+vyjrlW2r26H3KSmLzYU6SGWSEKIrEwPQJxTaOxTEWrKNxbFBRw
	 nCVyerDH+biaIyTIDgWQ7MyIX2/9CiW7iBsPUHH0qBCx+g3mj+/ZjFZTrpWi+SwJxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBW6IX9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14578606A682;
	Wed, 30 Dec 2026 12:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBW6IX9D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47E21F000D9;
	Wed, 30 Dec 2026 12:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798635212;
	bh=9LksXGABTyWwfrCuoh746Tv+jKqNH6hzsX9UTW1c3sA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WBW6IX9DsVFbarvoYd/z/WyT0AS88xS+qEnU8m3L0+GFNsAaWGR/6NOdBc5UrFMdD
	 +SpQLKVCg4yz/fMJL5tvrL4LbDlI89fHTSNr0/dfeoFzxRmNk/QezWpMYq0sY56E2B
	 6tWY/WRVPWopi3eI4+k8RW2R6ERaSTBbGNxFrRpwPYZcKNIKS1Bnim/hMZYd+uFGbF
	 bPIjFGz5lyBX5aQ+bYt0IvLhfzruWKilVyp1nzjqZwA1SI1GePIjrIsPDvkzXvqf/Y
	 8RqOTTIbnPhCV+jEn1dDg8MnBKkza8P6p+rfXmzZN8oYy6HBa7ShczzrRF6hVKBX9c
	 C1il16IcFf5WA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 03/26] fprobe: Separate ftrace and fgraph IP lists on module unload
Date: Wed, 30 Dec 2026 21:53:29 +0900
Message-ID: <undine-1798635209794003125-a9c79867ecaaa9db@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291878@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-4-mhiramat@kernel.org> <sashiko-outbox-291878@kernel.org>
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

On Tue, 29 Dec 2026 17:06:01 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] fprobe: split __free(kfree) declaration and init in
>   fprobe_module_callback()
> --
> 
> commit 23579030a3be1b340e55c2276cfbf11f6c839d79
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> fprobe: Separate ftrace and fgraph IP lists on module unload
> 
> This commit splits module-unload IP tracking in fprobe_module_callback() into
> separate ftrace and fgraph lists and removes each ops's IPs separately so an
> IP belonging to only one ops does not abort filter updates on the other.
> 
> > diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> > index 5d7ca66021fc2..3acd33e8f9e8b 100644
> > --- a/kernel/trace/fprobe.c
> > +++ b/kernel/trace/fprobe.c
> 
> [ ... ]
> 
> > @@ -745,7 +739,9 @@ static int fprobe_remove_node_in_module(struct module *mod, struct fprobe_hlist_
> >  static int fprobe_module_callback(struct notifier_block *nb,
> >  				  unsigned long val, void *data)
> >  {
> > -	struct fprobe_addr_list alist = {.size = FPROBE_IPS_BATCH_INIT};
> > +	struct fprobe_addr_list ftrace_alist = {.size = FPROBE_IPS_BATCH_INIT};
> > +	struct fprobe_addr_list fgraph_alist = {.size = FPROBE_IPS_BATCH_INIT};
> > +	unsigned long *addrs __free(kfree) = NULL;
> >  	struct fprobe_hlist_node *node;
> >  	struct rhashtable_iter iter;
> >  	struct module *mod = data;
> > @@ -754,26 +750,33 @@ static int fprobe_module_callback(struct notifier_block *nb,
> >  	if (val != MODULE_STATE_GOING)
> >  		return NOTIFY_DONE;
> >  
> > -	alist.addrs = kzalloc_objs(*alist.addrs, alist.size);
> > +	addrs = kzalloc_objs(*addrs, FPROBE_IPS_BATCH_INIT * 2);
> 
> [Severity: Low]
> Can addrs be defined and initialized in a single statement right after the
> MODULE_STATE_GOING check instead of declaring it as NULL at the top of
> fprobe_module_callback()?
> 
> This isn't a bug, but the cleanup.h convention is to define and initialize
> __free() variables together when doing so gives the right scope.  Moving the
> declaration to the kzalloc_objs() call after the early return also avoids
> running the __free(kfree) cleanup on non-MODULE_STATE_GOING notifications.

Yeah, but usually (and in this file) I write definitions of local variables
at the beginning of a function. So I will keep it as it is.

Thanks,

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261229155540.78182-1-mhiramat@kernel.org?part=3
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
