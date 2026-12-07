Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605039;
	b=EiiPh0vU0ob6yqJCT3xnKB1Dz9864DFfswoz5xLux2qeL3h0PkaMpueWEsMZmyP83PN+
	 V3kKQGLAe2cGRhBAEVUmw9nzIXvg2+2iFDNGeMQcuyacdoBXJJfYBDSOyF6Ivjd0fnBsB
	 bbMMeSNOC+bmABnxrCzk5RzzoJeKi6NG9khp6wI/vAank3ibWBicoNWkglED79tLYyRt5
	 7Vc8yfazkIHYEY7wr0V089WmG2zEQfHvHku1IwcxKQoDsNE2QYidyTgsfZqF8dGJarJBi
	 PVGw7TnqVX6CsVkCwOX+IFyYzvgw8NPD+JIDLp9sftS2QINrFRbQq7b6rTXWrLK/qCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ig8Yi7JcoHf8nZF6VrL5K9TOEwwRiDG/eKyh8Xx0yW4=;
	b=YsbMDWV266Vy/dEEZMEK3YPoqkTWHXW3KEoTZ4VTlmeYaLC4Gzxuj3+j183IJDdY8MaV
	 CCi574f+8nYaXBjcKY/Tt1DvIkrMeXih5YhxbPeVlp+uzO6Mn5+V4LGpgH9aQlgFCyFBP
	 b6pkkxNsqIeExfqZoKwrE1u6LGOGQ9xqH58m/7jKm4SzIsPdLz5+P4G1ulTM2vEUg8W9i
	 W3mDpiE4EhBPLyyQ0Ada4beJ8VXgYf3AjWb5QkkzGaILqd2CCMbNObMab5LHq1+Ei69fB
	 Jg920nFtIim+URn0kxWzi26uMtX58fOiUZJNo5En+jVUnthx4iW0LmlQ3v2uG705Dng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBvFROUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6B1606A31F;
	Mon,  7 Dec 2026 00:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBvFROUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75CD21F00936;
	Mon,  7 Dec 2026 00:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605039;
	bh=Ig8Yi7JcoHf8nZF6VrL5K9TOEwwRiDG/eKyh8Xx0yW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YBvFROUijEOmxV1Qrsd86g801/Y8r9X9llkywdRJKY/0Z2lIXgQ2gOQc4fWJYEOYu
	 7+KRR6cMHEfCuxuzAqpPeJG1aVyvpk+v80TVdsL/tcgF60IP7cBOo5Y1Sh3RGZwkRB
	 AlmqV+iVkd4iFqeFlptt7Pi/amqqwiytAY71kVo54IN+r1PJWNKKTITGen7Q3i/jyo
	 jZc8w0fAPbnzy+G0+jt6CFN37zca8EQhDAg7iasX2WbtfDNkMpzVOwkqPGw5ZT4EbY
	 SrT3jBTcW3LsKakSVdeb3nX6IufkHDN5+UxZ8bLj8gXJH5z1Y+YSWQa21w2RZCdF5a
	 Y+OJmkOMGC7EA==
Message-ID: <sashiko-outbox-253075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Reject event references on coming modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <1796591148.1.3519.0@kernel.org>
References: <20261204130200.15208-1-mason@kernel.org>
 <20261206143426.6f1d5b35@gandalf.local.home>
 <1796591148.1.3519.0@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 00:57:16 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] tracing: missing Signed-off-by trailer in commit message
- [Medium] tracing: try_module_get_live() leaves sibling callers and
  core UAF unfixed
- [Low] tracing: raw email reply format and incomplete commit changelog
- [Low] module: try_module_get_live() naming conflicts with
  module_is_live()
--

commit 18288564cbf4d20252f7a04a3eab4b7f9410b6d7
Author: Chris Mason <mason@kernel.org>

