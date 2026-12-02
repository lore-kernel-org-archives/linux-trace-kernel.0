Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796246141;
	b=eWH8NbHp9Ogmwb6l0I5W7p36gopHbj1oPohNU3RykLUrHrBRdWtXSj+anKmhtLWmTHSv
	 TVnrO9xbSDalRSl7HRoUNcphOD+3g6A41KEp3/6Dz9ByjmbSgkyCjf6CRQJzeAqdL44ol
	 quxti3/8fScAWlvHfAL/CXmIqC5nr8oatFkQjWIH4pNfuepVzWKY2FPEjA+s+bW04ZK2x
	 DMdwjirpXVuqweuXkzGLUqXSFM09KbJemafLAz62vCGPhKNmeOOKeAD0f1hasuE5fkkWA
	 MhprjAMJ7pt9j6b84AOCzWftlmtAwxdNDbxpiBptJexjDoEV4SzCIGu4Oi3jGfvgHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=BRrQGUyHHM0uKri22c/kDCbOR+SeHtmK7Y+HDXPfK30=;
	b=kVGaABeAiVrwyYeRb8GchRphGVjBuRuAgWUtLhwtLt7bC02L+BZPC/sL3ovE0XBL330p
	 BqylT7185kOVxAr3mzJABgph9rp+dxJtIFY7qpYBf9+DNOo9LSRtM8TChroygpwD/2zl3
	 mEX3WKBjoze443zMV66t5k9MEKwMIHHOpCL4lhv0Z5scuLcNIJQj6YYE9L/WMu6AuCZiW
	 kE7rQ+PRiAxJQ5tAMzt9RAdXGjOB/RkEsdOWK1Q2RMp6yh/jZbIPwglV4QCJEx5v5Id25
	 fK5R/lXQ6lV78eP0YnGqcMTXvee5pngSdv775/94tzfENwJCwMJTXbACLwzIl9DSh1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=api4TKwW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59704606A322;
	Wed,  2 Dec 2026 21:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=api4TKwW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40AF61F00893;
	Wed,  2 Dec 2026 21:15:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246141;
	bh=BRrQGUyHHM0uKri22c/kDCbOR+SeHtmK7Y+HDXPfK30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=api4TKwW6lIY+C8sEjXHyyZsK5sIDbksHLvuygmFnmP8V8NeWyxIkhii21ZWlVVhw
	 Lpu2SVUn9fvgBLP289xLHiWoujmwyl9+Xwc6F+V0cktNZMkPKhr79iSJukN6u/HulW
	 iR7UGTg4eRKf3obwaXWYvAx+2KaUI/iYVSh2jJA7ZG3Ly+e2nAeHivAUTVUVw4DD0R
	 k/D4CZCUW9Ohp8XYpnwNTgLjiD2MwyL01Rnz+rGAT0udEAiDAmbVuSNTDALizk5xwF
	 461g+4A2rTg5mHvAEzQ0lnjFuGCK0J8umc6PlTABWr0FX450S+voKg/d/VBBTP+Acm
	 LH5QfOBXqBKQg==
Message-ID: <sashiko-outbox-246634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v4 06/17] sched/psi: add a tracepoint to
 psi_avgs_work()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, "Peter
 Zijlstra" <peterz@infradead.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Ingo
 Molnar" <mingo@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, linux-trace-kernel@vger.kernel.org, mkoutny@suse.com
In-Reply-To: <20261202210415.517651-7-bgardon@google.com>
References: <20261202210415.517651-1-bgardon@google.com>
 <20261202210415.517651-7-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 21:15:38 +0000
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
- [Low] sched/psi: unused str__psi__trace_system_name under W=3D1 in psi.h
--

commit ccf7af309445d6294253ead38a2646c48459fef4
Author: Roman Gushchin <roman.gushchin@linux.dev>

sched/psi: add a tracepoint to psi_avgs_work()

This commit adds a bare tracepoint to psi_avgs_work() so BPF programs can
monitor pressure stall information updates.

> diff --git a/include/trace/events/psi.h b/include/trace/events/psi.h
> new file mode 100644
> index 0000000000000..838dc95c34012
> --- /dev/null
> +++ b/include/trace/events/psi.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#undef TRACE_SYSTEM
> +#define TRACE_SYSTEM psi
> +
> +#if !defined(_TRACE_PSI_H) || defined(TRACE_HEADER_MULTI_READ)
> +#define _TRACE_PSI_H
> +
> +#include <linux/tracepoint.h>
> +
> +struct psi_group;
> +
> +DECLARE_TRACE(psi_avgs_work,
> +	TP_PROTO(struct psi_group *group),
> +	TP_ARGS(group));
> +
> +#endif /* _TRACE_PSI_H */
> +
> +/* This part must be outside protection */
> +#include <trace/define_trace.h>

[Severity: Low]
Does building with W=3D1 emit a -Wunused-const-variable warning (and fail u=
nder
CONFIG_WERROR=3Dy) for str__psi__trace_system_name[] when kernel/sched/psi.c
defines CREATE_TRACE_POINTS?

When CONFIG_TRACEPOINTS=3Dy, include/trace/define_trace.h pulls in
include/trace/trace_events.h and include/trace/stages/init.h, which defines
static const char str__psi__trace_system_name[] via TRACE_MAKE_SYSTEM_STR()
without __maybe_unused.  That string is only referenced by
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM() and TRACE_DEFINE_SIZEOF(), so a
header with only DECLARE_TRACE() leaves it unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202210415.5176=
51-1-bgardon@google.com?part=3D6
