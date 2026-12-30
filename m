Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645922;
	b=kd/RZqIGdnzyvAhThK7WVGXTnFgDVrxLv/hFyB+Ur9GUhqLcZ0g9CBtOb3OCu18gV3vR
	 RaUO9RnbVkrwXUgshD3lars9mmGNH5KyeNGcb4gVhhuxGGK4FuRbM6cqckokvd1cx91nT
	 XTl+cbt9yd5Ikm3OBsQN9rNR4Hn9dktbnViXRltq6InEbCn+56YP7DfUadrM2qah3bQ1D
	 015qa2aFwVupI9h6JZyySQzAUXUYCvsFuneOLNyqkfHUCUzDKqb4eQXKRhrYICYVry7Ls
	 b+EvQzhCZxOdA6w5gH6t+UwHUu4hXJAI6XpvpvflBRy/43pXyE6Hzi40PVPWnEdVGHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tZqXh7EeTxImkgMquS3jKenqFpLERLmsacoafs1SDLA=;
	b=DtZPk/qzeTfMx+loDlOHzlPKCulPtD9qEO49p7NKEij97w0963OlSoTq8m57fujFrRzS
	 db0GJ7zUPxLUtGAYFALSAJ7mlFZtiPXejHPrRe+MO2r+175C3odA+dPo49jB5bEGto5T5
	 e5QhN/v55El4E9xoEn7wqeiNSCCSfFDVRoFEzMOsoN4ZRU6pjcxQiJGs5qn0i5ScTinNG
	 /Y9tW1IuY1sb+w0hqQJ9pmjrXnFJjLxdNMB7RuijQNcrMBI/GuZlAit9Popbmy5Bsjvid
	 GY1y9OvPyUrG9vMeo76JDwpHw1FKkZRMNUHCaeCTwtJcQY4xnUtJLtHcz2vRD1AAsfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdPDhLqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFAE606A684;
	Wed, 30 Dec 2026 15:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdPDhLqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EAF71F000DD;
	Wed, 30 Dec 2026 15:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645922;
	bh=tZqXh7EeTxImkgMquS3jKenqFpLERLmsacoafs1SDLA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EdPDhLqSFbZa7LUUatNDhVLTPP/Ogn6AXGhrzYM4kyOVBPcUjmk+O7D2aUtx8maFU
	 Iyp3QCHiqJW7X1Pbnq+PvpD0IAkCZJ9B81glNkuYA/xqh9mAgz82zPEUf/N/x04CIf
	 kg0c5YnzY9RIkzq/+KPewms0Dhp3P7g21RH2vaeVX3Wg4oj285JKcDLY5xeL0J+UIO
	 WFDDY0e9KDf0JEVD42zR1m+7JJPCekjwEWdyBrWUHigp52iCHjHDQiftMaIpM81CuL
	 hf96/7ClZMeKGwV6wFFdtxm3C3c2+GCwG6q8u+WQbskFMlKjyrw0j9ahYzgqq9ln8Z
	 ijLF19uSyMdTw==
Message-ID: <sashiko-outbox-293030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/26] tracing/fprobe: Fix module COMING/LIVE races
 in tracepoint_user lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230150245.82233-9-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
 <20261230150245.82233-9-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 15:52:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing/fprobe: tracepoint_user_find_get() drops ip on tpoint
  mismatch
--

commit a07dfe41475f010eaeab87bdebcfc96446f5ea0b
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing/fprobe: Fix module COMING/LIVE races in tracepoint_user lookup

This commit inserts tracepoint_user entries on tracepoint_user_list before
calling find_tracepoint(), skips coming modules during lookup, and binds
remaining unregistered tprobes on MODULE_STATE_LIVE notifications.

> diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
> index 35915fdb2a5c6..61c1d568539e0 100644
> --- a/kernel/trace/trace_fprobe.c
> +++ b/kernel/trace/trace_fprobe.c
[ ... ]
> @@ -124,37 +127,66 @@ static struct tracepoint_user *__tracepoint_user_in=
it(const char *name, struct t
[ ... ]
> +found:
> +	/*
> +	 * Search outside tracepoint_user_mutex to preserve lock order:
> +	 * tracepoint_module_list_mutex -> tracepoint_user_mutex.
> +	 * Coming modules are skipped here and bound on MODULE_STATE_LIVE.
> +	 */
> +	tpoint =3D find_tracepoint(name, &mod);
> +	if (tpoint) {
> +		ret =3D 0;
> +		mutex_lock(&tracepoint_user_mutex);
> +		if (!tuser->tpoint)
> +			ret =3D tracepoint_user_register_again(tuser, tpoint);
> +		if (!ret && tuser->tpoint =3D=3D tpoint)
> +			*pip =3D tracepoint_user_ip(tuser);
> +		mutex_unlock(&tracepoint_user_mutex);
> +		if (ret) {
> +			tracepoint_user_put(tuser);
> +			return ERR_PTR(ret);
> +		}
> +		if (*pip)
> +			*pmod =3D no_free_ptr(mod);
> +	}
> =20
>  	return tuser;
>  }

[Severity: Medium]
Can this leave a newly enabled tprobe permanently unregistered when
tuser->tpoint is already bound to a different live tracepoint than the
first name match returned by find_tracepoint()?

When tuser->tpoint !=3D tpoint, *pip stays 0 and tracepoint_user_find_get()
still returns tuser.  __register_tracepoint_fprobe() then skips
register_fprobe_ips() and reports success, expecting a future
MODULE_STATE_LIVE callback that will not arrive for an already-live module.

For example, if modules A and B define the same tracepoint name: load B
and enable a tprobe, load A, then unload and reload B so B sits after A on
tracepoint_module_list and rebinds tuser->tpoint.  Enabling a second
tprobe matches A first in find_tracepoint() and never registers its fprobe.

When tuser->tpoint is already non-NULL, could tracepoint_user_find_get()
match and pin the module owning tuser->tpoint instead of stopping at the
first name match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150245.8223=
3-1-mhiramat@kernel.org?part=3D8
