Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607628;
	b=SA+0ME/TZkO27BFcSWKAIkwrrd+g5BnjdDflyuLAKbDRe0t4fcd7EJINL0IE37loFGXK
	 Ld6LUdux9DcSpLwxqsHiC4JE94FzBwabRbPMQH5wl5ygFw33F6jxUD9P5Blh2oQRqTDVJ
	 87tIyryWb+3eWME2WytxqllbFHTG5BDR7DTvIzOnEdld+kUR3q5QBsh5D4/XmjoLuncC0
	 5Ig29KBXul1ZXyKjbPDe3TwLwOFWIpzQYApBz1NbM0JIffTA6pdGe/pR2hDTJMsiAWG8i
	 8XeXj3xq6Q6jmmqmolKzQyddYItrtFaXa0TB4mQCSc1fzFJIe9XGw9fzqV8MPcLYjvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pYxBjvBqcXjC5U1QlokB+p1rcqort77xkE92fXi+CfI=;
	b=4U4UOVrbxDhL0QruIlyb9x0DEnW8F+FltdpL9PfkuU+y0F2tMuuzoiadMWHp4UM0ETqT
	 aVZD2QZ5OPbD9XUBQqyfMpSug5K+oCMO+lm7azuqZKyK9GXY/rQurfGDfntk8jLrnchzb
	 KXP1iewNsl9Yu/NkssYlsNMc011PNR5TnN1wmzIUlQJOackFpoe99q6dqy82MkE6B68hI
	 9M5IXLTg1idb6Cac9AyWTend2ejGuuFoz/OUHHWQP0k2ld2AN91YDpvL72+qVIqy8SqvM
	 GCnbynREq2qG7QR+66Yz65spjbTvKCZfOKUAhrtigbpRlT4lyJ0ik7qaNRPMEAd8MNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkfhjvzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70537606A324
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkfhjvzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70D581F0093B;
	Mon,  7 Dec 2026 01:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607628;
	bh=pYxBjvBqcXjC5U1QlokB+p1rcqort77xkE92fXi+CfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LkfhjvzXIBOqPGnyz5e3KKVPymmZTWeu0pEOL2yPovCb1U20d4OyfXZI/Xh1lKuja
	 YTLOphA6udLoLjrBnOCN3TRgCPguqTvRn//kyCRaxe+i78Pf1u9mUTI9RNAwCLx6NQ
	 sNA6gYfJMMIcMO0be7gaAcQUrynkOMkkBiuMsk5K6cVstsSbtVP1A2IkmwqxweL1oh
	 l189j0nSx/rzp4eu9CmXDkXHa4ghhsifHLCldGmnSvLqVuUsOV4S5+pxXMQJzqEMo8
	 +qk4cZL62Q6cSTIKAdIx/tv0C5kmOBd+CJZzxU09N3yh9J/mu8GYBEcxHyqf9oamVm
	 6okgFaUpnsk3g==
Message-ID: <sashiko-outbox-253091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/7] treewide: Get rid of get_task_comm()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261205-tonyk-long_name-v9-1-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-1-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:27 +0000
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
- [Medium] smack: copy task comm before rc <=3D 0 fast-path exit in
  smk_bu_tsk_to_obj()
--

commit 90c49dc467d9278729c5fc63554bf504bd68042c
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

treewide: Get rid of get_task_comm()

This commit removes the get_task_comm() macro and replaces its callers
across the tree with direct strscpy_pad() calls on task->comm.

Link: https://lore.kernel.org/lkml/CAHk-=3Dwi5c=3D_-FBGo_88CowJd_F-Gi6Ud9d=
=3DTALm65ReN7YjrMw@mail.gmail.com/

[ ... ]

> diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
> index 3a4a33568297b..9c6d51318f945 100644
> --- a/security/smack/smack_lsm.c
> +++ b/security/smack/smack_lsm.c
> @@ -138,6 +138,8 @@ smk_bu_tsk_to_obj(struct task_struct *tsk, const stru=
ct task_smack *tsp,
>  	char acc[SMK_NUM_ACCESS_TYPE + 1];
>  	char comm[TASK_COMM_LEN];
> =20
> +	strscpy_pad(comm, tsk->comm);
> +
>  	if (rc <=3D 0)
>  		return rc;
>  	if (rc > SMACK_UNCONFINED_OBJECT)
> @@ -147,7 +149,7 @@ smk_bu_tsk_to_obj(struct task_struct *tsk, const stru=
ct task_smack *tsp,
> =20
>  	pr_info("Smack %s: (%s %s %s) %s %s\n", smk_bu_mess[rc],
>  		smk_of_task(tsp)->smk_known, oskp->smk_known,
> -		acc, get_task_comm(comm, tsk), note);
> +		acc, comm, note);
>  	return 0;
>  #else
>  	return rc;

[Severity: Medium]
Should strscpy_pad(comm, tsk->comm) be moved after the rc <=3D 0 check?

Previously get_task_comm() only ran for pr_info() when rc > 0.  Hoisting
strscpy_pad() above the early return adds an out-of-line sized_strscpy()
call and memset() to every normal check, including the receiver loop
under ipc_lock_object in pipelined_send() -> security_msg_queue_msgrcv().

Moving it alongside smk_bu_mode(mode, acc) keeps the rc <=3D 0 fast path
free of the copy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D1
