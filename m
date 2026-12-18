Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618152;
	b=n5Y/A2CxKVMY4VkdStd0Eh76xoESbvEmxXegt8Gen+nxVIUe4SFKTK1MclhKvOV0ahcD
	 UvX78g46r4tds8VkE2J6h4xNoCsESP+SPguzHAV/3uI8g0UrWvo/GRPDxCMkPvKjaaCFy
	 5/SKK5y5ZJa0mz3sYEA4MIjuUInGjF0NT1SXvhENCgZSPGyZrFE39ERSpaa4JEoug+nHM
	 TiYqk+TzIfGn7/ZmpJvSMge2KAyyuIwQQ/xXtrj6kLhzjt1qBBPcT69SDpm7qiK5orqPo
	 bSbLxzOwRsJ+8GrrbTedabWJh7rsDDsAJZHUTHb5E4VRrB7joYfRP/gnkJVGAj9f+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AARS/lkTUETtWL3WF35rpN5FnB/aCXuNwyDNT4NY0MQ=;
	b=ro7AxeLZyZUmDzDDMdwWQbJnnMptW7MLYmOuKVwDmqCML6p1Ds1ja8+DGnAXisebravh
	 ZQ6+nndF2e3eD8mDCvqGLNZdRhCRCSrMitAiJrtNgdOvSj4qq4txGMObuwX36MK7g8MOg
	 rL4rQBBunf0MLTdSC1qcFFn83NzY06hfsbeAfxjusfjE59UTAu3GR+vuj7SmoLUdL+HeV
	 y6G+s2kG/sOPROUqUShRruXXNTbyUntgWYahiT7iv7PIBt6AQ7GOze8B76nwYfyGbSnxl
	 MvDISTDk1L8QbWTE3Y7eCfLXGcUnSJkhctXv9TDeUt7oAS9s5DTVhLHYvUBpioZDwDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISbbKubc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BEC606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISbbKubc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FDFE1F000D9;
	Fri, 18 Dec 2026 18:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618152;
	bh=AARS/lkTUETtWL3WF35rpN5FnB/aCXuNwyDNT4NY0MQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ISbbKubc3C58BH2fe6PMY27dCrrw4rNeOsZVDW6/bPk6b3dE4kX6xc6vtc13C3T8d
	 ufScc7dhjoYqqczWfJWA4c8vGPmQQdIN5opBa9IvXr5AJm5dTEVL3lBRO55nUpRueh
	 YbpmKhYIDxSwaSHRbmRkoqod8TdIa7AjdtDMPF8oEhxIzgOJScqKTixiiX9ejjCSXv
	 3cL+L9n6+sYk51Qw4GmeE+5EkZF3niSPWItUTFTjvVwCnKWZXJxg7r+lHx5+YLzoVr
	 RGRhUN8nuyuq7OpyzukYtbUzUeLL/PmFijCIsxuKex27AKTJvUkkacioPqziFjsZCh
	 qp7AkLhyA7oAQ==
Message-ID: <sashiko-outbox-278378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] selftests/ftrace: Add concurrent static_call and
 jump_label batch test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218-tracepoint-batch-v4-7-332f72c47853@gmail.com>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
 <20261218-tracepoint-batch-v4-7-332f72c47853@gmail.com>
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
Date: Fri, 18 Dec 2026 18:22:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/ftrace: asymmetric 6-iteration loops fail to
  overlap batch workers
- [Low] selftests/ftrace: awk $NF class filter mismatches
  ddebug_proc_show() output
- [Low] selftests/ftrace: fallback dd_prefix awk scan exits early on
  slashless paths
--

commit a55b1b91d94f42200e56553492cb661f19383b59
Author: Jim Cromie <jim.cromie@gmail.com>

selftests/ftrace: Add concurrent static_call and jump_label batch test

This commit adds an ftrace selftest that runs mass set_event and
function_graph updates concurrently with dynamic_debug toggling, and enables
CONFIG_DYNAMIC_DEBUG in the ftrace selftest config.

> diff --git a/tools/testing/selftests/ftrace/test.d/event/event-batch-race=
.tc b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
> new file mode 100644
> index 0000000000000..7d5a315b3928e
> --- /dev/null
> +++ b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
> @@ -0,0 +1,113 @@

