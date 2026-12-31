Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718015;
	b=yaF2kUpEunQe2SrrWe3Uojn/b6lD8Cr31W7RajAycaJ+de3o7Ufu/OLO4oSqsAHExDmQ
	 cPcxk8EtvIhFehoT9Zr2z9Rkp4dnoKMQaSUDMNNW6VF+H+vsobSmpFEPXxDkhgJA7Tcez
	 wyAx0/AAPX3E1BBaAFuTqq51p2dKERMg/7kRejx0uqcfS3iuA5tYrnBZr9e5My7BmSpP2
	 JYwvpxmjMq0MKiKL37VrhSSzhu+pSpeb6KpqVCg9bjUX2lhmOMeOGHfjGVHxyiYiHZ+P3
	 b5j2NrWLpKKvm3VPWMwZacYfUIZ7cqc0J3RNz3Mvi6vFBDq9UjHjeuvv7XfESNwfqKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=S2L4oABrgwodbPMk0oNDij/kLLkJQWHljEZsr+a9/Ds=;
	b=puSfsCJIj7fjhJ8sZRTehaoLWGaDOO/16ihtmoWO62WKzDrb0awIgaNUEHB3377AECJP
	 5hkjQQ5NVgNA8iFarumPW/xgtC/JPsXCTZeccYNFBzNCeFtVg8gZ8Swxn2rx9GsWKj5Eh
	 Y/NmBKX+k3fMeIEvlrt36oE3ZbCZiG1IHVThcxg1qNAJb5F+P8MjX97QKUubL+OosuM5n
	 RyXLNAAowv4R3DkWuFDsDoVKwll58iDd7XuV4BA8s8i09IdoIQeL3tdmg0smkGnCwqDTo
	 k4v+NjLvSb6yKRPlxvlxMyeMS6m+qexXyk5ZuORjV1Hf9P0/4NCdfPHJObKtc55HGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="faoPdmf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F55606A31F;
	Thu, 31 Dec 2026 11:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faoPdmf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE011F000DA;
	Thu, 31 Dec 2026 11:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718015;
	bh=S2L4oABrgwodbPMk0oNDij/kLLkJQWHljEZsr+a9/Ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=faoPdmf/7k8iYpMlr5g7dU87+qM/VYNO4cP0na2bhZENk+KMfxjKor6YwuSNvq3PA
	 ZyC6A+GYdoiB3AaVj8XYkeUMw66m9GqnS+xPbBR7v87OqUK+VeCJG+lOhZZcO1NJtM
	 QUPQt2M8Nkcm/InDDlmu25dxoDzVOylLnkU8i7bwzJ+iZv1Sjn/os8Vx8DfT3XREAg
	 mecq3VsRTuFYCHIbOoVr0QAaHnzacwGmoldbiMcy7duGnY9h9OdWEqA8ICwoOPAeTE
	 grQPmJbMJ4xi5ZdWCmklwHYTja3HC7/WvX1/BMPX38487+qoZJg7nBABn/iZZrwODK
	 49EUEvEnK9IVg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 08/26] tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
Date: Thu, 31 Dec 2026 20:53:27 +0900
Message-ID: <undine-1798718007564098331-648df8276a30a584@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-293030@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org> <20261230150245.82233-9-mhiramat@kernel.org> <sashiko-outbox-293030@kernel.org>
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

On Wed, 30 Dec 2026 15:52:02 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] tracing/fprobe: tracepoint_user_find_get() drops ip on tpoint
>   mismatch
> --
> 
> commit a07dfe41475f010eaeab87bdebcfc96446f5ea0b
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup
> 
> This commit inserts tracepoint_user entries on tracepoint_user_list before
> calling find_tracepoint(), skips coming modules during lookup, and binds
> remaining unregistered tprobes on MODULE_STATE_LIVE notifications.
> 
> > diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
> > index 35915fdb2a5c6..61c1d568539e0 100644
> > --- a/kernel/trace/trace_fprobe.c
> > +++ b/kernel/trace/trace_fprobe.c
> [ ... ]
> > @@ -124,37 +127,66 @@ static struct tracepoint_user *__tracepoint_user_init(const char *name, struct t
> [ ... ]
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
> > +		if (!ret && tuser->tpoint == tpoint)
> > +			*pip = tracepoint_user_ip(tuser);
> > +		mutex_unlock(&tracepoint_user_mutex);
> > +		if (ret) {
> > +			tracepoint_user_put(tuser);
> > +			return ERR_PTR(ret);
> > +		}
> > +		if (*pip)
> > +			*pmod = no_free_ptr(mod);
> > +	}
> >  
> >  	return tuser;
> >  }
> 
> [Severity: Medium]
> Can this leave a newly enabled tprobe permanently unregistered when
> tuser->tpoint is already bound to a different live tracepoint than the
> first name match returned by find_tracepoint()?
> 
> When tuser->tpoint != tpoint, *pip stays 0 and tracepoint_user_find_get()
> still returns tuser.  __register_tracepoint_fprobe() then skips
> register_fprobe_ips() and reports success, expecting a future
> MODULE_STATE_LIVE callback that will not arrive for an already-live module.
> 
> For example, if modules A and B define the same tracepoint name: load B
> and enable a tprobe, load A, then unload and reload B so B sits after A on
> tracepoint_module_list and rebinds tuser->tpoint.  Enabling a second
> tprobe matches A first in find_tracepoint() and never registers its fprobe.

Hmm, good point. However, support for tracepoints with the same name is
outside the scope of this patch. If a newly loaded module adds the same
name tracepoint, tprobe should use that tracepoint.

Anyway, both this function and the __tprobe_event_module_cb() are protected
by event_mutex. So the tracepoint_user update is blocked during this
function. The same-name multiple tracepoint support is in my TODO list.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
