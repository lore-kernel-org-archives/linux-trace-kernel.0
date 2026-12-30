Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636848;
	b=KxCH13txmqAf8ICSg447p5yRUOxxeblGNe78BLQ/CgYepGzO90D+ebtygjcGRQAdINQU
	 tvKr8gG8jGgj6xX6j0nPwWvn+2SZeIsBDOe15/zumvbYBXmBNbpVkqkm7WDWTeRYWcYD6
	 3vqjKP2MDcUoTII8+JOU4T6RSmjKc7alc26nJ0psjS/pHoMtczzqzvDT122r7I3flQgL7
	 hoqMGB0UVCLsH4ZgX/BU68fWYr3LhHI2cZXl+UQRdUY+H8+Oez2uMQGuw6KzV3/QHKpxX
	 ANkezu7JI0lWDUu8etzh1IsU7KIKEl/6V2CAOlk4zZpRLSo60JVUH56UIgRPt2HTaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C0an7N9MRA4c3IFfJE30CAy9PGzkhsjQbGfYx/FEiQo=;
	b=MZXYK2Dni1DfWqxK6VYqMkSCm06xdF4pxL8Q8h2ixzupcj8jr/Y+Fjr1tAHrHmk8qruX
	 PIuZcYSZAgPIYQ47J16cZTzDzlE5QWoEQoBhucmzCj/6nBGbLCwS6eQSy4uq6FDmKpsaf
	 Dysrf6mJk04ilFmvAH5kBIhGI7wZM2qVGaUzZpYK2BbB+8RjdEkCzqtqacFD5+jYsHbnV
	 JolFnXrlzxwl34h1nwuL76buZQs2/htJ353mzyNMRgfJke6jrUAhL2Z6Q/gjQUDprImcc
	 ZmtDAq2o5zStWFfDMJWYWSuTna+3E6qtGSR0/nl1w2Jc3uI03oTFTBJRO4QawBGQ9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BLq4F/sr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D3F606A31F;
	Wed, 30 Dec 2026 13:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLq4F/sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7BC1F000D9;
	Wed, 30 Dec 2026 13:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636847;
	bh=C0an7N9MRA4c3IFfJE30CAy9PGzkhsjQbGfYx/FEiQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BLq4F/srJLTMwHM3B5DOFvhc/9gjbvIz7XtQSaIvlibtRk+RjsMBuAaelx7kAM3dA
	 BPgNIBOpQUalIJOZrbEhaseunm/kL1AMXHrreyfZcD2iz0ahOtiVu7SzrFjZciKfHS
	 K1GVH/md9lwKZgw7vfVN+yQA6rnYzbiLozkULBHsdOPpB0EnUgVARxSpESzCSpYoJP
	 IhJLJOdw43VxAg6/m05GAJxpzahg/QULdel3Z0kJ8HN2mPsD37mi/E5p+FyBkBAihg
	 in5RequtMYMOP7q7Hmrq00HTErVIoljcyRB8sJ1h3BGKje498pC94ZuOF8Lo22gQw/
	 Rpu5w/GLlUtsw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH 08/26] tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
Date: Wed, 30 Dec 2026 22:20:45 +0900
Message-ID: <undine-1798636845240740084-d2def3026ddc21be@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-291898@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org> <20261229155540.78182-9-mhiramat@kernel.org> <sashiko-outbox-291898@kernel.org>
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

