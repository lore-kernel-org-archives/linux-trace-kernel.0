Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672378;
	b=RzBPj2MloKwEEYX8FyKB4I/eGQ8fS+k6jgUHpjeGSciWHFL7sZ+vKm/Jj2Ypvf+rNrxR
	 PaShPKKm+WGMz3VSML8hqEpXgOrtAjx+Me297f7BtYlkz/rtJ/b6VeCsz78EjLqTXF/bV
	 eR5G6EwEhSJSqpHMNTJHdTXntyLF/kMUNVBp/FS37N6ypWkFZhO8DYtZbvCCDimRN4CEO
	 PBr6xacHK8/fA6AezBo5/i46BMiz0Qd0GzaHDB/ILswSz5V18YkimGZYF3CDq6P26mqUQ
	 OB6VjPgO5uvWCVHIUGcWp2hATApwk6qRoUBbNHbT323viEyKSeX2qeClFCPWiwBDXTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=wsq9tcvKU3xjX5OCVYGTUQaidf2rinX04+qpq6k5JU0=;
	b=WbptXrc2eFiLqF6rKVFE9jJNS4PRBMk4dNT3cQHY93EMZZUhBEx9V7XYGOMk59S3/SzJ
	 EMPbPr7A8y+V4JD2WPyUpXPgKpat9cR2uf4UhD8OS9lGNcmKaLVzIK3eBtNm35r9pPfqR
	 vMRcOlz0Ci9PpyxLnLIptxm2Veddl41pJHJs+cw4K3fg6N0wHJoe0WEELO3XGDpGfxw50
	 vCe+xuGsyqwh5JKm05cvCVqXk7yqMaTbljNiYv3JKL25wh2ZhWzleFJJT9ufUEKntU7kN
	 HX604hw9gjwiDguQXiQRdIZFVavx+ENm2gPZjFzRHZHQpYYW8u+4Qc13GlUfHyHaSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeFk5aoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E30606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeFk5aoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D07411F00936;
	Mon,  7 Dec 2026 19:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672377;
	bh=wsq9tcvKU3xjX5OCVYGTUQaidf2rinX04+qpq6k5JU0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NeFk5aoh73mGNoXLZNrF9TPqAFtnotd4kxYexZpRJCYzYZ67B5PIZsyvTjVY77wFn
	 cglvOOdc1TcAMXs6x/pGNzf9pWUU+GCWmDjkuJpSltWjJy2X2L+u2M8KJriyN5Rxbt
	 mg7X3rmbf8G0DLjNyGGaP6Zk2UqriT3VGv/lpQgNwQgJ/zT3pIV2JV6qIBe4p5D0w5
	 sLR8QJ7SFa6t/JHCo8J3NrK7zwb9rQlmwmgmYpuDmIi5zg7VVfo1CAb7iOjId2aPD+
	 3juWlT6yaeSzCjLSrPoeKDHw+pawyHzDpM38i6R9BVzL+40ZYaHTBpRGhX8ff6OKNR
	 hbVzdTHHpyYqA==
Message-ID: <sashiko-outbox-254910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/40] hrtimer: Use the clock_was_set sequence counter
 in tk_offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFdlacOfc2NodWggKFNjaG5laWRlciBFbGVjdHJpYyk=?= <thomas.weissschuh@linutronix.de>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261207-auxclock-nanosleep-v1-12-0cd360894879@linutronix.de>
References: <20261207-auxclock-nanosleep-v1-0-0cd360894879@linutronix.de>
 <20261207-auxclock-nanosleep-v1-12-0cd360894879@linutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:39:37 +0000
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
- [Medium] timekeeping: aux clocks race on tk_offsets.clock_was_set_seq
--

commit 99d8a67740e37b24e2c3231d2604bc33d9d5b34b
Author: Thomas Wei=C3=9Fschuh (Schneider Electric) <thomas.weissschuh@linut=
ronix.de>

hrtimer: Use the clock_was_set sequence counter in tk_offsets

This commit drops the separate clock_was_set_seq field from struct
hrtimer_cpu_base and uses tk_offsets.clock_was_set_seq instead in
hrtimer_update_base(), update_needs_ipi(), and hrtimer_run_queues().

> diff --git a/kernel/time/hrtimer.c b/kernel/time/hrtimer.c
> index a0777155587e4..c719a3567871e 100644
> --- a/kernel/time/hrtimer.c
> +++ b/kernel/time/hrtimer.c
> @@ -684,7 +684,7 @@ static inline ktime_t hrtimer_update_base(struct hrti=
mer_cpu_base *base)
>  {
>  	lockdep_assert_held(&base->lock);
> =20
> -	return ktime_get_update_offsets_now(&base->clock_was_set_seq, &base->tk=
_offsets);
> +	return ktime_get_update_offsets_now(&base->tk_offsets.clock_was_set_seq=
, &base->tk_offsets);
>  }
> =20
>  /*

[Severity: Medium]
Can auxiliary clock updates race with hrtimer_update_base() on
tk_offsets.clock_was_set_seq?

Since commit "timekeeping: Move the clock_was_set sequence into
tk_clock_offsets", timekeeping_update_from_shadow() increments the single
global tk_offsets.clock_was_set_seq outside if (timekeeper_is_core_tk(tk))
while holding only tkd->seq.  With CONFIG_POSIX_AUX_CLOCKS enabled,
aux_clock_set() passes TK_UPDATE_ALL for an auxiliary timekeeper, updating
tk_offsets.clock_was_set_seq under aux_tkd->seq rather than tk_core.seq:

CPU0                                CPU1
aux_clock_set()
  timekeeping_update_from_shadow()
    write_seqcount_begin(&aux_tkd->seq)
                                    hrtimer_update_base()
                                      ktime_get_update_offsets_now()
                                        read_seqcount_begin(&tk_core.seq)
    tk_offsets.clock_was_set_seq++      *tko =3D tk_offsets  <-- data race
    write_seqcount_end(&aux_tkd->seq)
                                        read_seqcount_retry(&tk_core.seq)

Because ktime_get_update_offsets_now() only retries on tk_core.seq, this
leaves an unsynchronized data race on tk_offsets.clock_was_set_seq and lets
unrelated auxiliary clock updates spuriously advance
base->tk_offsets.clock_was_set_seq, causing unnecessary re-evaluations in
hrtimer_run_queues() and update_needs_ipi().

In addition, ktime_get_snapshot_id() and get_device_system_crosststamp()
read tk_offsets.clock_was_set_seq under tkd->seq, so core and auxiliary
clock updates race with each other and can trigger false discontinuity
detection in get_device_system_crosststamp().

Should tk_offsets.clock_was_set_seq only be updated for the core timekeeper
while keeping a per-timekeeper sequence counter for auxiliary clocks?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-auxclock-n=
anosleep-v1-0-0cd360894879@linutronix.de?part=3D12
