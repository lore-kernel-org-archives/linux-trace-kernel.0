Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645629;
	b=pP6CJVYAVO2OmhGrIp6yOfY85IdlikTz/qTjHsRbryUgbFh7KgfJr9t3ntTedmeJ+voU
	 q0QcizN8ZHDYTIcVPSgLSO2BBwqo5Jwd0dGviMe/jnqJmKFuvjzu4TGKbr5FpBK2CHcq5
	 t5y36CSW7Cu6pV3KGAoiW6e7XAsUYLnyVordrSt4RP0jHF+i992PmtJiWhnSuVSpZ4BBC
	 t1e2zbzp22St4qh2/+xn3bYMgnfWt2JU/TeqwartVD+MJ9Du216cWW7hBV7MR3WmzPcBO
	 jqWXq9FYmpZAPF3vIeR2KjaRPYMAcj6X6cLJEP4zDNjX74K/YyXFDaiM94pE0oHXcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p7UnaI2BcYQngQPfpLpvoJ3rP1nmOWQvtPTRjkFYPNQ=;
	b=trsE/l5fQn5CW4tTL0Jmd/mI5K0Xvw7KsePE2pvtVIMJrcUk1hLyRLEansg1MU7HPfEa
	 ITwl1DBscNc/lmg/0Cqjw/pCI5aoPF8BKVtU3gAmQJopKxCTtfXMez5PCRQEPbZhI60so
	 hDF7YabF6L+dYgpl16YyBgMLIzmxX2XgsCwfFEK1cs3UsseAPXNsHmR4OmxnHSzljAJK3
	 k7ej7Kegip6jLvqdsknh2lEr0QUrloI30QaZcS9/8Y8ht9h6ti/8z3QyrFE2cOR590HX9
	 gbY8XPeOdfZPxuSklJIxkmp+sB14kpJ8hnacGW61WNBiNwBzvHLYoegGFZ/jXlLa4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLiJknW6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C47D606A683;
	Wed, 30 Dec 2026 15:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLiJknW6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F348A1F000DA;
	Wed, 30 Dec 2026 15:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645629;
	bh=p7UnaI2BcYQngQPfpLpvoJ3rP1nmOWQvtPTRjkFYPNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KLiJknW61/b2xOtokX1LOXEyT+KsleoEa5uPJCxgQVpLCX8tmh7kdteVeuflXa/mr
	 KAOaXbdpDeQFP/vHn5eVippkceZfxPI7s00VoCuYdP7oQMEz8LhOpM2vLJBhvfXobT
	 QFpO2u+d8s5UqGB2GEbpCYTPrX371WYfLTniuMA9yPYiMwJOd2hTrkc5MqE6odAka/
	 +qiAfeumKx3xcmVzBlkZxz0BRwnf8gQM6RpVU0jmgkEQjuyjdVS2amVRXRNgNwtA5A
	 hPYkKqK7HLpI0CDSKoi6rnZxW12xYki4rB8mICWaPoFwlOAVJyJJD5cEnmMgmjJ7as
	 5YopXmhp/WjZA==
Message-ID: <sashiko-outbox-293008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/26] fprobe: Separate ftrace and fgraph IP lists on
 module unload
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230150245.82233-4-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
 <20261230150245.82233-4-mhiramat@kernel.org>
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
Date: Wed, 30 Dec 2026 15:47:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: define __free(kfree) addrs at allocation in
  fprobe_module_callback()
--

commit 9fa7cb382aca08065571612a93586f50a0836f92
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Separate ftrace and fgraph IP lists on module unload

This commit tracks ftrace and fgraph module IPs in separate lists in
fprobe_module_callback() and removes each list from its corresponding
ftrace_ops filter hash separately.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 5d7ca66021fc2..3acd33e8f9e8b 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -745,7 +739,9 @@ static int fprobe_remove_node_in_module(struct module=
 *mod, struct fprobe_hlist_
>  static int fprobe_module_callback(struct notifier_block *nb,
>  				  unsigned long val, void *data)
>  {
> -	struct fprobe_addr_list alist =3D {.size =3D FPROBE_IPS_BATCH_INIT};
> +	struct fprobe_addr_list ftrace_alist =3D {.size =3D FPROBE_IPS_BATCH_IN=
IT};
> +	struct fprobe_addr_list fgraph_alist =3D {.size =3D FPROBE_IPS_BATCH_IN=
IT};
> +	unsigned long *addrs __free(kfree) =3D NULL;
>  	struct fprobe_hlist_node *node;
>  	struct rhashtable_iter iter;
>  	struct module *mod =3D data;
> @@ -754,26 +750,33 @@ static int fprobe_module_callback(struct notifier_b=
lock *nb,
>  	if (val !=3D MODULE_STATE_GOING)
>  		return NOTIFY_DONE;
> =20
> -	alist.addrs =3D kzalloc_objs(*alist.addrs, alist.size);
> +	addrs =3D kzalloc_objs(*addrs, FPROBE_IPS_BATCH_INIT * 2);

[Severity: Low]
This isn't a bug, but per the Cleanup API conventions, __free() variables
should be defined and initialized in a single statement rather than declared
as "=3D NULL" at the top of the function and assigned later.

Defining addrs with __free(kfree) right at the kzalloc_objs() call after the
MODULE_STATE_GOING check gives it the same scope and avoids running the
cleanup on early returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150245.8223=
3-1-mhiramat@kernel.org?part=3D3
