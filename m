Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821392;
	b=idKiQVRoP1gmY9zxC+Kiue59Bjm1E/bsDQWppsPHrUUAVsMgSCh0RkTmOJw/Zk1FoYLw
	 YipYZXuBoP8usM1DWmLq9nzvKhdMlaakE4Q6psENehtgo2WelVr7Ju6ScWeRac7LYCFiu
	 njRlKKRxlizpfSBHRr0QdH0n+pJRf23NCxdY3t8vz6ppNa78meXjojJEGUqTA8onfTfQF
	 gPgiMnUNlYGNo890ZPP2CxZrzTIt/PwWr3gJYrYNSYVo4xTwYqPtD+g4jOdx9bzStqtYh
	 tWHuW8gC+nwYuDCs3gAJB2DlYuoA7ECaJOzVXe7EUU7s1LDZhRGPcVVqyGOkK6diMEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KSrslI2eOhigCE8TvC8HKgiuLtlE4Qo7eZzN9nqUAlY=;
	b=dq7lGoo8hTmLlIGaRSJ5jooMD/Hs80hSEjcXm2YT2z1BdUGXHCTo2U+1tkqFCeLAFq6+
	 bG28M0Myvl6VxLO2SlYpOIMQh4nnx/JVTiF0bn8H2KaG+3UfzWmO4pJ6T/lMMFkBje6X3
	 bWeVNEVhf+fuEP8aAEcotW9a5Ke48nKlSurLusKvPmS7X7f9HZwbkna5qWDPx0+KtL0VK
	 BQ30Da/0Pb2+R+FlwMx2ppe69YsvLV4x0xLMRJ6zxTuQHMRSuUnWY/8sgTXpa1ouGzZaK
	 XYYgPMSxp1cZMYtJg1suf3iROFn4XD+FZMuDDmy6Td1ZcTi5iOdQNvXm3gUJ4gPA6IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3cM93SC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1933C606A31A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3cM93SC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDC351F000D9;
	Mon, 21 Dec 2026 02:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821391;
	bh=KSrslI2eOhigCE8TvC8HKgiuLtlE4Qo7eZzN9nqUAlY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J3cM93SCL6VSMddmYEoxBHqi3rxIpXJUk31Aj1SU6/6WdEjWCxOl/Az3uNjMqJoud
	 4r2/KWY0WQoDbFLGQ5z20fIyoJesr04z+wpxs8J9h0vpneFakiBYCiDb5yAxAIb2jm
	 15ni4a8QIkVI2ot+hSSbX7wPSqE8b/FDf++g1NLhp3/nnHtfNMnOIoLJCULyqu1b9Q
	 bYKT91qdqr+r2GZdDwZpI+gKuPpvHd2cSKTdd7AJfq1fkl0V/QDlb9y52VOBeCkon8
	 3H0E5pGY0Am/ogB3Ikye6X0i2DpaIX03EJgCdjuky1ZkbDoqgqCA7GMnEl79i2Werb
	 t0kP3qUwdKDPA==
Message-ID: <sashiko-outbox-280877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Drop the grace period before resetting a ring
 buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>
References: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>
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
Date: Mon, 21 Dec 2026 02:49:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: buf->time_start sampled before synchronize_rcu() on
  reset
--

commit da3852ee4e0c0025dcdf8a2ff75315f5f21a14be
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

tracing: Drop the grace period before resetting a ring buffer

This commit removes the synchronize_rcu() calls from tracing_reset_cpu(),
tracing_reset_online_cpus(), and tracing_reset_all_cpus(), relying on the
synchronize_rcu() inside the ring buffer reset helpers.

> diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
> index f3d603b80a6e2..c7906943d382d 100644
> --- a/kernel/trace/trace.c
> +++ b/kernel/trace/trace.c

[ ... ]

> @@ -1570,9 +1567,6 @@ void tracing_reset_online_cpus(struct array_buffer =
*buf)
> =20
>  	ring_buffer_record_disable(buffer);
> =20
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
>  	buf->time_start =3D buffer_ftrace_now(buf, buf->cpu);
> =20
>  	ring_buffer_reset_online_cpus(buffer);
> @@ -1589,9 +1583,6 @@ static void tracing_reset_all_cpus(struct array_buf=
fer *buf)
> =20
>  	ring_buffer_record_disable(buffer);
> =20
> -	/* Make sure all commits have finished */
> -	synchronize_rcu();
> -
>  	buf->time_start =3D buffer_ftrace_now(buf, buf->cpu);
> =20
>  	ring_buffer_reset(buffer);

[Severity: Medium]
Can sampling buf->time_start before the helper's synchronize_rcu() let
pre-reset events survive a reset and bypass tracing_iter_reset() filtering?

Previously, the outer synchronize_rcu() ensured in-flight writers finished
before buf->time_start was recorded.  Without it, an in-flight writer can
stamp an event with ts >=3D buf->time_start, and if that CPU goes offline
before ring_buffer_reset_online_cpus() scans online CPUs, it is not reset:

CPU0                              CPU1
                                  ring_buffer_lock_reserve()
                                    /* record_disabled is 0 */
tracing_reset_online_cpus()
  ring_buffer_record_disable()
  buf->time_start =3D
    buffer_ftrace_now(...)
                                  __rb_reserve_next()
                                    info->ts =3D rb_time_stamp(...)
                                      <-- ts >=3D buf->time_start
                                  /* CPU1 goes offline */
  ring_buffer_reset_online_cpus()
    mutex_lock(&buffer->mutex)
    for_each_online_buffer_cpu()
      /* skips offline CPU1 */

Neither caller holds cpus_read_lock(), and trace readers still scan offline
CPUs via for_each_tracing_cpu().  Because tracing_iter_reset() stops skippi=
ng
entries once ts >=3D time_start, stale pre-reset events on that CPU can leak
into post-reset trace output.

Moving the buf->time_start assignment after ring_buffer_reset_online_cpus()
and ring_buffer_reset(), while recording is still disabled, restores the
original ordering without adding a second grace period.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-feat-trace=
-reset-gp-v1-1-5b784e7137c2@linux.dev?part=3D1
