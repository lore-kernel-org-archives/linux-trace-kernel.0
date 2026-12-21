Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848125;
	b=RhJoHe+tJluc21QrMyU1+VZjTWgIbRLk5a31Bemx/zf0+06LuREx8GT/DV5HH8ysdUD+
	 Vbos6tTTjezlAwauLSjgNhzDi/r5NaHxWxRygByj+xCuJtubo/6aVKDiVL3aGT7jgJ8sa
	 y8CgUp/l6rrI9Qo2u3raEpb3l5mOHBq7TNwrlWmpMr3dO6iuCGQaLkcn4LobiHuN15o2V
	 vslbpy8tAUl6RSlmDNsCid/bqhNXkRXFwX3YJiCZwbSKl3IktuApAotVz0bES/7ESabdD
	 53SZtMCoCD1x3FTwvzomSh6QcOlS00ENHzMmFCZlMT39+ydaqI/RJWWCrsT/pfpQJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DoP+VJEXabWLR6kVO9cxddbg9CaouaCUA6JFgmFi9tM=;
	b=kC0YALYdJyJpQloJC9s+6zrqaVJowXXDtaI0quv5TiaMITU7r8oNjvSkowNhja7mNX06
	 Lr7W9wk53Cxk/8405Ia14zpcmr38EiI+NLYCrkaxjK/zKcnnbhCC6dvW9eZ3xZ02OfyN4
	 JGtiL1xq86cS811w3lPUPwHEYcoiq+NOM75EsxhIJOmtPpFKvJoX8u825vH7g7fCJ5TiH
	 RyB/NTlwIl7CKJW163ca/91LJeHqynnVEixYVBlB4CtA/G2l6CLsSjm3OjZA0HU3hl0d6
	 M7RvGVSQfcMhmvMbtW7dyPQGy7rZEkEsXio5DoL9YmEcF+hHeAnppU7mP3rdK1tWxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyoW8z97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9AB606A33A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyoW8z97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164981F000DA;
	Mon, 21 Dec 2026 10:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848125;
	bh=DoP+VJEXabWLR6kVO9cxddbg9CaouaCUA6JFgmFi9tM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jyoW8z978X3uJaneV0Qtyi+bNkLYsZ8Q1/lU/mGfRJu5i6wASb8esd418tNjeZZsk
	 B9wvaz3zqUlcONWQ6V/xpH/Sin9coRm3KP8u/CCgxyt64uPTmVq9U6ygu79S2Zkl7y
	 J0ulh5WMVGdxieCIB1IBSEyXGm2CGKHJgk1VAx5hUGIv12ALZkHjMAej2iw3+n8dQO
	 p4ucUpejWIzC0netuTX01w56vxC7n4noHXZrz4EHVnOjoL0xuwTrjge1bVEENFlvTJ
	 s1VTFNIJTDippm5S0BzLSvsN55b3Tjvrl2eoGYL0Jtyw0O4CFQ6EZ3qAiarBYckTJP
	 DfkjtOXh2b/DA==
Message-ID: <sashiko-outbox-281438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ftrace: Do not free the instance ops when fgraph ops
 allocation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261221100703.2134264-1-zhenwenliang@google.com>
References: <20261221100703.2134264-1-zhenwenliang@google.com>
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
Date: Mon, 21 Dec 2026 10:15:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ftrace: NULL deref of tr->gops in graph_trace_init() on
  fgraph alloc failure
--

commit 82123e8cb1c03271398ce1556fbdeb0614bc4bc2
Author: Zhenwen Liang <zhenwenliang@google.com>

ftrace: Do not free the instance ops when fgraph ops allocation fails

This patch stops ftrace_create_function_files() from freeing tr->ops
when allocate_fgraph_ops() fails, avoiding a use-after-free when the
tracing instance is later removed.

> diff --git a/kernel/trace/trace_functions.c b/kernel/trace/trace_function=
s.c
> index acaba990aaaa2..ed1453b18cfbf 100644
> --- a/kernel/trace/trace_functions.c
> +++ b/kernel/trace/trace_functions.c
> @@ -96,10 +96,8 @@ int ftrace_create_function_files(struct trace_array *t=
r,
>  		return -EINVAL;
> =20
>  	ret =3D allocate_fgraph_ops(tr, tr->ops);
> -	if (ret) {
> -		kfree(tr->ops);
> +	if (ret)
>  		return ret;
> -	}
> =20
>  	ftrace_create_filter_files(tr, parent);

[Severity: Medium]
Can enabling function_graph on this instance still trigger a NULL pointer
dereference on tr->gops?

When allocate_fgraph_ops() fails, init_tracer_tracefs() ignores the error
from ftrace_create_function_files() and keeps the instance alive with
tr->gops left NULL.  Because trace_ok_for_array() does not check tr->gops,
function_graph still appears in available_tracers.

Writing function_graph to current_tracer then calls graph_trace_init(),
which dereferences tr->gops->entryfunc without a NULL check (unlike
function_trace_init(), which guards tr->ops), crashing the kernel.

Returning early here also skips ftrace_create_filter_files(), leaving the
instance without set_ftrace_filter and set_ftrace_notrace even though
tr->ops remains allocated, so the injected failure is not harmless as the
commit message states.

Moving allocate_fgraph_ops() alongside ftrace_allocate_ftrace_ops() would
fail instance creation cleanly on -ENOMEM, or graph_trace_init() needs a
NULL check on tr->gops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100703.2134=
264-1-zhenwenliang@google.com?part=3D1
