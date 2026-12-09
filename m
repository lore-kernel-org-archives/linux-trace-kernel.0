Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828417;
	b=QFHFNtfIbJ0zQ+EfDg96f997z6UZZ5Xk2UAhcr3uugJfEKlBkRJSJGENef7Zhkm9X6FX
	 CUku2YyQo9x69uULlChWq0mIJmnw0YAvjxJkZiOB0pD6DgG1ceSinrNGTgq99QjiDhtvo
	 83ystwpuZQ/Q1sRDb8sz+Cad19Ze7gE16BeePB9jTgFd8wqCDXn77TB3GbM4u9s3VjgiI
	 We7PsBxja20QHC8v6H28PL0Bhpk6a0cyhKXvyNkFekiFAPz2BG+tBh1gAFM7JLUK6f64H
	 xWiYS+1Wgd7qbt20BoS5QN00eKcWmmLKYsqZPs2e25evzrFejUHGqEGaSrk2T9H7c9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828417;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=92SmLEBvb+2TiAHhQ9oRNtu/IadasiYduLGt2ycB7OI=;
	b=ac37aP+sWbhhgwpc7RUmLdTeev+QJ1OdShzYtj5pSOYPVVDbhqxXikhkuiXWMOukhFjU
	 RhZgqbaRK3/UtyTJvz4ANMTXMXstCLVLfai/orKASnGDB6S9z3NvOh99kQA3rDylY+3uT
	 Z1bWR51kdOBtYnKqaDtTELHIvw9MfVr9SAHWhlh2WSbV/wliTmQWon8okuWgRuuhz5VYJ
	 i4n/8u9rPWgthuqfilDNaUaHRfNf8ziezRx0HqONxS69JUCTZ5TgABZas0LPdgeyEb0u1
	 qiNVEO1dwTIibr6HCH3b+PiXbP+/khu2Qa2stW3LAVm9XJzQtwnoQGEUBRNlFg077UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJIEhb8e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A2A606A33F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJIEhb8e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3324C1F0092B;
	Wed,  9 Dec 2026 15:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828416;
	bh=92SmLEBvb+2TiAHhQ9oRNtu/IadasiYduLGt2ycB7OI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QJIEhb8e2Bx8AbAToW/eB/nUgVZNbcAStJBKBWxxYE5Obad6CwSKues9q4bSgxwYq
	 AnHP+1w9wpnaXG/ty0VBJm5dITvH/r5VPNnIIyK1K54lXqHJPEzvlxJNLGo2T18Yad
	 JvxrcBVuuYTwK+i7C3ypNpZeTYmON6J/hrywc2fLR/j+nBbcqAvptm1IdLlBJaF1PO
	 iJ51YCzghi+UJFHgCa1KOUFy4G2mwmNghai3xyerDuid5uNOYLjuVmc5ebreZyPcs+
	 /SFV86PON9To8p3Ble8E7H8rYcCJ+UJ5pwM8UW+rqNBFtVjdphsC1bRKSAipXnR43y
	 dsolK3hd9TpGw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] kprobes: Cool optprobe when dequeuing from optimizing_list
Date: Thu, 10 Dec 2026 00:00:14 +0900
Message-ID: <undine-1796828414081096048-833bb05a9071f040@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-257837@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org> <20261209014332.61784-2-mhiramat@kernel.org> <sashiko-outbox-257837@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi,

> [Severity: Medium]
> Does moving each dequeued probe onto cur->cooling_list introduce an O(N^2)
> regression during batch unoptimization?
>
> In unoptimize_all_kprobes(), this runs under kprobe_mutex and
> cpus_read_lock(), stalling CPU hotplug and concurrent kprobe operations
> when many probes are queued.  Tracking queue membership via a state field
> in struct optimized_kprobe would keep these checks O(1).

OK, it is doable, but it should not be a fix. (or performance fix?)
I'll add a new patch to add a state field to track queue membership.

Anyway, at this moment, N should be about 10-100, so this is currently
not a big problem. (After Jiri's inline kprobe tracing, this can be
a problem. But that is still RFC.)

> [Severity: Medium]
> Can unregistering an optprobe on optimizing_list now require two Tasks RCU
> grace periods before it is reclaimed?
>
> Unhashing already-unused gen->cooling_list entries and moving them to
> gen->freeing_list in optprobe_dispatch_generation() before call_rcu_tasks()
> would let them reclaim in a single grace period.

Ah, yes. OK, let me fix this in v2. 

Thank you,
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


