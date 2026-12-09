Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831387;
	b=aOmqIR9trZ4IvyZgSRD8x/TO4pNan1MUI2e1Tx1gFhNKOPrxCbGYcSkSKDSIvowrPjzw
	 LPWSArCIKpNUUsxGxTrBVtuFf3RBsaSoRxLKLJQXV6M2pibNFwNxBLZr0nHePkDJE6dRT
	 UtrcqaZc2SfSVnC5aQVOi+Bt143zAbicY9WZa0JUup92r469Wmb/41e8RybmmX3/N48zo
	 07WF/U6vhL66ccHFKcP+G3m3oh4HgTZuThL/a48YQinTi957yauIGgRkY0AUq3NLrNnED
	 KR5NPigyN66MsvT0K12Gxliauk4QCsV5S/HaEypTs8BcwPSxYIwfwgfmEEB7+s5NGlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yo4gyJayB+Lt53e+LwEMwyjlse0voexcUvFapH9ESH0=;
	b=bB9wAXJs4CcFREt0Hq9qPsUOjas0T54MAssU+baLSf7VqvO99Kxcvy51dhtlGs29cF6f
	 mp3+dLmkMKLNsSscbeHRJ1FWfSxu7T4SmI3mnP8CKqxOnc6c75vTGj/ZqabwpDX1caelx
	 cLA91gVne3pGEdNrmKqAwxzm8tbN0kexTNAWDu0mx+7qpdtNc4Cm4HcCiSjx65bNxYF8P
	 7lw65/7BOMGTp9XURyqwbMFcy5Bi4Lf+fvyE2KWSNMErPmnyp6whkEWbI/Wa2sI7AS4yb
	 kBRlibMeCKio1FluVgxckEjSX7/0mZBw9bY2Ouc25F9phfQ0rCV4GjZZjGAKKzFYslQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItJV1pd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870C3606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItJV1pd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731C41F0092B;
	Wed,  9 Dec 2026 15:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831387;
	bh=Yo4gyJayB+Lt53e+LwEMwyjlse0voexcUvFapH9ESH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ItJV1pd0hmOmQoaF/5IDqDUyhYidrc3F+JlBWrapbn4iM0UUDw2K+voKV5nM294NH
	 8X6GpAH5BYR19FF2DA8c1SkJTnkEnZ/3zdHazJDXHe5PVJMoy6VLXn5xz45OI+Db5G
	 XuRtz+3Ab7hV2+8gTfClmwxcNxZqjUKsOtQe9t/D2Inx6YjV4+6wWiM+zkxKFFFvN+
	 Cc9Te+pz8N3YsGd+u4eJkamBjRf0Z04zkoLCfCUMmEsvV5wL1UCzrnIWI44xRFLhp7
	 rdT3OQe3i9fXqCUMtVBGBxX6iBiaZNbyad7b40LWOx/yYuLM5ZfiE8muvVOYj2ta1Q
	 6vACRpN5pbGow==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
Date: Thu, 10 Dec 2026 00:49:44 +0900
Message-ID: <undine-1796831384752987880-6591113733d7bd29@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-257835@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org> <20261209014332.61784-3-mhiramat@kernel.org> <sashiko-outbox-257835@kernel.org>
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

> [Severity: Low]
> Can this cause __disarm_kprobe() to call arch_disarm_kprobe() twice on
> the same probe?

Good catch! Let mi fix it to check it already called arch_disarm_kprobe().

> [Severity: Medium]
> Does forcing synchronous unoptimization when only kprobe_disabled(p) is
> set regress perf and tracefs kprobe attachment?

Indeed, tracefs/perf always registers with KPROBE_FLAG_DISABLED and then
enables the probe right away. 

OK, I will make reuse_unused_kprobe() only forces synchronous
unoptimization and disarm when kprobes_all_disarmed is true; when only
kprobe_disabled(p) is set, it returns 0 without clearing
KPROBE_FLAG_DISABLED.

> [Severity: Low]
> Should this check !list_empty(&op->list) before calling
> optprobe_queued_unopt(op)?

Yes, I will add the !list_empty(&op->list) guard.

Thank you,
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


