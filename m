Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267145;
	b=oyxM/3h3qjRrZJd9jCig+9OF8UUaV7oErr9SW8OYWRy8+6kfFkv5PhlbspLjA4Ij2vjN
	 T3DcpYM8pqetbXthl9ZSxprpSEc62v6WZvs7FSv8F50Au0yhb9vQc0pDhHtngPwUIr3ga
	 22ZFNErrulW97zWN6tnNQkWaFHKu21O4pI1S7x+gMPKP/aDNyVYx1ZzpULqeKj+BSF+P7
	 ambxnwn6YsryVy6ixvcWLoeMHYvgkqM+fI9cnz7p0vqbSNg/LzKVYFiHaMMrKqDKDJdWW
	 D4jmfvSU0T1BT3P4rc0FJZbuouCVm0kf3wBNaiC5+YdebZ3NYmq1HNJ3P2xZ3sHSdDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DM7xnyp3vKRF1qAzwLwf+3D+wRbp++IwVhry0QGzzVs=;
	b=A21n/wIAUu5DA/PGFAKtJBLuqe7Cmbh/Q/tEr+Qf1LC1fTLbBpCfD20JZfSVkInAHxwL
	 ty/0TcB9MfOrGXy/Q8zjx7pG/MZ9ttN4YHA4bYxRUOOYO5sMfFwJo7/Az7WJpF2fH7ctx
	 Ro/4ZvjMjoKYNsqRc+NQb67Q0E3gfwl+7JF9VUc1CK3psbCwE8m5by28u3wM2JXjs7lON
	 AJzxZrsh1C/40y5Lg8sFpLuZSI1Za/N0hAFkhVn81BOeNbwg36Ow5X9BF3wzpk7Q3iZIB
	 a6TkD6lr2/Y+oOupxCajCmkwybE4PV8LkPdRe+YTuNnYHx/YpQ4p9U97jicht34mA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4u6f29H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE69606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4u6f29H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2691F00936;
	Mon, 14 Dec 2026 16:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267145;
	bh=DM7xnyp3vKRF1qAzwLwf+3D+wRbp++IwVhry0QGzzVs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F4u6f29HSLfIL1/6zN4fWIqgBtdKlAagsDPfXIlJ+QKObOvcd4tFjObuDIur0WWgA
	 5yKNI6wv+dMfqTmOT+P3UQfcdDY/McwDazRpbc0i+jfTRB5o8cPUHQ0r813jyfynhd
	 T25NQM1LvWw+F2jUzUoKpulWRgx3r7oWS9DjKwWf9Q5QW0kvYUGkIa4uTcI9p+y7nt
	 MpS+y9c/jZFai8auxR8TL/OZlChbFU/YwjwjFItN8lADMH8xb/lWVVuFAt9Rp8rNr9
	 w5aDf5ROfHQrNGvJ4N9cSsNNwCDy608fgKzsF2GpgXN5rtrrt0Q6tLyQYId2Ep6pUQ
	 cJsxmu5RspMbw==
Message-ID: <sashiko-outbox-269057@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 03/15] rv: Force environment reset action on HA
 monitor start
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <dcf50783415d0a6b1caeb26e0b173b2a65b4d3fa.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <dcf50783415d0a6b1caeb26e0b173b2a65b4d3fa.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:52:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rv: ha_monitor_reset_all_stored() calls ha_get_ns() under
  HA_NO_RESET
- [Low] rv: dead ha_monitor_env_invalid() checks left after startup env
  reset
--

commit 23a97d7bfc899d9ad0374e343742e39be7398a10
Author: Gabriele Monaco <gmonaco@redhat.com>

rv: Force environment reset action on HA monitor start

This commit changes ha_monitor_reset_all_stored() to call ha_reset_env()
for each stored environment variable instead of writing ENV_INVALID_VALUE,
and adds HA_NO_RESET to stub ha_reset_env() for monitors without stored
variables.

> diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
> index 58a2e6f8dbad6..cc5cdec662911 100644
> --- a/include/rv/ha_monitor.h
> +++ b/include/rv/ha_monitor.h

[ ... ]

> @@ -171,14 +172,19 @@ static inline bool ha_verify_invariants(struct ha_m=
onitor *ha_mon,
>  					enum states next_state,
>  					u64 time_ns);
>  #endif
> +#ifdef HA_NO_RESET
> +static void ha_reset_env(struct ha_monitor *ha_mon, enum envs env, u64 t=
ime_ns) { }
> +#endif
> =20
>  /*
>   * ha_monitor_reset_all_stored - reset all environment variables in the =
monitor
>   */
>  static inline void ha_monitor_reset_all_stored(struct ha_monitor *ha_mon)
>  {
> +	u64 time_ns =3D ha_get_ns();

[Severity: Low]
Does ha_monitor_reset_all_stored() still call ktime_get_ns() when both
HA_NO_RESET and HA_CLK_NS are defined?

dot2c.py emits HA_CLK_NS for any time-unit variable and HA_NO_RESET
independently when no variables are stored.  In that case ENV_MAX_STORED
is 0, so the loop does nothing, yet ha_get_ns() still expands to a
ktime_get_ns() call whose result is discarded.

Guarding ha_monitor_reset_all_stored() (and the ha_reset_env()
declaration) with #ifndef HA_NO_RESET and providing an empty static
inline stub in the #else branch would avoid both the wasted clock read
and the non-inline static ha_reset_env() stub in the header.

> =20
>  	for (int i =3D 0; i < ENV_MAX_STORED; i++)
> -		WRITE_ONCE(ha_mon->env_store[i], ENV_INVALID_VALUE);
> +		ha_reset_env(ha_mon, i, time_ns);
>  }

[Severity: Low]
Can ha_monitor_env_invalid() and its callers now be removed?

ha_monitor_reset_all_stored() was the only place writing
ENV_INVALID_VALUE into env_store[], so ha_monitor_env_invalid() is now
always false.  That leaves dead checks in ha_invariant_passed_ns(),
ha_invariant_passed_jiffy(), and Dot2k.__format_guard_rules() in dot2k.py.

The comment above ENV_INVALID_VALUE in include/rv/ha_monitor.h
("Environment storage before being reset") is also now stale, though
ENV_INVALID_VALUE is still used as the fallback return value of
ha_get_env().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D3
