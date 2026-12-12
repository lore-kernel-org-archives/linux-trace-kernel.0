Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076403;
	b=N2r2tijggw7v0kYXs7amg86pWMq10srQhD607h/5oC1VYD0FpEYxwAr7Cz92QMZqMNkU
	 rM8N1vKPGPNp6tQW5eVMVQxkgT8zL6rfLfwXkn1prhX16nxl+dOzk6tsDwL+IyKBf9huE
	 XlC20HGX6xztcxKHkuAfJJv438V+Dyc3iD15Lv/47t5gezamuZa3sCerxps67SvLbkip+
	 k4rwKBx/5ZME5N4fHwnwQLdihqQHJ0s4IwYJxPRIj92LC2zIlcojQ1M3ULSxR0j1o9sCO
	 DEGcUEwzLMkM6w2y8J9Wo58VgHTxJ69vfrfDdtxRrcxvrws/vN7thjR8T67PN1Gs4sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T4awVCnK+2ik+ZVhtS00EwJzTZ7J5yLH/5tCMAKGdP8=;
	b=SK4Qbn+IZVPf4lwq40TStKcSTzaE0BGhii5/OZ1tNB20uT0psRxnahidotnRSkML1qvN
	 yrfsCG7IEmicdy/jc8/uOhQuRHsOIL4+3jNACxlr3dJnb4aXsx7nP44OlKBivx29ODZ2h
	 VpYt8r5n6K7IARKlhc/GMvioH9RrsJc3Qofp82TaT05BxgXxOCNDt9YWeNmsgqKHNt/NH
	 dPEtUQKF6qR9seBgaejXks/v9KNHFKokogwsrPYeV5+UfM8xn+ohKB21Yj0CAPLemdPRp
	 cO+OnozFpbm27Pc3fReUYlDy0PZ1QIvCo5RGiiSSRkCE67rk2k1scLpi9lr9nNXb/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdLzRzFn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBDB606A31D
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdLzRzFn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41C251F00936;
	Sat, 12 Dec 2026 11:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797076402;
	bh=T4awVCnK+2ik+ZVhtS00EwJzTZ7J5yLH/5tCMAKGdP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OdLzRzFnVG4fuI3djEG8jd0BGyRsl7lb3/smpMkTbBE+pDB8dv/OJWOeMKYGEMb3b
	 6vvi73q5gW0aqOI/xw4Zxjm30+vIk25iH0S5Zm+wai+0AoRQCSeu6q/0gMI2wYZjwA
	 HlNMoJGIbUJVYgCI4ggDYehyuh6Ci9At8CaWJ6eK64vjuYsImO0n2R67P03ZzlM/RL
	 itvgbDgnfBiS4zNPf/OwaV8+xm95GH7llgfZHIo7LK9z4nQUOUkyNoPPYnl1jiyN+G
	 t42fEzw1++A0IK6DZewnjMWfD3TUnjtrO/Y8OVTKSGfMf/Vy6OyBkRL6K+u7344zII
	 btr4IyVrzpCaQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/5] kprobes: Track optprobe queue state in struct optimized_kprobe
Date: Sat, 12 Dec 2026 20:53:20 +0900
Message-ID: <undine-1797076400617658119-047c8b65b4b73aa9@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-264022@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org> <20261211154039.55657-5-mhiramat@kernel.org> <sashiko-outbox-264022@kernel.org>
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

On Fri, 11 Dec 2026 16:55:24 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Low]
> Does arch_optimize_kprobes() leave op->queue_state stuck at OPTPROBE_QUEUE_OPT
> after draining gen->optimizing_list?
>
> When optprobe_finalize_generation() calls arch_optimize_kprobes(), the x86,
> arm, and powerpc implementations dequeue probes with list_del_init(&op->list)
> without resetting op->queue_state to OPTPROBE_QUEUE_NONE.  Every active
> jump-optimized kprobe then stays in OPTPROBE_QUEUE_OPT while off all lists.
> ...
> Exposing optprobe_queue_del() in include/linux/kprobes.h for
> arch_optimize_kprobes() (or resetting op->queue_state in
> optprobe_finalize_generation()) would keep op->queue_state in sync.

Thanks for finding! Agreed, we need to reset op->queue_state =
OPTPROBE_QUEUE_NONE in optprobe_finalize_generation() right before calling
arch_optimize_kprobes().

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

