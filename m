Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267060;
	b=nNecrNGgENSaM87UAIlCKBg8UYfvq7sCb0n6bYUAcgOR0zhddOzRo671JEmjSntPCeMA
	 BWdCM0hRc2Yckn62o8WM/+tTrS2lJ/8qY9EwLcQAC88F5GYfcM+dBuLajeWtzq/Y4DSRY
	 sPt2DbhTt4P/JLhqxSgk9239jX6Lki1ww6bYAuZOdvcHaj6qM8iFIN9NGm00j1KX+NWNb
	 m0vhzlb4D+PnIhArYmINRg+Z28A1ZPU+9yhY7XduLy0IJHwGAsMll9FlTRRHsKTz5sroW
	 dalACxck262p7WB9idJaYpesUNtu0xLQojtLlpNKj7diYzds9efwXgOZJWUk9IVXv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eVv8BWhKDSTRFRFxCu9z9e8qAWCQpgcjUzC1Gurl7KE=;
	b=zC+pr4l6+xvBOZ4qNRkSliNkwADmzkspuGxB20EiOjZfh7uc5gXB9Tng9T4p+uyTxXJs
	 YnrMIHw2g/F5C5SmfqAoMjMpVmid6SvO4QEYaoIgF0niL/Yeti4W3gKWvUJQIipmV3b7f
	 EnOA++9ie8pUBuSnwXKh3uRF3biz/zAYJk/BrQ+otogWIxXYzIzX6VNdyfbjF7HJoCSTi
	 XFinJ0tJeyj6NIDyFgIm3e17vYvcknfQfivsHoDGpTO1r9nuoH9uOcmzX28Gx5V1cSH9J
	 w2qvId9KWa+X7GgybxxRH6YnjIDD3GrF66P+ZIwlkmZvzU5fkyPlMR8Ds1RrWlzhWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAjZKhmK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE37B606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAjZKhmK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965651F01564;
	Mon, 14 Dec 2026 16:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267060;
	bh=eVv8BWhKDSTRFRFxCu9z9e8qAWCQpgcjUzC1Gurl7KE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAjZKhmKQKFgTZPBfZGYfgj5NnqXNmqPEG3aYDN9AJzr9OoGmov+O0ZtTtg1LQ9Cv
	 Ofk+QDzK9GK8qkQiXLhNHdBAPuiByl1kxDL2JAVfPLf+iPjrjR6QqAwDOhJHGnVviN
	 5M/x4GlAHWv4gXsp4V1XqW+0wGFvDO7lxq6jNqLirvpCQ41H63gXOFdoD3VaE/9GiN
	 sdFw31t09shYV4RNuTEKMYdqh4sdaSV+uIXTB2A/eAcY14VQyA3SQXrz2wF1ohtmUi
	 lj6vlmvpTOgejss4PZQ89UvbW7RNbIU8qMGOO/v1Li0E6GolXbGGILhWg1mBFUNSb3
	 aqxIiVcdrsn7Q==
Message-ID: <sashiko-outbox-269055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 02/15] rv: Fix ha_monitor timer and invariant
 underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <fa2743507eea91d939ef2d82065bbeb0b4e80f3c.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <fa2743507eea91d939ef2d82065bbeb0b4e80f3c.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:51:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] rv: ha_check_invariant_jiffy() short-circuits store =3D=3D now when
  expire is 0
- [Low] rv: commit message misstates pre-patch
  ha_check_invariant_jiffy() behavior
--

commit c8898e8ed6c491b8cbbceb2849c5ad2fef9eb24b
Author: Wen Yang <wen.yang@linux.dev>

rv: Fix ha_monitor timer and invariant underflow

This patch clamps the remaining timer duration to zero in
ha_start_timer_ns() and ha_start_timer_jiffy() and rewrites the
timestamp comparisons in ha_check_invariant_ns() and
ha_check_invariant_jiffy() to avoid unsigned underflow.

> ha_check_invariant_ns() and ha_check_invariant_jiffy() subtract expire
> from the current time, which underflows when the system uptime is still
> below expire (a monitor armed early in boot with a large budget),
> reporting a false violation.

[Severity: Low]
Is this description accurate for ha_check_invariant_jiffy()?

Before this patch, ha_check_invariant_jiffy() used
time_after64(store, get_jiffies_64() - expire_jiffy), which evaluates
((__s64)((now - expire_jiffy) - store) < 0).  In 64-bit modular
arithmetic, wraparound of now - expire_jiffy cancels out against store.

Uptime below expire_jiffy therefore did not cause a false violation for
any expire_jiffy <=3D S64_MAX.  What this change actually alters is signed
overflow for expire_jiffy > S64_MAX and the handling of
ENV_INVALID_VALUE.

> diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
> index ae739c8d82e6f..58a2e6f8dbad6 100644
> --- a/include/rv/ha_monitor.h
> +++ b/include/rv/ha_monitor.h

[ ... ]

> @@ -399,7 +401,10 @@ static inline void ha_reset_clk_jiffy(struct ha_moni=
tor *ha_mon, enum envs env)
>  static inline bool ha_check_invariant_jiffy(struct ha_monitor *ha_mon, e=
num envs env,
>  					    u64 time_ns, u64 expire_jiffy)
>  {
> -	return time_after64(READ_ONCE(ha_mon->env_store[env]), get_jiffies_64()=
 - expire_jiffy);
> +	u64 store =3D READ_ONCE(ha_mon->env_store[env]);
> +	u64 now =3D get_jiffies_64();
> +
> +	return store >=3D now || now - store < expire_jiffy;
>  }

[Severity: Low]
Does store >=3D now regress the expire_jiffy =3D=3D 0 case when store =3D=
=3D now?

Previously, time_after64(now, now - 0) returned false, enforcing strict
now - store < expire_jiffy, while store >=3D now short-circuits to true.
With threshold_jiffies set to 0 in the stall monitor, same-jiffy
transitions miss violations and ha_timer_stale() drops the timer.

Using store > now instead still avoids unsigned underflow and accepts
ENV_INVALID_VALUE while preserving the strict < check when store =3D=3D now.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D2
