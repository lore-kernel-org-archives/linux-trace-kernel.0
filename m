Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798600;
	b=nB9HZeTX8hFcBXIETg72v8pP6mjElrDRs7ub1xEwUPwvvF9fA2BvKLIjkidUcLAZACR3
	 4UU1sfMdenCafwmG5u0c9cAoiOqdBiK/u4UzrcJi8bUJZkH4Y3VnfcWMX1XBcLL9neKzr
	 2h8c8nvPfQyovRXDGeuAUXpDFGv025Elp9pbv2OZHK5HEegO9OZ/IGmAw/4c7oBp8932J
	 YyCPbR2PSw23/2nLIECXpcSLbnb3jM1OR5f35bKn2rJH2T8ABowYPUc0c0weyruGuZWcJ
	 TknIlabakhs88s5jbsYO8+gB0oeXXmdZeNBlfDI6/PaMbQUrUb3boq6VGwmgGITp8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798600;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UG5jo7LW0lp9owPW8bnSjNi5Pixz5zfZaYCaeJUHNLM=;
	b=a0tDjR38SD6+DqpnKtig8QfQbVrSn5tb5jpLAD4s+JThBm4Q17kyYTlz2LyyR3Th0szp
	 OcBnkKAZ09sWhmvgQZHgHd1tH+iSOJawtDOsadOsOxpAk6GYypmRGcrAb7ypu66Ip0NMX
	 2FBkhKnvhQuT6V/KjjBnElHxNat1bEtc5oxoTYiP3infvz2a8jLT+/wv/ZgJ0JIoCT8Ke
	 /4Vs+X23FKZBsTuXcKnG11sED4xXuoaArkQnaH/a05HaZnl7EPqfmbU4h7qmUZCwDmtzj
	 8a0nSeQ9iy2TLS7sDya04TlaRGbVbt2IrblFpiHUSu+/GBuvpXz+VSLm0GTN5AqPqMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kMNkilu/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB802606A31F
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMNkilu/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27BC01F000CA;
	Fri,  1 Jan 2027 10:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798600;
	bh=UG5jo7LW0lp9owPW8bnSjNi5Pixz5zfZaYCaeJUHNLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kMNkilu/VRksFaeNVEYvqE84eB82QJcgr0CarOKS6b7ZxGXfB713jTWAd0Om+7yqC
	 9KjGlLAq3FUyO27OOpGaIrqrsIy+wbu48wUcL0kcu0LsO8sfkmVjQmgHK6HqtGCFIO
	 +FM6oiYSBAROxHfpWKpx0hDs0XzGJYnU65+OApjzQHNS1rNMNGn97647RogGBfj6GV
	 5bZTYsuod3uPGxFcXQAQmSusm/Jo7uiN4d4ERiXxNmLeM/gIvBgcCzSfaWMhPJYGAq
	 7u9HP4UIfdp9F4SEJlCs21YIovds4P+t/yctxra0sHCDWXmDT9GH9VFJIHejL5ZlO7
	 XnpgW5325yxOw==
Message-ID: <sashiko-outbox-294654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/5] tracing/fprobe: Support comma-separated symbols
 and :entry/:exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20270101093422.1854878-4-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
 <20270101093422.1854878-4-congnt264@gmail.com>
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
Date: Fri, 01 Jan 2027 10:16:39 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] tracing/fprobe: NULL ctx->funcname breaks $retval on
  list/wildcard probes
- [Medium] tracing/fprobe: trace_fprobe_verify_target() ignores filter
  and nofilter
- [Medium] tracing/fprobe: trace_fprobe_show() breaks dynamic_events
  %return output
- [Medium] tracing/fprobe: unnamed wildcard fprobes rejected without
  UAPI disclosure
- [Medium] tracing/fprobe: parse_fprobe_spec() lets $retval override
  explicit :entry
- [Medium] tracing/fprobe: missing validation for colons and !! in
  fprobe list parsing
- [Low] tracing/fprobe: has_wildcard() misses [...] and backslash glob
  metacharacters
- [Low] tracing/fprobe: deferred __free(kfree) initialization in new
  fprobe helpers
--

commit d502b3a2df36cf88d403c546a34983ca65a66c22
Author: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>

tracing/fprobe: Support comma-separated symbols and :entry/:exit

This commit extends fprobe events to accept comma-separated symbol lists
with optional ! exclusions and :entry/:exit suffixes, and updates
tracefs/README for the new syntax.

> diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
> index 15cb6f3dd5e10..172d7ad67cd4d 100644
> --- a/kernel/trace/trace_fprobe.c
> +++ b/kernel/trace/trace_fprobe.c

