Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689209;
	b=B4RY6zxniJIRbdneZYyM/fbvkdZfEcRQRfVp0nv3gk4zA1X4lR/R/nQTqC1caBui3SUq
	 Rl2ZBcfuX59y7T/aiGK+V0Evw88KdpU9qF+yfq6y6BsGtqOMb3POEL2BbnM8Er3VYAgKg
	 LjXUQruSKXIxuX91tAHpV7eOOmmCI+iBPUWgm33oxo2oI5AQHBL4Lh6CK20vaoiXM9xfg
	 coItq8mygIQN/lhaK6tqB8oeHqUY2MMPJMixhE0oajx/3Hqlf/9yxlOXETaO/14P5aaH+
	 av+wIAH0t7UUQugMt/1ugBZ67YF+AEdaZUNoMV/gtFqTMx6Ex+5wakZa46rL5d5Tq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=scA5e9Rt+UIXS1oOiiYclQoKlrdVKBHbvjvKxlfipso=;
	b=2534+ZRRfe7KSug6Rf+wpkCiyZK1FF2+sFsbXvimkT71cAD9NtHZp6APDnEtjPX1kTWG
	 dhYCGDdyzXbbKvusIGV7RJ4PoHF3jiZ9y1j/thVYh7yMS3hPENxd+ukY2rBYLqxdPLsMr
	 pOet+h5Z+x7N9fhPpGaDZSkM4ETkcH0ez0GAKN1IdOhTYLHmEDn9UJH6Uh7w7D//lJh0L
	 Nphh9RneIX5Mc17yF+v3MHncESEDGD/0KCa+2YK5vBsjdatOXgsKn6nNFqraZzWaYMqhF
	 +FAd04Aklibx6HsTV75QXP+bIJpl/xbLGOOqGn0uREWE09QeCnhJB0+HOoTS0tOFLSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bic90DYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120FE606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bic90DYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58651F00936;
	Tue,  8 Dec 2026 00:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689208;
	bh=scA5e9Rt+UIXS1oOiiYclQoKlrdVKBHbvjvKxlfipso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bic90DYkJGaXiTlEhJSScUnLIl7SNvJ2IfHe3EuB3Gy8aVI57PcleqdjolVCKo48U
	 wPkpDQszM98NL02YPYVpL17e5qyz7eCT/cEKH3Tp8IuJ7oSBnSPLXEcvJNPLZCbwjH
	 GFmwPoKK5j5gqORtlKPoWGxCUmG+eqPYnfKNoXtRw8WUr/JwUmUGdqcy4s46js8ueB
	 tBPU21l3rJ1viQUCu7uAewZ7F3b+oL8liJ7Td0uiteVbgMKggg5aDtP3bUc1++x8wV
	 tRm7SdOPlJNK7IIRebE2ClygtXiK+ZSXehu6wCcnk3ckJ+JgBqjf+1pO0Dk/GrhbKQ
	 ExETyBhl5VqYw==
Message-ID: <sashiko-outbox-255459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 32/40] timekeeping: Use scoped_guard() in auxiliary
 clock management functions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-32-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-32-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:20:08 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] timekeeping: tk_offsets.clock_was_set_seq incremented outside
  tk_core.seq
--

commit df08e536315a082926d804d0a75062b991be7874
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Use scoped_guard() in auxiliary clock management functions

This commit replaces guard(raw_spinlock_irq) with scoped_guard() in
aux_clock_set(), aux_clock_enable(), and aux_clock_disable() so that
subsequent changes can run code after releasing tk_core_lock.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 035e211008ff7..3e65bfa4f1629 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
> @@ -3744,33 +3744,35 @@ static int aux_clock_set(const clockid_t id, cons=
t struct timespec64 *tnew)
[ ... ]
> +		timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
> +	}
> =20
> -	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
>  	return 0;
>  }

[Severity: Medium]
Can timekeeping_update_from_shadow() race on tk_offsets.clock_was_set_seq
when called for an auxiliary timekeeper?

aux_clock_set() (as well as aux_clock_enable() and aux_clock_disable())
passes TK_UPDATE_ALL, which includes TK_CLOCK_WAS_SET.  Inside
timekeeping_update_from_shadow(), write_seqcount_begin(&tkd->seq) acquires
aux_tkd->seq rather than tk_core.seq.

tk_aux_update_core_mono_conv() briefly acquires and releases tk_core.seq,
and tk_offsets.clock_was_set_seq++ then executes outside tk_core.seq.
Because clock_was_set_seq shares the 64-bit clock_seq union in tk_offsets,
this races with lockless readers protected by tk_core.seq:

CPU0                               CPU1
aux_clock_set()
  timekeeping_update_from_shadow()
    write_seqcount_begin(&aux_tkd->seq)
    tk_aux_update_core_mono_conv()
      write_seqcount_begin(&tk_core.seq)
      ...
      write_seqcount_end(&tk_core.seq)
                                   hrtimer_interrupt()
                                     ktime_get_update_offsets_now()
                                       read_seqcount_begin(&tk_core.seq)
    tk_offsets.clock_was_set_seq++;    if (clock_seq !=3D
                                           tk_offsets.clock_seq)
                                         *tko =3D tk_offsets; <-- data race
                                       read_seqcount_retry(&tk_core.seq, se=
q)

This causes a data race on tk_offsets and can tear the 64-bit clock_seq load
on 32-bit architectures or produce an inconsistent check and copy.

ktime_get_snapshot_id() and get_device_system_crosststamp() also read
tk_offsets.clock_was_set_seq under tkd->seq, racing with writers on other
timekeepers.

This was introduced earlier in the series by commit "timekeeping: Move the
clock_was_set sequence into tk_clock_offsets".  Should
tk_offsets.clock_was_set_seq++ be restricted to the core timekeeper branch =
or
updated under tk_core.seq?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D32