On Tue, 29 Dec 2026 17:10:53 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] tracing/fprobe: full tracepoint rescan on every
>   MODULE_STATE_LIVE event
> - [Low] tracing/fprobe: tracepoint_user_find_get() can return unpinned
>   module IP
> --
> 
> commit 97726ae27fa28d1bd4ab58fde05ac0957b1b27ed
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
> 
> This commit inserts or looks up tracepoint_user under tracepoint_user_mutex
> before searching modules, skips coming modules in find_tracepoint(), and
> binds remaining unregistered tprobes on MODULE_STATE_LIVE.
> 
> > diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
> > index 35915fdb2a5c6..51a6748bdb3b0 100644
> > --- a/kernel/trace/trace_fprobe.c
> > +++ b/kernel/trace/trace_fprobe.c
> 
> [ ... ]
> 
> > +found:
> > +	/*
> > +	 * Search outside tracepoint_user_mutex to preserve lock order:
> > +	 * tracepoint_module_list_mutex -> tracepoint_user_mutex.
> > +	 * Coming modules are skipped here and bound on MODULE_STATE_LIVE.
> > +	 */
> > +	tpoint = find_tracepoint(name, &mod);
> > +	if (tpoint) {
> > +		ret = 0;
> > +		mutex_lock(&tracepoint_user_mutex);
> > +		if (!tuser->tpoint)
> > +			ret = tracepoint_user_register_again(tuser, tpoint);
> > +		if (!ret)
> > +			*pip = tracepoint_user_ip(tuser);
> > +		mutex_unlock(&tracepoint_user_mutex);
> > +		if (ret) {
> > +			tracepoint_user_put(tuser);
> > +			return ERR_PTR(ret);
> > +		}
> > +	}
> >  
> > +	*pmod = no_free_ptr(mod);
> >  	return tuser;
> >  }
> 
> [Severity: Low]
> Can tracepoint_user_find_get() return an unpinned module IP in *pip here
> when tuser->tpoint was already bound to a different module than tpoint?
> 
> Non-exported tracepoint names are not globally unique across modules or
> between built-in code and modules.  If a coming module M1 binds
> tuser->tpoint while tracepoint_user_mutex is dropped, find_tracepoint()
> skips M1 and can return a same-named tracepoint from built-in code or a
> live module M2:
> 
> CPU0 (enable tprobe)              CPU1 (load module M1)
> tracepoint_user_find_get()
>   insert tuser, unlock mutex
>                                   __tracepoint_probe_module_cb(COMING)
>                                     tuser->tpoint = M1's tp
>   find_tracepoint() -> M2's tp
>     pins M2 in mod
>   lock(&tracepoint_user_mutex)
>   *pip = tracepoint_user_ip(tuser)  <-- M1's unpinned IP, mod == M2
> 
> __register_tracepoint_fprobe() then registers tf->fp on M1's unpinned
> probestub while holding a reference to M2 (or NULL), breaking the
> live-and-pinned IP guarantee and allowing M1 to unload with tf->fp still
> registered if another colliding module rebinds tuser->tpoint before
> __tprobe_event_module_cb(MODULE_STATE_GOING) runs.
> 
> Checking tuser->tpoint == tpoint under tracepoint_user_mutex before setting
> *pip and transferring mod to *pmod would keep the IP and module pin in sync.

OK, as you suggested, check tuser->tpoint == tpoint and set *pip under
tracepoint_user_mutex.

> 
> [ ... ]
> 
> > @@ -1121,6 +1135,24 @@ static struct notifier_block tracepoint_module_nb = {
> >  	.notifier_call = __tracepoint_probe_module_cb,
> >  };
> >  
> > +static unsigned long tprobe_bind_live_module(struct tracepoint_user *tuser,
> > +					     struct module *mod)
> > +{
> > +	struct module *pin_mod __free(module_put) = NULL;
> > +	struct tracepoint *tpoint;
> > +	unsigned long ip = 0;
> > +
> > +	tpoint = find_tracepoint(tuser->name, &pin_mod);
> > +	if (tpoint && pin_mod == mod) {
> > +		mutex_lock(&tracepoint_user_mutex);
> > +		if (!tuser->tpoint)
> > +			WARN_ON_ONCE(tracepoint_user_register_again(tuser, tpoint));
> > +		ip = tracepoint_user_ip(tuser);
> > +		mutex_unlock(&tracepoint_user_mutex);
> > +	}
> > +	return ip;
> > +}
> > +
> >  /* module callback for tprobe events */
> >  static int __tprobe_event_module_cb(struct notifier_block *self,
> >  				     unsigned long val, void *data)
> > @@ -1129,7 +1161,8 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
> >  	struct dyn_event *pos;
> >  	struct module *mod = data;
> >  
> > -	if (val != MODULE_STATE_GOING && val != MODULE_STATE_COMING)
> > +	if (val != MODULE_STATE_GOING && val != MODULE_STATE_COMING &&
> > +	    val != MODULE_STATE_LIVE)
> >  		return NOTIFY_DONE;
> >  
> >  	mutex_lock(&event_mutex);
> > @@ -1149,6 +1182,13 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
> >  		    !trace_fprobe_is_registered(tf) &&
> >  		    within_module(ip, mod)) {
> >  			WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
> > +		} else if (val == MODULE_STATE_LIVE &&
> > +			   !trace_fprobe_is_registered(tf)) {
> > +			/* Bind tusers added while this module was still coming. */
> > +			if (!ip)
> > +				ip = tprobe_bind_live_module(tf->tuser, mod);
> > +			if (within_module(ip, mod))
> > +				WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
> >  		} else if (val == MODULE_STATE_GOING &&
> >  			   /*
> >  			    * tracepoint_user_within_module() does not work here because
> 
> [Severity: Medium]
> Does tprobe_bind_live_module() rescan all built-in and module tracepoints
> on every MODULE_STATE_LIVE notification when deferred tprobes are pending

Right. Hm, I reused find_tracepoint() but tprobe_bind_live_module() already
knows which module it should focus on. OK, let me update it.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
