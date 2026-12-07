Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682363;
	b=MgjRYTDhRteCJkJquE1njOEs56VWXD24+4fAEJdwvxtoGdqt/rcAHTTuFLiVKi72FU6w
	 ziY9ZwzhGmwmBvPUBadUlikq7rKsN0y0xpSz8YWL+rDuvIvy69aWoGq31hM2Mtiv+ZjjD
	 vUGF0TJ2BZErcbVGPxVGefW9Bzg+6upjRlvNQdaBhhamAFfyXxTz9vFOJnClkeekRfJzS
	 en5FhQmQsIVrrRo4Yy2ZfD4NTb53cyxHMe0DTxBTTNQo9Gvo5MMTWg7ycaf2LterxoXo7
	 Sci/xnwNkMtc3TMq2tS9T/7+ex8utDo8NOumbH4Z+a01gviPjS+YZzPwIPHNBtUVYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K2/6ShlEPU6jky+v9CZtC+v52VvXHdUvSuCHZaXbMlQ=;
	b=wBNSxfQlTxcQUJ2JsgP0UTShmXYLQmYBl2G6v5JGLV3AMf0LIwXXJRilRYB90R2/heVm
	 pah9jHVk1YV0bhLbOD/stzfSTqm59ZQhTn+vLLwZ+GVjjHMH+E/CeUJSyJa26z9RY1Ouh
	 SUzu5K0fAN5IQzyQxhVK8b3agXVb0DmCp8YEforACgcrb4w/zgm0jtJ1+3r7uNpoJKDEz
	 wJ3etpdpecRy0hXp0vywX/Ec3FWMMKeifVK19QhKMRomiN+mUIgG1zJ0X5SvdPyncWLDo
	 OS3Rx143nJjpM+bRHvVpYRt2vmmY5tESH67v4h/wmp3Roo39Y1wokm9aWhEC1hlIPOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DDR53L1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915E5606A68A;
	Mon,  7 Dec 2026 22:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDR53L1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8EA1F00936;
	Mon,  7 Dec 2026 22:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682363;
	bh=K2/6ShlEPU6jky+v9CZtC+v52VvXHdUvSuCHZaXbMlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DDR53L1/rCpaIN4jMw+w3n/F2inXrRXSvykRiPJ9PFDlaPbb/p8xZEaX9Qsc//Rr3
	 tnF9/pID3PjZUf9RAwno3XeSVq7DWx0FOd+NPQKTLMVYzfSW3Txmj1CDEBKYj19IeK
	 MwGfa459J4/DEylVHjJNvGJ6qQIYnyLmaRYNRBXkZcqLY1lbLrrmQTs8y6GkSerX/2
	 60s6z1rGxDN/h+cTWV6oKCf8IxNiFt4cXOT8LfPLP6K1qFgy9dgjgTXnBIxc5GFvTJ
	 jwdVEkhE/hjWoPPbJUG66DOvhAliTOl+leIs0JhBQ/yjhBUqueaei6aSZ96me58A90
	 cP8xQY/fSB86w==
Message-ID: <sashiko-outbox-255287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] module: Move strong_try_module_get() to module.h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: bpf@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207201254.15208-3-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
 <20261207201254.15208-3-mason@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:26:02 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] module: strong_try_module_get() lacks !CONFIG_MODULES no-op stub
--

commit f38c2ccaa3382de995248e647382d3f97723fbc6
Author: Chris Mason <mason@kernel.org>

module: Move strong_try_module_get() to module.h

This commit moves strong_try_module_get() from kernel/module/main.c into
include/linux/module.h as a __always_inline helper so tracing code can
call it.

> diff --git a/include/linux/module.h b/include/linux/module.h
> index 76f4f35964773..1b386d48a7440 100644
> --- a/include/linux/module.h
> +++ b/include/linux/module.h
> @@ -892,6 +892,32 @@ static inline void add_taint_module(struct module *m=
od, unsigned flag,
>  }
>  #endif /* CONFIG_MODULES */
> =20
> +/**
> + * strong_try_module_get() - take a reference to a module that has loaded
> + * @mod: the module, or NULL for built-in code
> + *
> + * Unlike try_module_get(), this fails while @mod is still loading, beca=
use a
> + * failed load frees the module despite references.
> + *
> + * The caller must keep @mod from being freed during the call.
> + *
> + * Return: 0 on success, -EBUSY if @mod is in MODULE_STATE_COMING, -ENOE=
NT
> + *         otherwise.
> + */
> +static __always_inline int strong_try_module_get(struct module *mod)
> +{
> +	if (mod && mod->state =3D=3D MODULE_STATE_COMING)
> +		return -EBUSY;
> +	/* try_module_get() accepts MODULE_STATE_UNFORMED */
> +	if (mod && mod->state !=3D MODULE_STATE_LIVE)
> +		return -ENOENT;
> +	/* With __always_inline, the module_get trace event shows our caller */
> +	if (try_module_get(mod))
> +		return 0;
> +	else
> +		return -ENOENT;
> +}

[Severity: Low]
Should strong_try_module_get() live inside #ifdef CONFIG_MODULES with a
return 0 stub in the #else block, alongside try_module_get()?

As written, CONFIG_MODULES=3Dn callers passing a struct module pointer load=
ed
from memory cannot constant-fold the call to 0.

In commit "tracing: Reject event references on coming modules", switching
trace_event_try_get_ref() from try_module_get() to strong_try_module_get()
retains dead pointer checks, mod->state comparisons, and unreachable error
branches in CONFIG_MODULES=3Dn builds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207201254.1520=
8-1-mason@kernel.org?part=3D2