> tracing: Reject event references on coming modules
>
> On Sun, Dec 6, 2026, at 2:34 PM, Steven Rostedt wrote:
> > >  static inline bool trace_event_try_get_ref(struct trace_event_call *=
call)
> > >  {
> > > +   struct module *mod;
> > > +
> > >     if (call->flags & TRACE_EVENT_FL_DYNAMIC)
> > >             return trace_event_dyn_try_get_ref(call);
> > > -   else
> > > -           return try_module_get(call->module);
> >
> > Hmm, isn't this a bug in the module code?
> >
> > I mean really? It's not up to the callers to know the module state to k=
now
> > that it got a reference or not. If it returns true, the caller should
> > assume that the module WILL NOT GO AWAY!
>
> Yeah, it looks like one.  A failed load frees the module without checking=
 for
> references.  Mahanta Jambigi has a patch that waits for them first:
>
> https://lore.kernel.org/all/20261204104104.1711861-1-mjambigi@linux.ibm.c=
om/
>
> The bots tried v3 of that without mine.  If the init function fails, the =
load
> hangs until the perf event is closed.  If the load fails earlier, on a bad
> parameter for example, the use-after-free is still there.  With both patc=
hes,
> neither of these happens, so it looks like we need both.
>
> The check can also move to module.h, so that tracing doesn't have to know=
 the
> module state.  It can't go into try_module_get() itself, because add_disk=
()
> needs that to scan for partitions while a driver is still loading.  This =
tested
> the same:

[Severity: High]
This patch is missing a Signed-off-by: trailer from the author, which is
required by Documentation/process/submitting-patches.rst.

[Severity: Low]
The commit message is formatted as a mailing-list reply rather than a
standalone changelog.  It does not explain the use-after-free when a
MODULE_STATE_COMING module fails to load after trace_module_notify() regist=
ers
its events, nor does it name or describe the new try_module_get_live() help=
er.

> diff --git a/include/linux/module.h b/include/linux/module.h
> index 76f4f35964773..4dd1df232d1c2 100644
> --- a/include/linux/module.h
> +++ b/include/linux/module.h
> @@ -734,6 +734,22 @@ static inline void __module_get(struct module *modul=
e)
> =20
>  #endif /* CONFIG_MODULE_UNLOAD */
> =20
> +/**
> + * try_module_get_live() - take module refcount if the module is live
> + * @module: the module we should check for
> + *
> + * Like try_module_get(), but this also fails for a module that is still=
 being
> + * loaded. A failed load frees the module despite references.
> + *
> + * Returns true if the reference count was successfully incremented.
> + */
> +static inline bool try_module_get_live(struct module *module)
> +{
> +	if (module && module->state !=3D MODULE_STATE_LIVE)
> +		return false;
> +	return try_module_get(module);
> +}

[Severity: Medium]
As reported by Steven Rostedt on v1 [1], does adding an opt-in
try_module_get_live() helper leave the underlying module lifetime bug and
sibling tracing callers exposed?

Both load_module() and do_init_module() free the module on failure without
checking for active references from try_module_get().  Opting only
trace_event_try_get_ref() into try_module_get_live() leaves other tracing
callers on MODULE_STATE_COMING modules vulnerable to a use-after-free.

For example, bpf_event_notify() exposes coming modules to
bpf_get_raw_tracepoint_module(); if parse_args() or mod->init() fails, the
module is freed while the BPF link stays open, and bpf_raw_tp_link_release()
then accesses freed memory.

The same pattern exists in get_modules_for_addrs(),
__find_tracepoint_module_cb(), filter_match_callback(), and
try_module_get_by_name().

[Severity: Low]
Does the name try_module_get_live() conflict with module_is_live() in the
same header?

module_is_live() checks mod->state !=3D MODULE_STATE_GOING, returning true =
for
MODULE_STATE_COMING and MODULE_STATE_UNFORMED, whereas try_module_get_live()
requires MODULE_STATE_LIVE.  A less ambiguous name, or noting the difference
in the kernel-doc, would help avoid caller confusion.

[1] https://lore.kernel.org/r/20261206143426.6f1d5b35@gandalf.local.home

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1796591148.1.3519.0=
@kernel.org?part=3D1
