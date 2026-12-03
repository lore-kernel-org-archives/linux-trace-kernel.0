Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325617;
	b=ogVyqAOqDAvoylrP01zWcdyr9AQXCm3yKT/Qe6uzCINHRmnmPrzGlQ4nOUQWdMvZ62++
	 9P/3kdM6u+2UEpSvFDMyqsH0UdIFFNixTOIRtTAj72qiFxwCfffmAW+y4UAyho2qhG9yn
	 I9EOQ4MF7IuX63pPvMG2TWBV//PXgbV/n6RwM69R7Dtrm2arEiMTFGRj1+GsTK8jEkBf/
	 tVVhuz20UjhNbYvD0XoW8IWzEWNX7aX44nehuPWrbWr8L4qhiXKGkS0HzM4dJOz73DCUA
	 PTS3CAOp3kP4C6TU0jF6Qq/PwF8PLfG0rLpWHEGKMlAHiJe5v27K0ubZdLFSQFoK64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sWw3QCwotAONRDBIjXe4fNweIPXSU6IJJet8Yk6r5ls=;
	b=csrhuqV/2uNW7wXpRe+pEq37hwGkSJAmdf94LpqxKGWW+um7cvS2ofTX48V7iyTaIluC
	 Kc6WhKBFgfDsXGwvPS209qWUTYdht+Yta91DoQ3sm1jwoptWtx0uSgRfnmm1HPXHwYmpo
	 gnd1L1rU8hbsWC0hAuh5bSh8uhigc5BhQmFJ8qS5QuKgTskD/YjAlYJcbJbTnnnJTGI6G
	 tXqM4QSJloZFCKwmr/VPOZ6jpTp9iyaELOpEaVTljG6DOZd6sV/Y2A8B6Nty5Osuk/abS
	 /LjjqqoqdokAMyiC2Zn5x0IriJ8FWxbYGxr2mWdZMBHl2Mf2c2NIVFQipqJZgC3L3zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNHH8eAt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45199606A6A9
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNHH8eAt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19751F000C2;
	Thu,  3 Dec 2026 19:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325617;
	bh=sWw3QCwotAONRDBIjXe4fNweIPXSU6IJJet8Yk6r5ls=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CNHH8eAtE4mJiwL5mFMTb1bVVXVfw855bomfel4EQWIY0XnhYy07o60sb0NNFnHmr
	 dJhaKiPDlqKdKDUxVzGCJwA3S+gWuLbjzCafHxqYEuZcQxGgINnj/XG/UGDDbJbo7M
	 SGaAftGQJHAbd8YS96193g/+iZDF7AZv3HjRMqnWBRJZ/xgweTbBaIYLUC+TL1D5eC
	 QTT4uSIaupdDWWIlWBNRwWDQ3XJhX6JvsSqUfqzu7STWDFqvyI45QtXHloEtTW45P4
	 BnAcVCBaZD0TAQkqnQOaT8tV9Yns/AG6YZWfN9KmGjaz6UTzzwYeN42CHxaXi59p8E
	 0M6noYXNXEJcg==
Message-ID: <sashiko-outbox-248484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 01/19] tracing/remotes: Gate tracefs files opening
 on trace remote registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261203190007.2431041-2-vdonnefort@google.com>
References: <20261203190007.2431041-1-vdonnefort@google.com>
 <20261203190007.2431041-2-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:20:16 +0000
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
- [Medium] tracing/remotes: tracing_get_cpu() called before
  trace_remote_tracefs_open()
--

commit 8ead848c067f282b9a0361b5444e3d70cd4be5f4
Author: Vincent Donnefort <vdonnefort@google.com>

tracing/remotes: Gate tracefs files opening on trace remote registration

This commit tracks registered trace remotes in a global list protected
by trace_remotes_lock and gates tracefs file opens on the remote being
present in that list.

> diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
> index 2d5bc423efca5..e8cbbd01964df 100644
> --- a/kernel/trace/trace_remote.c
> +++ b/kernel/trace/trace_remote.c

[ ... ]

> @@ -593,6 +651,11 @@ static int trace_pipe_open(struct inode *inode, stru=
ct file *filp)
>  	struct trace_remote *remote =3D inode->i_private;
>  	struct trace_remote_iterator *iter;
>  	int cpu =3D tracing_get_cpu(inode);
> +	int ret;
> +
> +	ret =3D trace_remote_tracefs_open(inode, filp);
> +	if (ret)
> +		return ret;
> =20
>  	guard(mutex)(&remote->lock);

[ ... ]

> @@ -734,22 +797,26 @@ static int trace_open(struct inode *inode, struct f=
ile *filp)
>  	int cpu =3D tracing_get_cpu(inode);
>  	int ret;
> =20
> +	ret =3D trace_remote_tracefs_open(inode, filp);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can tracing_get_cpu() read an uninitialized inode->i_cdev in
trace_pipe_open() and trace_open()?

trace_create_cpu_file() publishes the tracefs dentry via
trace_create_file() before writing d_inode(ret)->i_cdev.  As noted on
tracing_get_cpu() in kernel/trace/trace.h, callers should only read
i_cdev after the registration lock ensures it is initialized.

CPU0                                CPU1
trace_remote_register()
  trace_create_cpu_file()
    trace_create_file()
                                    trace_pipe_open()
                                      tracing_get_cpu(inode)
                                        <-- reads NULL i_cdev
    d_inode(ret)->i_cdev =3D cpu + 1
  lock(&trace_remotes_lock)
  list_add(&remote->node, ...)
  unlock(&trace_remotes_lock)
                                      trace_remote_tracefs_open()
                                        lock(&trace_remotes_lock)
                                        ... returns 0

When tracing_get_cpu() observes a NULL i_cdev, it returns
RING_BUFFER_ALL_CPUS.  A concurrent open of per_cpu/cpuN/trace or
trace_pipe during trace_remote_register() can then silently create an
all-CPU iterator and read or consume events from every CPU.

Moving the tracing_get_cpu(inode) call after trace_remote_tracefs_open()
succeeds ensures trace_remotes_lock orders the read after i_cdev is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203190007.2431=
041-1-vdonnefort@google.com?part=3D1