[ ... ]

> @@ -844,7 +852,8 @@ static int __register_trace_fprobe(struct trace_fprob=
e *tf)
>  	if (trace_fprobe_is_tracepoint(tf))
>  		return __register_tracepoint_fprobe(tf);
> =20
> -	/* TODO: handle filter, nofilter or symbol list */
> +	if (tf->filter || tf->nofilter)
> +		return register_fprobe(&tf->fp, tf->filter, tf->nofilter);
>  	return register_fprobe(&tf->fp, tf->symbol, NULL);
>  }

[Severity: Medium]
Should trace_fprobe_verify_target() also pass tf->filter and tf->nofilter?

Right now it still calls fprobe_count_ips_from_filter(tf->symbol, NULL), so
exclusions are ignored during creation-time validation.  A probe whose
exclusions cancel out all matches (such as vfs_read,!vfs_read) passes
verification and registers in tracefs, only to fail with -ENOENT when
enabled.

[ ... ]

> @@ -1163,59 +1172,153 @@ static struct notifier_block tprobe_event_module=
_nb =3D {
>  };
>  #endif /* CONFIG_MODULES */
> =20
> -static int parse_symbol_and_return(int argc, const char *argv[],
> -				   char **symbol, bool *is_return,
> -				   bool is_tracepoint)
> +static bool has_wildcard(const char *s)
>  {
> -	char *tmp =3D strchr(argv[1], '%');
> -	int i;
> +	return s && (strchr(s, '*') || strchr(s, '?'));
> +}

[Severity: Low]
Should has_wildcard() also check for '[' and '\\'?

register_fprobe() matches filters via glob_match(), which expands character
classes ([...]) and backslash escapes.  A pattern like vfs_rea[dp] returns
false here and bypasses both the explicit event-name check and the
ctx->funcname guard in trace_fprobe_create_internal().

> +static int parse_fprobe_list(const char *b, char **filter, char **nofilt=
er)
> +{
> +	char *copy __free(kfree) =3D NULL;
> +	char *f __free(kfree) =3D NULL;
> +	char *nf __free(kfree) =3D NULL;
> +	char *tmp, *tok;
> +	size_t sz;
> =20
> -		if (!is_tracepoint && !strcmp(tmp, "%return")) {
> -			*is_return =3D true;
> -		} else {
> -			trace_probe_log_err(len, BAD_ADDR_SUFFIX);
> -			return -EINVAL;
> -		}
> -		*symbol =3D kmemdup_nul(argv[1], len, GFP_KERNEL);
> -	} else
> -		*symbol =3D kstrdup(argv[1], GFP_KERNEL);
> -	if (!*symbol)
> +	sz =3D strlen(b) + 1;
> +	copy =3D kstrdup(b, GFP_KERNEL);
> +	f =3D kzalloc(sz, GFP_KERNEL);
> +	nf =3D kzalloc(sz, GFP_KERNEL);

[Severity: Low]
This isn't a bug, but the cleanup API convention prefers defining and
initializing __free() variables in a single statement rather than assigning
NULL at the top of the function.  copy, f, and nf here (as well as work in
the else branch of parse_fprobe_spec()) can be initialized directly at
allocation.

[ ... ]

> +		p =3D strchr(work, '%');
> +		if (p) {
> +			if (!strcmp(p, "%return")) {
> +				*is_return =3D true;
> +				legacy_ret =3D true;
> +				*p =3D '\0';
> +			} else {
> +				trace_probe_log_err(p - work, BAD_ADDR_SUFFIX);
> +				return -EINVAL;
> +			}
> +		} else {
> +			p =3D strrchr(work, ':');
> +			if (p) {
> +				if (!strcmp(p, ":exit")) {
> +					*is_return =3D true;
> +					*p =3D '\0';
> +				} else if (!strcmp(p, ":entry")) {
> +					*p =3D '\0';
> +				} else {
> +					trace_probe_log_err(p - work, BAD_ADDR_SUFFIX);
> +					return -EINVAL;
> +				}
> +			}
> +		}
> +
> +		if (strchr(work, ',')) {
> +			if (legacy_ret) {
> +				trace_probe_log_err(strlen(work), BAD_ADDR_SUFFIX);
> +				return -EINVAL;
> +			}
> +			ret =3D parse_fprobe_list(work, &f, &nf);
> +			if (ret)
> +				return ret;
> +		}

[Severity: Medium]
Can malformed list entries with embedded colons or double negation slip
through silently?

