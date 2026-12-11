Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998509;
	b=ZdCMNewrmzPweqd3oLzugaDNgK43IqEonxF3Vx9UyFbvEzUKumh2gzPkg7T/CVm4bMh+
	 7Pf2dZINFp0IvrPOcKgVZu5F5/x9niUuaqSJqCTxpdehQOn2dB+zMnUMJKWkobKAa6Y1F
	 sdGV1ZDxRNmRBb2ejEb5aPevRml14Lr9hlT6YxQLdlQQQeAehXP/zbjtDrt6u5B666tLF
	 7prbff+lB6Wi7t2IcPOWtHjxJcrFS67QU16fTfnob/Y94TdQgdzqIhBkcpkL5F0tXXheT
	 BD0SuirzLEZkBO7KLNAYAA8PZaX+N7lwR1V3VpjNABnyjhHRChX4T+b866nTs9GkRwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=259YZwPs43NYro04vEyFYRmP/dyksc0MimXHilCFln0=;
	b=1UybVQEGAEhkMst2wIv/i5f6XKSayowUmwdJxhGVzZJ8+D//PouUNRYtiqNLcg+6lRBT
	 H7Wsarz+OaPmyYVhYwzqq+zmv7NKPlsd1T0hX05IQT0aOxLbj1W/UTNUoPUlSypiKmV2B
	 JUK8+rFG4w9qzET1VJwnHG8cVYu4una3OFB5PDQiEhvgArWxqQbf/BUS4LKL7ZowfBk78
	 SUI0B3cXy+tzoyIhfMxUCRPAKvmn9DkbdPipZMb+mMcjLB83NH1EqmRFWfBJ2/2sKa4jZ
	 J/wjOaxKC90MMQK0joLpm6vYbGxGB5qK3iCuacEaaPjgusKITe+0Y4kZ2abBqv4h1sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfPyc379;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95247606A325
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TfPyc379
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83811F00A06;
	Fri, 11 Dec 2026 14:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998509;
	bh=259YZwPs43NYro04vEyFYRmP/dyksc0MimXHilCFln0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TfPyc379jv5QGZfKo8vAdVsgZhndwNLmGF0EcnnOYls4mKva+zGZHABrD8GJZnbXY
	 gl2DrXTYwPeHByqzIdysyJpmeWVGL1GqynoqBXH4q2YLRo/AsJwhMSecXPQfIO4zWn
	 gh15Lq9Uo+WZy3SrDCWfj2wR0jZxpZPEKk5SmyQcbM3Zng5RB3zJ+M27K/uZFEo3KL
	 JMRseLORRkiFT4oeOFbtNtTSqDSItNK9GezrtJRofAlcgCL5bNmlUTmnmbsR3rgruN
	 yCjovaQwLxPtrXt1jtSWuGuclpgohofGNGjzlB7SZqfBUKDM00tTEtNTUIuofIqhcf
	 C653apW/w0RwQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 23:15:07 +0900
Message-ID: <undine-1796998507081186679-d9d19218115a9f96@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-262927@kernel.org>
References: <20261210225710.74479-1-mhiramat@kernel.org> <20261210225710.74479-4-mhiramat@kernel.org> <sashiko-outbox-262927@kernel.org>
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

On Fri, 11 Dec 2026 08:53:18 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Can opt_pre_handler() still run while kprobes_all_disarmed is true for
> optprobes draining on cooling_list?
>
> flush_unoptimizing_kprobes() removes the jump and moves in-use probes to
> cur->cooling_list without waiting for Tasks RCU.  On x86 and PowerPC,
> optimized_callback() is preemptible up through the kprobe_disabled()
> check (and ARM does not check kprobe_disabled() at all).

Good catch, thanks! I forgot to call synchronize_rcu_tasks() in
disarm_all_kprobes() to synchronize and drain all in-flight callbacks.

I will add synchronize_rcu_tasks() in disarm_all_kprobes() and send v5.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

