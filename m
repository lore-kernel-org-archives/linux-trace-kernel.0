Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989904;
	b=eXhGf2HlxqT14+srK0ebIiauqtFXUBOHzIQw2qtdum/QzmU+IqgI518kIb6F1vL7Z1jG
	 ZRdDfpDeEgkof0+AxTRpHkhWrVDyIOb/IB3q1c6dDxgyPpsT4L+w1dwrAzVDn5PLTNVXr
	 wuP2rDPmUvMTm3hqhZqbHFLYJ1O/s/6qu4TsDjO2sM078egS1WG7KDqtunILvn6tSvldK
	 dNWWpd4tMHq0/7vri4GiML7RqebrtHa5SIbOTEfift9YCS2ht9RtBdEtfEs9k22oVxNLu
	 L9Z4Nr8X2c63Cl22Yj0lWROfq5qe+D/GI32aFOfUCcD4UMhpZrSEniFote76EJKudGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989904;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=DzljQoM0b5QLt5m4q6Dm1f3YXAZfYACgI2U5dlIF1Yw=;
	b=T5RHnL+/ToGCOOXOYvmN8eZ7Mvp9nl0x8fVIuryHx+exn9AQhkAnwiLW9Mwl4/ExNLWE
	 ZGQsWmb2d2Gdr+aptEoRgOt1MH7wxyOu51LYEpCXuWWe9Py9e+LD0GVAKDVdkG8pmgxfu
	 oCLIb0otQVndJaoWQ9IzjWe/koWjtIu0hIwm3f9dV2qeJFglq9J0J8ye3Hv4IDfCaKTH3
	 1VZlr5ltwjLLFIj1KiurDYQajnkGNrRkLaLFKqjSoKQufaYpeR+vbA4oKpMmN7CUBlOag
	 vzV8CUARcz5DujhWD7VzRr8ZTu0jhrqP2/ZGRq/ubMd59BF3g7E3XfbipS8C9tDBTuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNw8wAlr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3007606A31A;
	Fri, 11 Dec 2026 11:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNw8wAlr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065B81F0092B;
	Fri, 11 Dec 2026 11:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989904;
	bh=DzljQoM0b5QLt5m4q6Dm1f3YXAZfYACgI2U5dlIF1Yw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hNw8wAlrMhrhpIJyVR8u23nyIwYHe4cby5TDroyv5tK9beOtNolMvCTTMdEILSqxg
	 5V/cp5eKlT5p8JjGPpPGCJH1KrAf4b3/UoqFdCV3NE+PP2FlcYnJ7EPhrNngvxTFhd
	 0ZbClxgrQdKcizBKcpoA9HDlvA7VkkYu2flO0Wyn4pXy5vHVZ7rC0CEHynRTh5TBUn
	 xAyGbNQNAIMlehsTfuWSk/V1KhEqfa7dE73N9nCf6IrRJAKnrYw4cPECjPTu2wEZAB
	 kscMnQQKzC80t1hNd3RpkAJOW4IkuT7iog5QJPHVjIsvzVg7KjbNThve+2qC00/q+m
	 iLTNulaOQ9Zjg==
From: Christian Brauner <brauner@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Tianyi Chen <hi@tychen.cc>
Cc: Alexander Aring <alex.aring@gmail.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261206065727.16871-1-hi@tychen.cc>
References: <20261206065727.16871-1-hi@tychen.cc>
Subject: Re: [PATCH] filelock: trace the conflicting lock when a request is
 refused or deferred
Message-Id: <20261211-bebildert-lackmantel-ahnen-a99c0f42e44a@brauner>
Date: Fri, 11 Dec 2026 12:51:40 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Sun, 06 Dec 2026 15:57:27 +0900, Tianyi Chen wrote:
> A SQLite writer retrying F_SETLK never joins the kernel wait queue.
> When a frozen process held the conflicting lock in my test, the writer
> got EAGAIN but /proc/locks showed no waiter. The new event identified
> the blocker on byte 120. A later F_GETLK can only describe a conflict
> at query time, not the one that caused the refusal.
> 
> Trace the request and conflicting lock together while fs/locks.c still
> holds the file-lock context lock. This also records blocking requests
> that are deferred and POSIX deadlock refusals; it does not change lock
> or freezer policy. For OFD and flock locks, blocker_pid is the recorded
> PID, not the identity of every task that can release the lock.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] filelock: trace the conflicting lock when a request is refused or deferred
      https://git.kernel.org/vfs/vfs/c/6108c0ef3fe8

