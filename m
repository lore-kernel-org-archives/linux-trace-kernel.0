Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798502;
	b=v8uVaX+VdyETacY7+LVg21d4BdI+KKApbNWaDArgAMJnmAQwrhDQzvVwwRZWgm0ubUTb
	 +hHI7G7zRMafAMCB/pjb0951rf+JXL80ltnBDeNpQcte/ymGpPM8jwEqpXWGUIqHwvSbu
	 5Zddu7jPrvNsmJDtgtfFAgD+/TJEqQ+SVgW6CtzSC+IGK+ny+WDn+6yLlPNTalsXfrSm2
	 4qHKZeExthGsoRclXvxPzujahebHFRZVJtxKf+Ao4TywDKTUpbu53IvkR9vIP4xlJiu9k
	 B854J7QMsmZ3MM6W/CrpRe1DxNrVZIm1F++k6uosYvYYCI6jAF3pfPUWoK7LPIczAGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HXB/B5h3WwvWip/E6JkbDdpPxH9jfHohQDYo1nVLg64=;
	b=c+aGE7Y6u9xrCl2x6EKus5utvsZPToohZutiIskr1EV2EuYbxpgRbXwGwJldTwLkDFjH
	 +AGMbyTmzIj0PGeM8bTWRF4u9cRk31nKMhgfC/2yNW6gampiJ95Po9qwm238tvLET9l3E
	 CHCD/Oy0hvWejlWZDUDvhWaaPaQKfA8Tov21xQQfe47M3SIQS94sFdpKQFdXCWsRGUF7A
	 5ykTbB5hKLttXdZa1s0060fR20z+SdpzZXKFuLUUyuP9dQlDf2qcoIQ6WcYPE7RzJ6C2P
	 fdM59ttMGLxFv4uFdtXoGzZxaVjyUA5KgG34JhaInqSQm2EvJmkjbh+l/ZmLG2/CfUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmBhPkxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B0E606A31F
	for <linux-trace-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmBhPkxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E18C1F000C4;
	Fri,  1 Jan 2027 10:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798798502;
	bh=HXB/B5h3WwvWip/E6JkbDdpPxH9jfHohQDYo1nVLg64=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmBhPkxiWu1nepUMwYHGAQ36fIOY/sRNneW+Wu78YRpClZtGFz7e6u611dlAG7KCm
	 ZxJBQgs7YtpufYzk/Xq8GI95qT50S70Hg3To1svh/Z2UICfhpHc4yuM1/LdSEEdjxr
	 GRfocMbgcybw6ex/955av1GPChtTaAFZ3dQ2WJGGA6bJcd0s7T+uWT8Qf6D6K72Pxy
	 5GWwuLevgsehWwAD48+G+RNqQTx0W3k63X3ng7aJI0ewI8y5NW+XQ/xvNfqI6ohjXM
	 AO+PPPV2euGv6L8KVM8Q5XzwTAs8GnvDRHppd1FnFhI6aMOcxpHFQN2ZQeXXdGOrgU
	 z4UV/73RIXMRA==
Message-ID: <sashiko-outbox-294652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 4/5] docs: tracing/fprobe: Document list filters and
 :entry/:exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20270101093422.1854878-5-congnt264@gmail.com>
References: <20270101093422.1854878-1-congnt264@gmail.com>
 <20270101093422.1854878-5-congnt264@gmail.com>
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
Date: Fri, 01 Jan 2027 10:15:01 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] tracing/fprobe: trace_fprobe_verify_target() ignores filter
  and nofilter
- [Medium] tracing/fprobe: parse_fprobe_spec() overrides :entry to :exit
  on $retval
- [Low] docs: tracing/fprobe: synopsis and SYM rules contradict fprobe
  parser
- [Low] docs: tracing/fprobe: orphaned MAXACTIVE entry left after
  synopsis edit
- [Low] docs: tracing/fprobe: stale vfs_read%return output in usage
  example
- [Low] docs: tracing/fprobe: omit BTF argument restriction for lists
  and wildcards
--

commit b217fba864aae01882149fd9c9d818bbe26eaa4b
Author: Seokwoo Chung (Ryan) <seokwoo.chung130@gmail.com>

docs: tracing/fprobe: Document list filters and :entry/:exit

This commit updates Documentation/trace/fprobetrace.rst to document
comma-separated symbol lists, wildcard patterns, exclusions, and explicit
:entry/:exit suffixes for fprobe events.

