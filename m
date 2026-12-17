Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537451;
	b=Zk5osVxRFPwCNbfsG+/JL+6ZZ4EWnN4N9crRT9qx2jZ4JWJae0wCIiBCBwRytf4pz74M
	 jIil3+t0a0v91WB0bfy49evltamYW0W9A9L6SEuGV293RQIvBbjUsRaygP6TqGMcgUasP
	 U2EvhGEomEO0g4sgoDEqwiUeiZJUSlRDQQiZSwf5/mYLMWt1knjZQ50JxzDlLXlDKRHHh
	 zY3MvF4Xf3HcWQ6wDZDIxoV+NR2czXX6TJllHP6vvXIS0Lq6lzZhop2fDt5tRXbmCao9m
	 sriwX8e44LutTWsl8Fi2PKrwa/kP2oRGUmcrEDnm6o0ujjSkL6pDCBUIwWPJA4pm0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Uqq1S08/cWvSxuwKoxMD732ytlCMv25alAaRaUr8kNk=;
	b=MWUdK5ejKydNEjSDadKOWqTwX07gd9N0wBg5rAWdZzMUsnLs8plvHnS+nnkfW9BOdtsC
	 naAPF0E0z5bAwimWcO0tdM+tN02txKmbEm+wmGD+LR8W94yiYnZA/bGb7gyFzbTk3oPrd
	 k621n5Ts9WMe03ht02WXCJDNXk5p4/g8EE5k/uemPfpExjkLzz1q9aAlEg5LT0fOk8y1O
	 oc7C+ga7wXKPXE8PEmVM3h6PC5L0KxU713qzxXGG1CgSD7cXcjuWGDjxCoOT2+GuYfEuA
	 YXmUTBPGj2pQCVG+JMEqcRUVdZB5psknNAYP1dVXy2dDPAZddDpHTF1OreMDY8K+JjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wi3NcFuz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A98D606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wi3NcFuz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2BF1F000DB;
	Thu, 17 Dec 2026 19:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537450;
	bh=Uqq1S08/cWvSxuwKoxMD732ytlCMv25alAaRaUr8kNk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Wi3NcFuzDPmj5/LbSb8IVamg1DttXVXcwc6T/xLStVC7PXQPXD4vmANjqRPnzfKxJ
	 NU2xi/o/dR2gvdS9lAfgfaRR4vjnJhJS4ONjIzD8kvk7NT5nNbQSGe60dhMraAe8ZR
	 moSzrUDrC1lNG3W3BjNElHiPFMTc3sxfSdxAXNBfOVzAQDRPQ5ZJaxLU04S4XWgZvJ
	 3yvoOsj1bw4i85xS7Vx12SNUJ6umYLfro3VglR4HnHgNhWP96tpfWfhiFsl/z4ac1S
	 lX+xq29fXYezuftCcRS0Q2Oaf72CyKs1lIeBBHHjqQ3bjPLD/pzxQzEKdTxlBV1OSp
	 4uCRVPscvywRA==
Message-ID: <sashiko-outbox-276098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Disable named histogram triggers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Steven Rostedt" <rostedt@goodmis.org>, "Linux Trace Kernel" <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <20261217145040.3dcae96a@gandalf.local.home>
References: <20261217145040.3dcae96a@gandalf.local.home>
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
Date: Thu, 17 Dec 2026 19:57:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] tracing: bootconfig silently drops hist.name instead of
  failing
- [Low] tracing: unratelimited pr_warn() in parse_assignment() for name=3D
--

commit c4f8dd9a0583eb3238540402be3d312d1b0950ec
Author: Steven Rostedt <rostedt@goodmis.org>

tracing: Disable named histogram triggers

This commit disables named histogram triggers by returning -EOPNOTSUPP with=
 a
warning in parse_assignment(), and removes their documentation, bootconfig
support, and selftest cases.

> diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
> index 6ba70dac1f063..2517759e79f20 100644
> --- a/kernel/trace/trace_boot.c
> +++ b/kernel/trace/trace_boot.c

[ ... ]

> @@ -459,10 +458,6 @@ trace_boot_compose_hist_cmd(struct xbc_node *hnode, =
char *buf, size_t size)
>  	if (p)
>  		append_printf(&buf, end, ":size=3D%s", p);
> =20
> -	p =3D xbc_node_find_value(hnode, "name", NULL);
> -	if (p)
> -		append_printf(&buf, end, ":name=3D%s", p);
> -
>  	node =3D xbc_node_find_subkey(hnode, "var");
>  	if (node) {
>  		xbc_node_for_each_key_value(node, knode, p) {

[Severity: Medium]
Does removing this lookup cause bootconfig files with hist.name to silently
install unnamed histograms instead of failing with -EOPNOTSUPP?

trace_boot_init_histograms() ignores unknown non-digit subkeys, so
trace_boot_compose_hist_cmd() succeeds without ":name=3D" and never hits
parse_assignment().  Events meant to share a named histogram silently insta=
ll
separate unshared histograms with no deprecation warning.

Removing the "${1}.name" check in print_one_histogram() in
tools/bootconfig/scripts/bconf2ftrace.sh has the same effect when converting
bootconfig files.  Forwarding ":name=3D" during the deprecation period, or
explicitly rejecting the name key, would preserve the warning and error.

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index 7f5ec9ff19e56..f2c5c2b06d4a2 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -1514,11 +1514,11 @@ static int parse_assignment(struct trace_array *t=
r,
>  			goto out;
>  		}
>  	} else if (str_has_prefix(str, "name=3D")) {
> -		attrs->name =3D kstrdup(str, GFP_KERNEL);
> -		if (!attrs->name) {
> -			ret =3D -ENOMEM;
> -			goto out;
> -		}
> +		pr_warn("Named histogram triggers are no longer supported\n");
> +		pr_warn("  If you actually use them for real work,\n");
> +		pr_warn("  report it to linux-trace-kernel@vger.kernel.org\n");
> +		ret =3D -EOPNOTSUPP;
> +		goto out;
>  	} else if ((len =3D str_has_prefix(str, "clock=3D"))) {
>  		str +=3D len;

[Severity: Low]
Can repeated writes of a "name=3D" trigger flood the kernel log here?

Every write emits three unratelimited pr_warn() lines, so a retrying script=
 or
daemon can spam dmesg.  Using pr_warn_once() (as in ftrace_enable_sysctl())=
 or
pr_warn_ratelimited() would avoid log flooding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217145040.3dca=
e96a@gandalf.local.home?part=3D1
