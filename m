Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831146;
	b=W8EDp9CE8E/fIWNdr5PT3+64ZsJIktK+VGNBnPJS4mfOPmDRueHlIe4APOpGM+8Q1yHj
	 k61EMKcrJppI8XQFMkW9qjBZrZm8qawtm/b00+FAU/h+YOkQAbHv7rOx0N9WE8n5PIpOh
	 dL+0e8sPnLk0HQuIazn4mF8K1KaGvTpFQHJR5dZ5ygVltQBSAKUssuVb+2iQuwBiaATPT
	 /qX1/lDZSJJReN9WFFmdHXU3hoU3VEIOQU7hnEZ6rCnD8o9NQt7P49CYmB7gFYoljI8wG
	 AMPZDucSsJPXSblo1H2xlJEkMGu/jkslpVs+HN/r8GfCSTug8Sz2NY290jTIc1N8FlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=A4TlDkMfI4+oP1sDxuJ9vXeaABfJYpIpSfjamT+gC7g=;
	b=QfibSVa38UY/ku3X6xil+sQL5vz/zuhAco30HMr4LpBUp3NDLKmnJvvfYgede/EtSkUY
	 eYXyE2pr65jZ1UPngK2ofmnQ3747qSGtxH+2WKlsZJEehSWEF/mxpYGGkB469y9OiSFxc
	 4S8PUwcPP4GakKBqNKQtPG0CWayTfKLqR46nKRRJluXMCWAQBcBa64lqOZ/+wStSrwpEL
	 4yve6G4QIJH665fsHm9XtwXoOs7COf26YtWkB+LxTC5k7WE94qh1X+NC+Df8DXLbqW/K+
	 cEdcs+QWWQ6FXUYSeQON3sx9LciZKcatiiM2iZLPHLd5n21y/hMy3Yi3tNqBwpmrj/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeTVTxIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD99B606A693
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeTVTxIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E104B1F00A2B;
	Wed,  9 Dec 2026 15:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831146;
	bh=A4TlDkMfI4+oP1sDxuJ9vXeaABfJYpIpSfjamT+gC7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YeTVTxIRSi6Y1NUkwZIZM8avOO6uzTo6KpXKASU3/mtGyBrsBeIx/i+QN9Zy6jCRU
	 QJR1YSf4p/+qRioPVy35zbITYyb9PE2n471CcHfwom2iEeyPVaKt2uRNj3Vj5/ogir
	 liDAi3kyXQXFM4ofTfLQSyNSHKSZnwPV8mh9AfHK/JpDGWCFR1MMK3ytXf20UKHNJN
	 Sjy/DlF4X1dYXWvR8mNnlh+Tvd/wSC9sbHKHQoeUllc5iGElyfjQEQ1iHuwEkSVNQY
	 nLgbMhnaY/7nMd9DFb6RTLYhKQEFw9oM9Cqpdn9KS2ePOqUucA1eloQZ9Pnsi2835e
	 4ildJm0bn3rPw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 3/3] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Thu, 10 Dec 2026 00:45:43 +0900
Message-ID: <undine-1796831143961307316-90749818bafbcd72@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-257834@kernel.org>
References: <20261209014332.61784-1-mhiramat@kernel.org> <20261209014332.61784-4-mhiramat@kernel.org> <sashiko-outbox-257834@kernel.org>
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

Thank you for pointing this out!

> [Severity: Low]
> Can clearing KPROBE_FLAG_DISABLED here allow a disabled optprobe on
> unoptimizing_list to fire while kprobes_all_disarmed is true?

Rather than forcing synchronous per-probe unoptimization (which can be
expensive with many probes due to broadcast IPIs or stop_machine()),
I will check kprobes_all_disarmed in the opt_pre_handler().

Thank you,
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