> diff --git a/Documentation/trace/fprobetrace.rst b/Documentation/trace/fp=
robetrace.rst
> index 3439bc9bd351e..96e62eaec53fc 100644
> --- a/Documentation/trace/fprobetrace.rst
> +++ b/Documentation/trace/fprobetrace.rst
> @@ -25,14 +25,17 @@ Synopsis of fprobe-events
>  -------------------------
>  ::
> =20
> -  f[:[GRP1/][EVENT1]] SYM [FETCHARGS]                       : Probe on f=
unction entry
> -  f[MAXACTIVE][:[GRP1/][EVENT1]] SYM%return [FETCHARGS]     : Probe on f=
unction exit
> +  f[:[GRP1/][EVENT1]] (SYM|PATTERN)[%return] [FETCHARGS]    : Single tar=
get
> +  f:[GRP1/]EVENT1 SYM[,[!]SYM[,...]][:entry|:exit] [FETCHARGS] : Multipl=
e function
>    t[:[GRP2/][EVENT2]] TRACEPOINT [FETCHARGS]                : Probe on t=
racepoint
> =20
>   GRP1           : Group name for fprobe. If omitted, use "fprobes" for i=
t.
>   GRP2           : Group name for tprobe. If omitted, use "tracepoints" f=
or it.
> - EVENT1         : Event name for fprobe. If omitted, the event name is
> -                  "SYM__entry" or "SYM__exit".
> + EVENT1         : Event name for fprobe.
> +                  - For a single literal symbol, if omitted, the event n=
ame is
> +                    "SYM__entry" or "SYM__exit".
> +                  - For a list or any wildcard, an explicit EVENT1 is re=
quired
> +                    (group name can be omitted); otherwise the parser re=
jects it.

[ ... ]

> @@ -40,6 +43,12 @@ Synopsis of fprobe-events
>                    can be probed simultaneously, or 0 for the default val=
ue
>                    as defined in Documentation/trace/fprobe.rst

[Severity: Low]
Should the MAXACTIVE glossary entry be removed along with [MAXACTIVE] from
the synopsis?

trace_fprobe_create_internal() rejects any character after 'f' other than
':' or NUL with -EINVAL, and Documentation/trace/fprobe.rst no longer
defines a MAXACTIVE default.

> =20
> + SYM            : Function name (or entry in a comma-separated list).
> +                  - Entries prefixed with "!" are exclusions.

[Severity: Medium]
Does trace_fprobe_verify_target() in kernel/trace/trace_fprobe.c still
ignore tf->filter and tf->nofilter?

Commit "tracing/fprobe: Support comma-separated symbols and :entry/:exit"
updated __register_trace_fprobe() to pass tf->filter and tf->nofilter to
register_fprobe(), but trace_fprobe_verify_target() still calls
fprobe_count_ips_from_filter(tf->symbol, NULL).

When an event's !-exclusions eliminate all matched symbols (for example,
vfs_read,!vfs_read), verification passes because filter_match_callback()
only applies exclusions via match->notfilter.  The broken event is
registered in dynamic_events and then fails with -ENOENT when enabled.

> +                  - ":entry" suffix probes entry of given symbols (defau=
lt).

[Severity: Medium]
Can an explicit :entry suffix combined with $retval silently register an
:exit probe instead of returning -EINVAL?

In kernel/trace/trace_fprobe.c, parse_fprobe_spec() from commit
"tracing/fprobe: Support comma-separated symbols and :entry/:exit" strips
":entry" without recording that entry probing was explicitly requested.

The subsequent $retval scan then sees !*is_return and flips *is_return to
true, so a specification such as "f:ev vfs_read:entry $retval" silently
becomes an :exit probe instead of reporting RETVAL_ON_PROBE.

> +                  - ":exit" suffix probes exit of given symbols.
> +                  - "%return" suffix probes exit of a single symbol.
> + PATTERN        : Function name pattern with wildcards (You can use "*" =
or "?").

[Severity: Low]
Do the updated synopsis and SYM rules match what parse_fprobe_spec() and
trace_fprobe_create_internal() actually accept?

The single-target synopsis omits [:entry|:exit], even though
parse_fprobe_spec() accepts both on single targets, trace_fprobe_show()
prints :exit, and tracefs/README lists :entry|:exit as the primary syntax.

The same line pairs optional [:[GRP1/][EVENT1]] with (SYM|PATTERN),
implying EVENT1 is optional for wildcards, which contradicts the EVENT1
note below and trace_fprobe_create_internal() rejecting has_wildcard()
without an event name.

The multiple-function line omits PATTERN even though
glob_match_comma_list() matches every include and !-exclude entry with
glob_match().  The SYM description also says %return is only for a single
symbol, whereas parse_fprobe_spec() accepts it on a single wildcard
pattern and only rejects commas.

Finally, the !-exclusion note does not mention that exclusions are only
parsed in comma-separated lists and require at least one positive
non-excluded entry.

>   FETCHARGS      : Arguments. Each probe can have up to 128 args.
>    ARG           : Fetch "ARG" function argument using BTF (only for func=
tion
>                    entry or tracepoint.) (\*1)

[Severity: Low]
Should the ARG description and BTF arguments section note that BTF
arguments are rejected for list and wildcard fprobes?

Commit "tracing/fprobe: Support comma-separated symbols and :entry/:exit"
leaves ctx->funcname NULL in trace_fprobe_create_internal() whenever a
filter, nofilter, or wildcard is present.  query_btf_context() and
parse_btf_arg() then reject named BTF arguments and $arg* with -EINVAL.

[Severity: Low]
Does the Usage examples section further down in
Documentation/trace/fprobetrace.rst still show stale dynamic_events
output?

Commit "tracing/fprobe: Support comma-separated symbols and :entry/:exit"
changed trace_fprobe_show() to always print :exit for return fprobes, but
the example still shows:

  f:fprobes/vfs_read__exit vfs_read%return arg1=3D$retval

instead of vfs_read:exit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101093422.1854=
878-1-congnt264@gmail.com?part=3D4