[ ... ]

> +if [ -z "$dd_prefix" ]; then
> +	dd_prefix=3D$(awk '!/^#/ && $NF !~ /^class:/ {
> +		sub(/:.*/, "", $1); sub(/[^\/]+$/, "", $1); print $1; exit
> +	}' "$DD_CTL")
> +fi
> +if [ -z "$dd_prefix" ]; then
> +	echo "no dynamic_debug callsites"
> +	exit_unsupported
> +fi

[Severity: Low]
Can this fallback skip the test prematurely if the first matching entry in
/proc/dynamic_debug/control has no directory separator?

When a filename has no slash, sub(/[^\/]+$/, "", $1) reduces $1 to an empty
string, and awk prints it and exits without scanning later entries.  The
empty dd_prefix then triggers exit_unsupported even when subsequent
callsites have a valid directory prefix.  Guarding the print and exit with
if ($1 !=3D "") would let the scan continue.

> +
> +saved_dd=3D$(awk -v pfx=3D"$dd_prefix" '
> +	!/^#/ && index($1, pfx) =3D=3D 1 && $3 ~ /p/ && $NF !~ /^class:/ {
> +		print "file " $1 " +p"
> +	}' "$DD_CTL")

[Severity: Low]
Does filtering default-class callsites with $NF !~ /^class:/ (here and in
the dd_prefix scans above) mismatch ddebug_proc_show()?

lib/dynamic_debug.c:ddebug_proc_show() {
	...
	seq_escape_str(m, dp->format, ESCAPE_SPACE, "\t\r\n\"");
	seq_putc(m, '"');

	if (dp->class_id !=3D _DPRINTK_CLASS_DFLT) {
		class =3D ddebug_class_name(iter, dp);
		if (class)
			seq_printf(m, " class:%s", class);
		else
			seq_printf(m, " class unknown, _id:%d", dp->class_id);
	}
	seq_putc(m, '\n');
}

Because ESCAPE_SPACE leaves literal spaces unescaped, a default-class
format string ending in a space-separated class:... token is omitted from
saved_dd and left disabled after cleanup.

Conversely, an unknown-class entry ends in _id:<id> and is falsely treated
as a default-class site.  Matching lines that end with a closing quote
(/"$/) would identify default-class callsites accurately.

[ ... ]

> +(
> +	i=3D0
> +	while [ "$i" -lt 6 ]; do
> +		echo '*:*' > set_event
> +		echo > set_event
> +		echo function_graph > current_tracer
> +		echo nop > current_tracer
> +		i=3D$((i + 1))
> +	done
> +) &
> +pid_sc=3D$!
> +
> +(
> +	i=3D0
> +	while [ "$i" -lt 6 ]; do
> +		echo "file ${dd_prefix}* +p" > "$DD_CTL"
> +		echo "file ${dd_prefix}* -p" > "$DD_CTL"
> +		i=3D$((i + 1))
> +	done
> +) &
> +pid_dd=3D$!

[Severity: Medium]
Can the fixed 6-iteration loops in pid_sc and pid_dd fail to overlap
because of the runtime asymmetry between the two workers?

Each pid_dd iteration makes two writes for a single directory prefix, each
handled in one static_key_batch in ddebug_exec_queries(), so all 6
iterations finish quickly.

Each pid_sc iteration enables and clears all events (multiple
tracepoint_batch flushes with RCU waits plus unbatched events) and then
toggles function_graph, which patches traceable functions and calls
static_call_update() in ftrace_graph_enable_direct().

As a result, pid_dd can exit while pid_sc is still in its first set_event
pass, leaving function_graph and the remaining set_event iterations to run
without concurrent static_key_batch() activity and letting the test pass
without exercising the intended race.

Running set_event and function_graph sequentially in pid_sc also prevents
static_call_batch() and static_call_update() from overlapping with each
other.  Looping pid_dd until pid_sc finishes, and running function_graph
in a separate worker, would keep the paths overlapping throughout the test.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tracepoint=
-batch-v4-0-332f72c47853@gmail.com?part=3D7
