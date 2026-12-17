Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534584;
	b=pEnWzVeVzQ8iaPVJjAyDLzN/2CFjV8Js2NYm3zHGZV9atKbTJmICEOvr1KvGDX8Xiox0
	 SmjW9qG9d1r4xDiIzmaeICRE+j0aG339efhtF5RzuGeViY611py7I/BZla1Rxj/onJzwD
	 O8q6kuZ3+r55OOpw7kBoSZh98xi3zg8/6t8457RSdELQVd9SnpkdS+aeKbGmI8+W+wUt+
	 ycKxnHcCuvAbi6GppBJlESsD8h/vNXgRz1tehs7aKltd4NTaxJsbvgLNGrz9RAqscgF8G
	 KN1lFlwXMtrmb6aGQSxfSFwPes0mOoPow8bRJTJQ76Wb7B2UKmX82RMA9qA12XI+rkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9OKuaI6+YS3AcZ6l3OmgpkOJK55PUf4WOaJKugLhdZA=;
	b=hQ6XowLxPaEybLxW2fWS1HQHowbv8ZLaMz8QRDP2cBCNKKZnIVloNqWA9x5P33w2fPB7
	 Tb+rHNhHGkntNWqhfqTkBdUN+z+WPpYYr4UE3pSlqX0sqKu8/gM0K+ofpVyQMvTbGI9gY
	 1rv7VzKHm1N3znC0uUrAPIEeDryYDhYgPiPrOOZgsiKoJtveDraVGfiipuzZ6uRWBehpO
	 rMEKYSy79AwLeIjgC//huM9Lshmw7+j1ZaB2XZUmprdMUUvARGt+6XwsuPXNWXBxZwdc1
	 Q+yiS9LNPWDBOjsgKGAUHtLaUiJjsUHshJt09u+n49UZbFALmppFKywa8CGKFUEN7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhcxNmVD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C460606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhcxNmVD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EC11F000D9;
	Thu, 17 Dec 2026 19:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534583;
	bh=9OKuaI6+YS3AcZ6l3OmgpkOJK55PUf4WOaJKugLhdZA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BhcxNmVD5gsNQLnc7YjYeq8YENzGOs93KEq513SgGWZ0yrG6AVjyANaL1WdGRZVP1
	 lvM3Xa/hQ6Reu4YudeI5TRAS3ag+dY5w8kE3H4Vm/nesutrxVeFgU0bp9VGpO9GJQ2
	 56T+/E28yS4hsrPKW67yD/uJ3sZukLR50kPVHO9otl+JKgkDR5oI/fRcvkCK9lGW2K
	 FzT+ULou++TiiAIl21wefkhy8Sma0dLkGoy+spylU2poYuaNCQqKI6KOWqAclBtWmp
	 A8Wi1crZ09qvSrXlSIwxBG5gmzqTlA2t1fTKok92YPEp/oOLm619Z9Wxnv16xSODQu
	 DG8w95C8HqfQg==
Message-ID: <sashiko-outbox-276000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Disable named histogram triggers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Rostedt" <rostedt@goodmis.org>, "Linux Trace Kernel" <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <20261217140111.1bd9532f@gandalf.local.home>
References: <20261217140111.1bd9532f@gandalf.local.home>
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
Date: Thu, 17 Dec 2026 19:09:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] tracing: boot-time tracing docs and script still advertise
  disabled hist name
- [Low] tracing: unreachable dead code after goto out in
  parse_assignment()
- [Low] tracing: readme_msg in trace.c still documents named histogram
  triggers
- [Low] tracing: typo attach:ed introduced in
  Documentation/trace/histogram.rst
- [Low] tracing: unratelimited pr_warn() calls in parse_assignment()
  under mutexes
--

commit 45fc7b01632b620c04813975ebe75f3c97112575
Author: Steven Rostedt <rostedt@goodmis.org>

tracing: Disable named histogram triggers

This commit disables named histogram triggers by returning -EOPNOTSUPP when
a name=3D parameter is parsed, and removes named histogram usage from the
documentation, README synopsis, and ftrace selftests.

> diff --git a/Documentation/trace/histogram.rst b/Documentation/trace/hist=
ogram.rst
> index 9b301b86a4df6..a23260323fefe 100644
> --- a/Documentation/trace/histogram.rst
> +++ b/Documentation/trace/histogram.rst

[ ... ]

> +  attach:ed to an event, there will be a table for each trigger in the
> +  output.  Each printed hash table entry is a simple list of the keys and

[Severity: Low]
There is a stray colon in "attach:ed" here.

[ ... ]

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index 9569e919f140e..c6335f61ec79f 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c
> @@ -4418,7 +4418,6 @@ static const char readme_msg[] =3D
>  	"\t            [:sort=3D<field1[,field2,...]>]\n"
>  	"\t            [:size=3D#entries]\n"
>  	"\t            [:pause][:continue][:clear]\n"
> -	"\t            [:name=3Dhistname1]\n"
>  	"\t            [:nohitcount]\n"
>  	"\t            [:<handler>.<action>]\n"
>  	"\t            [if <filter>]\n\n"

[Severity: Low]
Should the prose in readme_msg[] below this synopsis also be updated?  It
still describes the 'name' parameter as sharing histogram data across
triggers of the same name and displaying the same table for named triggers,
which contradicts the updated synopsis and runtime behavior.

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index 7f5ec9ff19e56..27654f3be70ea 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -1514,6 +1514,11 @@ static int parse_assignment(struct trace_array *tr,
>  			goto out;
>  		}
>  	} else if (str_has_prefix(str, "name=3D")) {
> +		pr_warn("Named histogram triggers are no longer supported\n");
> +		pr_warn("  If you actually use them for real work,\n");
> +		pr_warn("  report it to linux-trace-kernel@vger.kernel.org\n");

[Severity: Low]
Should these three pr_warn() calls be a single pr_warn_once() or
pr_warn_ratelimited()?

Every write of a name=3D trigger to a tracefs trigger file reaches
parse_assignment() via event_trigger_regex_write() ->
trigger_process_regex() while holding both event_mutex and
trigger_cmd_mutex.  Repeated writes can flood dmesg, interleave the three
lines across CPUs, and stall tracing operations on slow consoles.

> +		ret =3D -EOPNOTSUPP;

[Severity: Low]
Should Documentation/trace/boottime-trace.rst, the comment in
kernel/trace/trace_boot.c, and tools/bootconfig/scripts/bconf2ftrace.sh
also be updated to drop the histogram name option?

boottime-trace.rst still documents
ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]name =3D NAME, and
print_one_histogram() in bconf2ftrace.sh still emits :name=3D triggers that
now fail with -EOPNOTSUPP here.  Keeping the pass-through in
trace_boot_compose_hist_cmd() still lets existing bootconfigs emit the
warning, while updating the docs and helper script avoids directing users
to a disabled option.

> +		goto out;
>  		attrs->name =3D kstrdup(str, GFP_KERNEL);
>  		if (!attrs->name) {
>  			ret =3D -ENOMEM;

[Severity: Low]
Does the unconditional goto out leave the kstrdup() and NULL check for
attrs->name as unreachable dead code?  Removing those lines avoids
unreachable-code warnings from compilers and static analyzers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140111.1bd9=
532f@gandalf.local.home?part=3D1
