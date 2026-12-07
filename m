Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673184;
	b=RXk2Szbszsv+ITd0uNe/o8NgqTa9wtahkPcR7PVQeaCvGRyrAGCK3U/pgoQWqip9kAE1
	 E99kkW5sTW9Ci+b+Fc3o5yq5Vg0Z5B04xOF8k8taE3lnEnV0IeOUtFkjaJ0hh9+ricLgp
	 K1uHJY6Lgt0kJ5YyhQeROwXlaldfhJLWr7PUwrhZXK/svVIK6nNUeWOnpsuqbmWZfH7gw
	 2yfsIf79pOH/dT4YPRZUth9kWGvQw8tw7tehCCdVnJ+pfAfSxIILQLNDrZ7aNDtIyot6G
	 UpRLbNYtoQjfB9x/aivDqqz7QQ6NnmoylokWc5hytYR9jLqfuIlcA0k6QCG7sOqdafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=feQE0D9tFuIPHYVBp681hP3Mm5uaUD5jFNlk0WxnpD4=;
	b=e4QM4mLeu/0lSTV9B2Qwcdcdqc8ZClqVZ0gh49r6xsUV9hrXjlF4luXOAEx/58ZCRrB6
	 JAL2s9y8T+vRhwbHt45tEJLePJZjl0/3CWr2v3Alr+s4qY2pfpeUNqPp4SGXHUlR5Fkrd
	 hVRpcUOmpa+Ik1kn7GZs0dvsKbdjaAjgRo9fbtoqhpK+H9GR8/HYPt87b4qDk9UlwNQzs
	 uDpD/hJiHPomcWpWE1EgCXIy3ifCcRuIRiXfXGZvrLzphc4VjKTx5JM1cMgwASBxCISGA
	 iHjkxV/S+1iMy+foZVhOgvz4fau+vAaycbkwxTPoOezcr/o8Iz1vJPSvQVD8Rv1tnKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bECbJ04v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB88606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bECbJ04v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03D571F00A10;
	Mon,  7 Dec 2026 19:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673184;
	bh=feQE0D9tFuIPHYVBp681hP3Mm5uaUD5jFNlk0WxnpD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bECbJ04vDkk2Vp2j/vCY1YxLwxm5t37Q1/BNMIYLkedBuyQBHSubt3rZfrMxC6REO
	 9RghqofEZq57dD5BaZ0XMMmS3fFciAwuO6Ces/U4VvwNU6FqKzTKKRsUWZ17pzGrki
	 +u6z3T4H42WzpdeWMraKJ5LUw2GnPlYxL10MTP+N1rseDv7JO3Gs4zbRk3PGC5L+8l
	 zLIqWy1tb3TGptmrwc9KKtcRvWTh7Ogk9QszGQhBeLWP+JXTBiJKalNipR9QrU2BDq
	 BxL4+i1XgbbxjVjrn9+01TTuUgkWjlLu1HPZP7I+VDb1sVgL1RyWLc0SGVIe7vVKc7
	 ZqOyWC+Oo2Dow==
Message-ID: <sashiko-outbox-254942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/40] timekeeping: Remove the sequence counter argument
 from ktime_get_update_offsets_now()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-13-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-13-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:53:02 +0000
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
- [Medium] timekeeping: unsynchronized tk_offsets.clock_was_set_seq
  across aux clocks
--

commit f6a2b850f8776a301b4d311f2bc81418e0e6bfd4
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

timekeeping: Remove the sequence counter argument from ktime_get_update_off=
sets_now()

This commit drops the separate sequence counter pointer argument from
ktime_get_update_offsets_now() and reads and updates clock_was_set_seq
directly through the passed-in struct tk_clock_offsets.

> diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
> index 4a0ed79f3e72b..8421502cde344 100644
> --- a/kernel/time/timekeeping.c
> +++ b/kernel/time/timekeeping.c
[ ... ]
> @@ -3064,10 +3063,8 @@ ktime_t ktime_get_update_offsets_now(u32 *cwsseq, =
struct tk_clock_offsets *tko)
>  		nsecs =3D timekeeping_get_ns(&tk->tkr_mono);
>  		base =3D ktime_add_ns(base, nsecs);
> =20
> -		if (cwsseq_orig !=3D tk_offsets.clock_was_set_seq) {
> -			*cwsseq =3D tk_offsets.clock_was_set_seq;
> +		if (cwsseq_orig !=3D tk_offsets.clock_was_set_seq)
>  			*tko =3D tk_offsets;
> -		}

[Severity: Medium]
Can reading tk_offsets.clock_was_set_seq under tk_core.seq race with
auxiliary timekeeper updates?

Since commit "timekeeping: Move the clock_was_set sequence into
tk_clock_offsets", tk_offsets is protected by tk_core.seq, but
timekeeping_update_from_shadow() still increments
tk_offsets.clock_was_set_seq outside if (timekeeper_is_core_tk(tk)).  With
CONFIG_POSIX_AUX_CLOCKS enabled, auxiliary clock updates such as
aux_clock_set() modify it while holding only aux_tkd->seq:

CPU0                                CPU1
ktime_get_update_offsets_now()      aux_clock_set()
  read_seqcount_begin(&tk_core.seq)   timekeeping_update_from_shadow(...)
                                        write_seqcount_begin(&aux_tkd->seq)
  if (cwsseq_orig !=3D
      tk_offsets.clock_was_set_seq)     tk_offsets.clock_was_set_seq++;
    *tko =3D tk_offsets; <-- data race
                                        write_seqcount_end(&aux_tkd->seq)
  read_seqcount_retry(&tk_core.seq)

Because tk_core.seq is not opened by the auxiliary writer, this is an
unsynchronized data race without seqcount retry protection, and auxiliary
clock updates also spuriously trigger hrtimer offset reloads on all CPUs.

Sharing the single global counter also causes ktime_get_snapshot_id() and
get_device_system_crosststamp() to race across different tkd->seq locks and
falsely detect clock discontinuities when an unrelated clock changes.

Keeping a per-timekeeper clock_was_set_seq for snapshots and
cross-timestamps while updating tk_offsets.clock_was_set_seq only inside
if (timekeeper_is_core_tk(tk)) would keep tk_offsets strictly under
tk_core.seq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D13
