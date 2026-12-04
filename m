Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347014;
	b=hQrxRwCbGjgJwQV1McBA9HG7rJqSV6WT06cliGyPOu2aKVDuO++XzvDvrkUfkUJmQmW0
	 Rhtmr7DW3IThKip0IaqWy51WQGIIE005vf+9B/zGrTzlmFTV5OeUg94V9pEr1RUfQiXP2
	 25AePRn8vhQL9QHMOZOaOg0KS6xAro7O1PqeIwBRaD6Sr5bv2ET5BRrnmXHETccLyBww3
	 rMWdaCQvrajmEwZtSsjeD0xqhbCzHYz2e56t20ozavliRbih5ZaMYkRMSm8Cf8jV18ebI
	 Ny3isKJwLsH7+SRSsJfNVv2eu4HK92snWNxe4SNPjIagUM96gAWTsZ2wBWBt/iNqGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347014;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KrlDqEgICXJRwjovR1me23Z9ujg0NlhjwcafKoQOBLM=;
	b=AM7dbWDgL43+Sjs8aB/GmQB57TAq4oxI6JfgwScZuuEiJTS1OeDJL6/lZidzXdaJe8Mr
	 D15TGxxHtpeu5bW5mu3Ss87q1Mggu4DL/6Qg1wirIPSHTai/hwDED4UR5fe1JD0tBRdu4
	 QoBfEIEJoQDU5NlDnUsS5kXpyk1AQcQ8CTHrDXoNlCYER3Z7ijd+ngGUYpN1vGwcTMg0C
	 Zt1FytU0+WS1/8nV8v/6zQgGBxFdwgXyTPwGsRieupZZFj0oovNyHqN8ficWSQFcjgcvv
	 8ax8cmtsUAtVnA9S9kBHy3Abbt+4mV5DOP8CF2fAXYFDmpm8IJr1nNWph1jsgbwLFuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6FKRbus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33704606A322;
	Fri,  4 Dec 2026 01:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6FKRbus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FC151F000C2;
	Fri,  4 Dec 2026 01:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347013;
	bh=KrlDqEgICXJRwjovR1me23Z9ujg0NlhjwcafKoQOBLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6FKRbuslJK1y/+WwvoHXVjJr9uUKnHQm4Oag2KfQueHFYbAsbGyu5CWVARAv3gIL
	 9kgriT+XowXsy6A43YgQyrIE1Ktm3goDXWJ+jH4MjCnZK41I+9sMSKKsyg1Ih4up8X
	 W0bs7TE9RnwChnLQFdXbU2BbIwdsQjX7A+IhP/SnQ/7gnMDtMRGWNKpKPlXcfg/z4v
	 Oi9TQwf2M7WqMVcI2JEsDyZvKkmPAKKGdIqjwKTQHgk084LbWI/c2J4LBJ/YwJX1bv
	 2mblEny4SSyfzIjxBT0uUxSuLgX5rxrndbECny5V/4lUAqldS6C14+MpXu9lCxCg87
	 k3+OZm/rq7qyQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v21 08/11] tracing/wprobe: Add set_wprobe and clear_wprobe event triggers
Date: Fri, 04 Dec 2026 10:16:51 +0900
Message-ID: <undine-1796347011107406018-506afe3ef9486170@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-243489@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org> <20261130020252.32126-9-mhiramat@kernel.org> <sashiko-outbox-243489@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi,

On Mon, 30 Nov 2026, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does removing the last trigger after a set_wprobe trigger has fired leave
> tw->bp_event armed and the wprobe event enabled?
>
> When set_wprobe fires, wprobe_trigger() clears
> EVENT_FILE_FL_SOFT_DISABLED_BIT on wprobe_data->file->flags.  If the last
> trigger is removed while the watchpoint is still set,
> trace_event_enable_disable(wprobe_data->file, 0, 1) decrements
> file->sm_ref to 0, but __ftrace_event_enable_disable() only unregisters
> the event when EVENT_FILE_FL_SOFT_DISABLED is set:
> ...
> As a result, disable_trace_wprobe() and __unregister_trace_wprobe() are
> skipped, leaving tw->bp_event active in CPU debug registers on the captured
> address and leaving the wprobe event hard-enabled (so deleting the wprobe
> or attaching new triggers fails with -EBUSY).  Setting
> EVENT_FILE_FL_SOFT_DISABLED_BIT on wprobe_data->file->flags in the final
> tw->trigger_ref == 0 teardown path before trace_event_enable_disable()
> would ensure the wprobe is unregistered.

Hmm indeed. Unlike enable_event triggers, wprobe occupies scarce global
hardware debug registers. Leaving it armed after the last trigger is
removed also breaks re-attaching a new set_wprobe trigger or deleting the
wprobe event.

To fix it, on final trigger removal (tw->trigger_ref == 0) in
wprobe_trigger_free(), I will set EVENT_FILE_FL_SOFT_DISABLED_BIT before
calling trace_event_enable_disable(wprobe_data->file, 0, 1) so the wprobe
is force-disabled and its hardware debug registers are released.
This force-disable behavior will be documented.

> [Severity: Medium]
> Can a wprobe already managed by triggers in one trace instance still be
> enabled from another trace instance?
>
> wprobe_trigger_cmd_parse() checks tw->trigger_ref and
> trace_probe_is_enabled() when attaching a trigger, but
> enable_trace_wprobe() does not check tw->trigger_ref.  If a user attaches a
> trigger in instance A and then enables the same wprobe in instance B,
> enable_trace_wprobe() links instance B's trace_event_file onto tw->tp.
> When the triggers in instance A are later removed,
> disable_trace_wprobe() sees !trace_probe_has_single_file(tp) and skips
> __unregister_trace_wprobe(), leaving tw->addr at the trigger-modified
> address instead of restoring tw->orig_addr.

OK, I will make enable_trace_wprobe() returns -EBUSY if 
tw->trigger_ref > 0 in instance B. (The first trigger enters
enable_trace_wprobe() before incrementing tw->trigger_ref, and latter
one in the same instance only bump sm_ref without invoking
TRACE_REG_REGISTER again.)

Thank you,
Masami


