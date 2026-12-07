Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686046;
	b=ZBaOqOCz/ZMWy21aDO4rJCYbhFiy4r5H1aN7kD136wvZOj9lffQ4yKzmiam0++BV34rA
	 A+1h/efPJaeZ8qDtBs23fVYfoxY+Az2x5TtNbLojHO+Apq+nNTG79n7EivFN741LlFdU8
	 tkDTUQlgGhALqKTdSXxNySmgDbnaoeoXpJAh5SpmBvkCRdAh4gP4JbxFaVbzJL0N6cC6P
	 ylUWuAMgqk5TgzMApPwc2GvkRsXBJUbxRRr/dq2KYHvC7d1dOXbD0w+0OZ4b6zFvVQHBD
	 PptegSeHEAYBbIj8wNdvuyGtObzLEsNGPu2xokokh21R7veS7WSyh8i96E7zNkse+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=njEq14/kP+POuUQ9lm2YrtI5+b3oqOaa8LrJy/4Crm0=;
	b=mznyidvISS4l9bVRQUmHjTANF60LVlls5T/lCadbhA2tDzgiUnZ3ytcZQiDolV0R26R5
	 r23G92GceXeQp79fSYgfiAkiK77a/1zBH0HjtfXrDZljO+bg1bzGhkRchFvjvMfhlxwG4
	 XT+LcjxS4Li3HQyjQMsBclcvl+wIftPX7MqYXslYW2JRuhfDqmN4k/fvga2m3qd/+WRtd
	 PsqKEqKHSMtkM3EE9dg9Fgo2u4eOE3PvBjdv23jEyZ8CPqeDkpiAXb0BRZUM0uUVl+OfO
	 gtA+QcpfIZRnrTWJJKo0iLvmqZEIosB+az54it8t5MCxNHctV00D+ta1B1SPOvDZ32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvk2IKw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4F6606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jvk2IKw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F2E1F00936;
	Mon,  7 Dec 2026 23:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686045;
	bh=njEq14/kP+POuUQ9lm2YrtI5+b3oqOaa8LrJy/4Crm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jvk2IKw+6SkIEAJVNawTcnvjEnLtjzHtKd/8239fI0QgZ/Opby6qtef8GeB+CCMQt
	 6oVcVUaVmYAM3C+CALBuj2C4SMAFyFlJUoTWqnJ0YQCUaPoAmG2X2Yns/C8nKSdq+J
	 erzl8BXMTIFJqYQajZy03DVfD1ao+pDDI+7dozpCToAUMqrckT4wGR7nhx1ZpVBU6V
	 acAbPReqZsvanPe3itXbP+fsXOXB1ODwvl3l/VYuM7jB/dsscLZU3HyhU0BPfUbDld
	 58YJo82F6vUd7nwfbC5ZSo73IPiOYGwb1OAWtOPZeBeuXiN9ofS04UbjahqLRhbVYY
	 sAOo+z2E5uzEg==
Message-ID: <sashiko-outbox-255384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 28/40] hrtimer: Only notify timerfd subsystem for
 relevant clock changes
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-28-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-28-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:27:25 +0000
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
- [Low] hrtimer: unnecessary CLOCK_SET_BOOT in clock_was_set() timerfd
  check
--

commit cd0013b772cdd7eacb49f85bf2c2a12d231048e8
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Only notify timerfd subsystem for relevant clock changes

This commit guards the timerfd_clock_was_set() call in clock_was_set() so
that when CONFIG_POSIX_AUX_CLOCKS is enabled, it only runs for CLOCK_SET_WA=
LL
or CLOCK_SET_BOOT updates.

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index a0ae798acdee9..6fe5c636d52ef 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c
> @@ -1021,7 +1021,8 @@ void clock_was_set(unsigned int bases)
>  	free_cpumask_var(mask);
> =20
>  out_timerfd:
> -	timerfd_clock_was_set();
> +	if (!IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS) || bases & (CLOCK_SET_WALL | C=
LOCK_SET_BOOT))
> +		timerfd_clock_was_set();
>  }

[Severity: Low]
Does this check need CLOCK_SET_BOOT?

In fs/timerfd.c, timerfd_setup_cancel() only adds CLOCK_REALTIME,
CLOCK_REALTIME_ALARM, and CLOCK_TAI descriptors to cancel_list, and
timerfd_clock_was_set() only checks the realtime and TAI monotonic offsets,
never boottime.

CLOCK_SET_WALL already covers the realtime and TAI hrtimer bases.  Checking
bases & CLOCK_SET_WALL alone matches timerfd and avoids unnecessary
timerfd_clock_was_set() calls if a caller ever passes CLOCK_SET_BOOT by
itself.  The commit message also lists CLOCK_BOOTTIME as relevant to timerf=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D28