strrchr(work, ':') only inspects the last colon (and the %return branch
skips colon checks), while parse_fprobe_list() strips only one leading '!'
without rejecting another '!' or ':'.  Because register_fprobe() succeeds
as soon as any pattern in filter matches, vfs_read:entry,vfs_write:entry
silently drops vfs_read, and vfs_*,!!vfs_read silently fails to exclude
vfs_read.

> +	if (!*is_return) {
> +		/* If there is $retval, this should be a return fprobe. */
> +		for (i =3D 2; i < argc; i++) {
> +			char *tmp =3D strstr(argv[i], "$retval");
> +
> +			if (tmp && !isalnum(tmp[7]) && tmp[7] !=3D '_') {
> +				if (is_tracepoint) {
> +					trace_probe_log_set_index(i);
> +					trace_probe_log_err(tmp - argv[i],
> +							    RETVAL_ON_PROBE);
> +					return -EINVAL;
> +				}
> +				*is_return =3D true;
> +				break;
> +			}
>  		}
>  	}

[Severity: Medium]
Should $retval be rejected when :entry was explicitly specified?

Because :entry is stripped without recording that entry mode was requested,
a contradictory probe such as "f:myev vfs_read:entry $retval" is silently
converted into an exit probe instead of failing with -EINVAL and
RETVAL_ON_PROBE.

[ ... ]

> @@ -1296,6 +1402,15 @@ static int trace_fprobe_create_internal(int argc, =
const char *argv[],
>  	}
> =20
>  	if (!event) {
> +		/*
> +		 * Event name rules:
> +		 * - For list/wildcard: require explicit [GROUP/]EVENT
> +		 * - For single literal: autogenerate symbol__entry/symbol__exit
> +		 */
> +		if (filter || nofilter || has_wildcard(symbol)) {
> +			trace_probe_log_err(0, NO_EVENT_NAME);
> +			return -EINVAL;
> +		}

[Severity: Medium]
Is rejecting unnamed wildcard fprobes an intentional UAPI change?

Previously, an unnamed wildcard probe such as "f vfs_read*" was accepted
and got a sanitized event name via sanitize_event_name().  This now fails
with -EINVAL (NO_EVENT_NAME), which is a backwards-incompatible change not
mentioned in the commit message.

[ ... ]

> @@ -1331,7 +1446,7 @@ static int trace_fprobe_create_internal(int argc, c=
onst char *argv[],
>  							NULL, NULL, NULL, sbuf);
>  		}
>  	}
> -	if (!ctx->funcname)
> +	if (!ctx->funcname && !filter && !nofilter && !has_wildcard(symbol))
>  		ctx->funcname =3D symbol;

[Severity: High]
Does leaving ctx->funcname NULL break $retval on list and wildcard fprobes
when CONFIG_PROBE_EVENTS_BTF_ARGS is enabled?

When traceprobe_parse_probe_arg() handles $retval, parse_probe_var_retval()
unconditionally delegates to parse_btf_arg(), which rejects a NULL
ctx->funcname before reaching its FETCH_OP_RETVAL fallback:

kernel/trace/trace_probe.c:parse_btf_arg() {
    ...
	if (!str_has_prefix(varname, "$current") &&
	    !ctx->funcname && !(ctx->flags & TPARG_FL_TEVENT))
		return -EINVAL;
    ...
}

This breaks $retval for all new comma-separated exit probes and regresses
previously working wildcard return probes such as
"f:myev vfs_*%return $retval", failing with -EINVAL and no entry in
tracefs/error_log.

[ ... ]

> @@ -1451,8 +1569,9 @@ static int trace_fprobe_show(struct seq_file *m, st=
ruct dyn_event *ev)
>  	seq_printf(m, ":%s/%s", trace_probe_group_name(&tf->tp),
>  				trace_probe_name(&tf->tp));
> =20
> -	seq_printf(m, " %s%s", trace_fprobe_symbol(tf),
> -			       trace_fprobe_is_return(tf) ? "%return" : "");
> +	seq_printf(m, " %s", trace_fprobe_symbol(tf));
> +	if (!trace_fprobe_is_tracepoint(tf) && trace_fprobe_is_return(tf))
> +		seq_puts(m, ":exit");
> =20
>  	for (i =3D 0; i < tf->tp.nr_args; i++)
>  		seq_printf(m, " %s=3D%s", tf->tp.args[i].name, tf->tp.args[i].comm);

[Severity: Medium]
Does unconditionally emitting :exit here break userspace tools that parse
tracefs/dynamic_events expecting %return for single-symbol return probes?

The commit message states that single-symbol probes retain backward
compatibility with %return without mentioning this output format change,
and Documentation/trace/fprobetrace.rst still documents %return in
dynamic_events output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101093422.1854=
878-1-congnt264@gmail.com?part=3D3
