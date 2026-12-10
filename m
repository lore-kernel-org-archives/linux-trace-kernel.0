Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946603;
	b=H/aC6vhe/n6EeGLc0ReDb9x8OL3Q4Mz/8MUZZVS6hqPWPPil3cDjAN6UkcNxmq/BF8kG
	 knZpiTcDzfEuYKH4Qhq2S03bqxKk/FxBCvd1xvT4ecqShOjXh8CebIJPZeCoUQ2qMmxmd
	 DQYl3F/Feba7xVRQ2EDz0UyhykzBVdgth5g+Zc+a63dwGnYc26ll2c88v+W53PBx3bXz2
	 glLqjEIt5zS8Lug9a6fug53qhlv1w33pe4hTKFg3BPSDMlUaQ9WwxgJ9vkJMu7WybP3+i
	 MfzBhVKcjRFyN1Iks7hQda4k7bBITBiDt58t2pU5KOZ7Ke4IC72sQaBzI/3zZ9aSs6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NCdeghzJZ7/Ea9utmtO3pXHBb5vPp0gDUzgBmgftVYM=;
	b=bedxsWyq6d1wC2OAtN2RjPuF+4vsf6LuzjDA9QWE03DGxM9HJ3JM+C2mloT5wX2m1Db6
	 ofgqKkWjgOCfzahGTAYsrzFbv9uHuhlw+w3xERHIOkOF0lX/XH3/uKXWd0eyprb62Szuk
	 LUrHnKzsI1s/PT4Ey5WqJwIjrZE+NkT8uhJXq5aiP0vjAqcWNg0zq7xAbs07z6wNgNgjk
	 4+TuiKrMvqP6YXt+Bs9VnQkjjaTiuixOg0363axPdWMElI7QKMxT7oD37gRewJEDXytGw
	 a/Pp+TCFL50IAJ/u+7I/RUwLt5+szPGFeveNVMaaHsP7ayN8rt/O9ncXK8QwILhdSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UTkg5/Cf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E10606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTkg5/Cf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 092891F00936;
	Thu, 10 Dec 2026 23:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946603;
	bh=NCdeghzJZ7/Ea9utmtO3pXHBb5vPp0gDUzgBmgftVYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTkg5/Cfi9MSPLRx9baj6VxZ3HSZu0rVpXFu8wH82O/FO0zGbNb69UJYIHowd8RK/
	 vk8ZkQL/qGp3pWQK1sehAWzEXWCCZw7rv7EH4jwSC19NpG8NC2BbWjibPHZNlmHCC/
	 0lwbSb7zCAdRFqdJikhlXw4/Ktf3pynmDAUqviR0L4qKYCeM6zyfDK7DfF1+R2F6aH
	 gx+S5O1cVp3pd0hHOiNZwPGDm5H2FhgzelUxxTWmB8/BsBH1JlOrgtOzNA1zME07Ot
	 l/es2b3oi6ifYBt1btd8XMwmm0ashVjngOeie53E7dhypHgwttlKLC4Ij1tUZnvTbt
	 eUPbIPusjNRJQ==
Message-ID: <sashiko-outbox-262210@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] filelock: add a tracepoint for refused
 delegations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261210234108.29596-3-dennylin0707@gmail.com>
References: <20261210234108.29596-1-dennylin0707@gmail.com>
 <20261210234108.29596-3-dennylin0707@gmail.com>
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
Date: Thu, 10 Dec 2026 23:50:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] filelock: data race on deleg_block.entries in deleg_blocked()
--

commit 63a94b1ca32ede59c25f1688ee4a244af0f576ce
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: add a tracepoint for refused delegations

This commit adds the deleg_blocked tracepoint and invokes it in
deleg_open_conflict() when a delegation request is refused by the
recently-recalled bloom filter.

> diff --git a/fs/locks.c b/fs/locks.c
> index c6c5558e7e49f..2436dd2814e25 100644
> --- a/fs/locks.c
> +++ b/fs/locks.c
> @@ -762,8 +762,10 @@ deleg_open_conflict(struct file *filp, const int arg)
>  	list_for_each_entry(fl, &ctx->flc_lease, c.flc_list)
>  		if (fl->c.flc_file =3D=3D filp)
>  			return lease_open_conflict(filp, arg);
> -	if (deleg_blocked(inode))
> +	if (deleg_blocked(inode)) {
> +		trace_deleg_blocked(inode, arg);
>  		return -EAGAIN;
> +	}
>  	return lease_open_conflict(filp, arg);
>  }

[Severity: Low]
Is there a data race on deleg_block.entries in deleg_blocked()?

In commit "filelock: don't hand out a delegation that was just recalled",
deleg_blocked() checks deleg_block.entries with READ_ONCE() before taking
deleg_block_lock, while deleg_block_add() and deleg_block_age() update it
with plain writes under deleg_block_lock:

CPU0 (inode A)                    CPU1 (inode B)
deleg_open_conflict()             deleg_break_callback()
  deleg_blocked()                   deleg_block_add()
                                      spin_lock(&deleg_block_lock)
    READ_ONCE(deleg_block.entries)    deleg_block.entries++  <-- data race

Because callers on different inodes hold distinct ctx->flc_lock locks and
only share file_rwsem for read, nothing serializes the unlocked read
against the writes in deleg_block_add() and deleg_block_age().  Under
KCSAN this triggers data-race reports, and unmarked writes can tear.

Using WRITE_ONCE() for the updates to deleg_block.entries in
deleg_block_add() and deleg_block_age() would pair with the READ_ONCE()
check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234108.2959=
6-1-dennylin0707@gmail.com?part=3D2
