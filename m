Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267385;
	b=wxTt4UaCR1Z0VLL5EH2AQxwwXKeJjFQbKIGW3LnSvojvtCqmLtj3qCSddRFinQwsmIZd
	 0uM6/eBreVHzJLm2ACnPHhrjQSOogOCztcC4j/bsBqvhaGNH4sImXl+LjMSoHJayD5+Qi
	 xryfM6+HKI3ykfFAwkDUBnnkaZEqiTH0FJpwz3b/hieFdLvwpdAZRGP96UuF1fXMUDIeB
	 SgIlDk2YGJTopsUWkz3SLdKpdBJ/DixKWU56WOa/dG1RxCng1ZRcLIL+3agK9+icS+xNE
	 Kc+6BPOgUhbsuNiF45SCwh03ZYjjEI1qW17Oal+ARvXMenQ5qBsKnYy+jWFXSsmjZ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vvarkPPjEwrAGJXqJeQmTH+434Ryvc8pY+zT4z7bxOY=;
	b=SLZW31IrMTgQIBrp+rdadgZtFHUKRvkAklpk8Y2YIyeJP72tWGF87qQ1eGVZsOKq8I6e
	 xotCg+4LyQuX0RvJ4eU8QVPxD5pvdp/S+hCoA5xsmsixWY7rYuDiB79XYxuuXlbrjdcyn
	 yMJnNyTmxYAIpceWv27KZ0U3clLMW8XbqoF1BErgt/g8rkaiMJXZ6fXirRcVG1VVVQtUq
	 Lsm62jAZuNeXj+0VkqfWHZksNV4rtcFni/wB8otS6stPktP3ZiDebFwhHD+V53VTPDkY8
	 WUZvT2jVONhvSKB+3771YpTcPXiydbwtI5HH8BgkwF0FmkDykDNGINFFPOKHMTq5kig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA28osiP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C680606A331
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mA28osiP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A669B1F00936;
	Mon, 14 Dec 2026 16:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267384;
	bh=vvarkPPjEwrAGJXqJeQmTH+434Ryvc8pY+zT4z7bxOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mA28osiPTEnF4ebuCOcNCMCCeXJpYy9465Q69hjffztIeErIpBOMkcVzPmxSzrGBT
	 a/mkTmGy75ev21ASbqCBwmGneKmjLW4rPom/ydD4i84Gv598KIT49OBBtkkuYF+1UF
	 72zJjUF7z1oYDGHII0FUUaWuHGsnuclG+M5kzibIa6cDPJ/8iBPhRXCBOHxh8hQgmp
	 vrzdF0paApCe7sbQoz7OwY4BZ1a+tlSeh/gqP0zMb908yBy2Jp2EXfswlynTUXOi6I
	 wKos88XpI8dFBX9CQQMN+WHvYFd/kzx96XEx42+qQglh/n8Sbqsaegclf2rQUbkpiQ
	 0DRngLYN8Azvw==
Message-ID: <sashiko-outbox-269068@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/15] rv: Represent uninitialised and dying DA
 monitors
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <c268ae54bfd30593df25d0d4114f79aadd496671.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:56:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] rv: lockless race between curr_state and env_store breaks
  ha_timer_stale()
- [Medium] rv: ha_timer_stale() drops valid timeouts without re-arming
--

commit c9200758ce5bc6b70d1c9301ded30024520a586b
Author: Gabriele Monaco <gmonaco@redhat.com>

rv: Represent uninitialised and dying DA monitors

This commit adds started and dead flags to struct da_monitor to track
timer setup and monitor teardown separately from the monitoring flag, and
adds ha_timer_stale() to filter out stale HA timer callbacks.

> diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
> index 78d1bb80aefd1..ae739c8d82e6f 100644
> --- a/include/rv/ha_monitor.h
> +++ b/include/rv/ha_monitor.h

[ ... ]

> @@ -293,6 +302,21 @@ static bool ha_monitor_handle_constraint(struct da_m=
onitor *da_mon,
>  	return false;
>  }
> =20
> +/* A timer can outlive the session that armed it. */
> +#if HA_TIMER_TYPE !=3D HA_TIMER_NONE
> +static inline bool ha_timer_stale(struct ha_monitor *ha_mon,
> +				  enum states state, u64 time_ns)
> +{
> +	return ha_verify_invariants(ha_mon, state, EVENT_NONE, state, time_ns);
> +}
> +#else
> +static inline bool ha_timer_stale(struct ha_monitor *ha_mon,
> +				  enum states state, u64 time_ns)
> +{
> +	return false;
> +}
> +#endif
> +
>  /*
>   * __ha_monitor_timer_callback - generic callback representation
>   *

[Severity: Medium]
Can ha_timer_stale() silently drop a real timeout without re-arming the
one-shot timer?

In monitors like nomiss (HA_TIMER_WHEEL with nanosecond invariants),
env_store[] uses ktime_get_ns() while ha_start_timer_ns() arms mod_timer()
in jiffies_64.  When the delay is a multiple of TICK_NSEC and jiffies_64
lags ktime_get_ns(), the timer can fire at elapsed time <=3D expire_ns.

The same thing happens with HA_TIMER_HRTIMER when __hrtimer_run_queues()
fires at exact equality (basenow =3D=3D softexpires), because
ha_check_invariant_ns() uses a non-strict <=3D check.

In both cases ha_timer_stale() returns true and
__ha_monitor_timer_callback() returns without reporting or re-arming the
timer, so a genuine timeout violation goes undetected unless a later event
arrives.

[ ... ]

> @@ -317,6 +341,8 @@ static inline void __ha_monitor_timer_callback(struct=
 ha_monitor *ha_mon)
>  		return;
> =20
>  	time_ns =3D ha_get_ns();
> +	if (ha_timer_stale(ha_mon, curr_state, time_ns))
> +		return;
>  	ha_get_env_string(&env_string, ha_mon, time_ns);
>  	ha_react(curr_state, EVENT_NONE, env_string.buffer);
>  	ha_trace_error_env(ha_mon, model_get_state_name(curr_state),

[Severity: Medium]
Can __ha_monitor_timer_callback() race with da_event() and evaluate
ha_timer_stale() on a mismatched curr_state and env_store[]?

da_event() commits next_state via da_state_try_commit() before
da_monitor_event_hook() -> ha_verify_guards() resets env_store[].  Leaving
an invariant state in stall or nomiss keeps the previous cycle's clock, so
re-entering it exposes the new curr_state with the old expired timestamp:

CPU0                                 CPU1
                                     da_event()
                                       da_state_try_commit(&curr_state, ...)
__ha_monitor_timer_callback()
  curr_state =3D smp_load_acquire(...)
  da_monitor_handling_event() -> 1
  ha_timer_stale() -> false  <-- sees old expired env_store[clk]
  ha_react()
  da_monitor_reset()
                                       da_monitor_event_hook()
                                         ha_verify_guards()
                                           ha_reset_env(clk)
                                         ha_setup_invariants()

CPU0 then reports a false-positive timeout and resets the monitor while
CPU1 goes on to arm a new timer on the reset monitor.  The same mismatch
occurs if CPU1 leaves the invariant state and cancels the timer
asynchronously right after CPU0 reads curr_state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D1
