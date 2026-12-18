Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622716;
	b=I47lw2vqV4wcZn79OpmPq9g6bqcLpwnUvFIZnEzBpHV8Y3rVJjg448/zF4CYqBdF+JoY
	 kb8isRLFPrDNzvk/5lTO3VUm45g/X3oHM0tlrCvKX3SH2JfbiIQmpuEVt6SuU5iMOgKD7
	 lN9i8avj0A3XK0HlYXqB3+UteeiuBNS9M3z29ajXX1McUtNlQ3DHE/p+ApLXgaL/xsFJq
	 xtBeti0oXI/1mJwQeD/WAw6lavV/Bx03Lj6tnqEheSLEwno/IkLmbbi9qFpHhXq+Uv7Ac
	 tOK/jVu++n7YzlxLpNWKZ4F79/5u4IilGtRLELKJTEqznwOE7lyzDEH+JCKWzl0UycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0dUgSmglo85LayqEJz4wCx4yhI6MrEYPKUrOnOqL5ko=;
	b=gsXyiJ1ZohTAWGS3y2v+pz3LjywH4kQOPezDeW3xLSHtKdLJ9WrR7l5olPqvqHwFZykg
	 21aLBYJxb1JoKGW04WX2w2D4ZB7yTvyF6lnKO6gLZhYpdOjN0+XdlI7zZXrLpNfe0vM3y
	 BtsM9COXe+MszAI0SQn0mXO6OpgWcMc4VGKz2ZDr3QUeSgxRAkiVXJ3hM0DvEAwSDxa7H
	 5LyVeKDT1YaFJ+ys26TGszCBC4dD6w8WRXFr1r6E9tn4efSzjB0J+UQVWmzczfgwsOcLx
	 t8++OQYTBNQKigTTX2hGNtC4rH300tQRrJeg/95FDzXaaLXye5o47x0SPfCGzLsfZww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fy1pIh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6086606A331
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fy1pIh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 395681F000D9;
	Fri, 18 Dec 2026 19:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622716;
	bh=0dUgSmglo85LayqEJz4wCx4yhI6MrEYPKUrOnOqL5ko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y1fy1pIheOeW1E38YnqU2kkr4QMX9mV1hadVuxq6TVbIYv+9NnH71ri/aHUHl4vzG
	 H9bwLsGZC+iGkygUH3b1gXaRORFpzHAtboqnCPzAzRZOOKiAqUp3mdoafgSu3W/4QI
	 p/I+ce5HLx4V39gGC3P4PROSmCvbxRQDJbAKZ6dUTDP4HMTpkxaGl4B7B+wiz/AIct
	 T390H2d66w00JWhOY/u8b4qm6Av8Z0UtWSpiU0f94bBISW4ndibn8htEJLdsiJX+Ke
	 QodaD67+9V8K1rClXy0gBpJySk69vpQ+hAob/mtyeGYFlo+aZ12mlpQztyFfGiv8rp
	 0+/uz+sRQGslw==
Message-ID: <sashiko-outbox-278541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] ftrace: Finish removing subops after a hash update
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218191904.1532531-2-bestswngs@gmail.com>
References: <20261218191904.1532531-2-bestswngs@gmail.com>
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
Date: Fri, 18 Dec 2026 19:38:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: deferred graph cleanup causes double RCU wait on
  unregister/re-register
--

commit 833b05a1a7a3f847feb72b49f615168720b485cc
Author: Weiming Shi <bestswngs@gmail.com>

ftrace: Finish removing subops after a hash update failure

This commit detaches removed subops in ftrace_shutdown_subops() even when
hash rebuilding or updating fails, initializes rebuild_hashes() outputs to
EMPTY_HASH, and splits unregister_ftrace_graph() into start and finish
helpers so fprobe can defer the RCU grace period and filter cleanup to a
workqueue.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 7b34a0fc8e6c1..2bb1e34f67946 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c

[ ... ]

> @@ -282,8 +310,11 @@ static int fprobe_graph_add_ips(unsigned long *addrs=
, int num)
>  static void __fprobe_graph_unregister(void)
>  {
>  	if (fprobe_graph_registered) {
> -		unregister_ftrace_graph(&fprobe_graph_ops);
> -		ftrace_free_filter(&fprobe_graph_ops.ops);
> +		if (unregister_ftrace_graph_start(&fprobe_graph_ops)) {
> +			fprobe_graph_cleanup_seq++;
> +			fprobe_graph_cleanup_pending =3D true;
> +			queue_work(system_dfl_wq, &fprobe_graph_cleanup_work);
> +		}
>  		fprobe_graph_registered =3D false;
>  	}
>  }

[Severity: Low]
Can queuing fprobe_graph_cleanup_work here cause two sequential RCU grace
periods on a synchronous unregister_fprobe() followed by re-registration?

When unregister_fprobe() removes the last graph-backed fprobe, it calls
unregister_fprobe_async() and then immediately runs synchronize_rcu().
If fprobe_graph_cleanup_workfn() starts on system_dfl_wq after that grace
period has begun, it enters a second synchronize_rcu().

The next graph-backed register_fprobe_ips() then stalls in
fprobe_graph_wait_cleanup() -> flush_work() waiting for that redundant
grace period.  Sharing unregister_fprobe()'s existing synchronize_rcu()
instead of queuing a second one would avoid the double wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218191904.1532=
531-2-bestswngs@gmail.com?part=3D1
