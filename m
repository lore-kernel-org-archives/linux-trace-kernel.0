Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586630;
	b=Xhs6E5IuT/eZ5ldOEoPtRl5c7sBV1tseUYEq84u2zQIGDcxIyJGMDwjcD7tOcCymOhzB
	 He0xg13vN9/GHgV4x1KXEXb2l73tJ6Uot9jh+P4wYC+2pa3OwhDW9v9IM2Xy7gkOC8s2z
	 F3vLw74dmcbonaBX2CwAd0IKHJJfik15b3X04gH4MI0HQ9dPck/dOuwDVwInxc3txPMhO
	 B9iZO39KAama82gnEI7A3At07Gvp3fjs5qbWD2hOtumb1XRnP/D56vwcYFd5uFZu7PEc0
	 cvJyv/SPJRFB5Bu7dL0IcLKj0CxkQQqihzNG+xWY0IyLbU07sc/28UH31jz5u9Am1Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586630;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=mXNkPNLo0D8b8a+OvQmSJMf3YG9pkbygHCh0ufjQp80=;
	b=wxWt4yXwyRFsQSH/yc0Rg32DpyeAr1Dhw+s+XYijZlC1APwXzFiKWOFDXJkh0Sxh0wzh
	 92WU82o+3B3ft3HO/ceUnf3JvtSwsfLsRNWrMxENz8aweLa3BCDlkI3Rc/BRR4e51bmwL
	 ZkO7dP1goOI4YlDaM0kX1Hn94O0s+OJ87sq7KHyV2YlpoM+zOCU6pkVpnmqGMVw8BXoNP
	 P0HljUfh2XF6dm/i9BSnJiEXrZtjL9ctdCV+OSii5kbPtwBuf9JDSo+2WM3fYVEozxC3H
	 81ciq6fcBunb3ZtaLXWmKa8T5uKjiHnEiwutNeGjgKhT1j5XfbXBZ1ohZvilKyWeDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YDe+RBea;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6ytojzBT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7D4606A31F;
	Sun,  6 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D7D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=YDe+RBea;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6ytojzBT
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796586626;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mXNkPNLo0D8b8a+OvQmSJMf3YG9pkbygHCh0ufjQp80=;
	b=YDe+RBeaFHVLy5XXBEFlSTB77OZb7CzYvVmu7a6eLhVDBhFuGPqeGf/DfBnbPaKkgyi/gY
	nL+3NTXZwBwaVfaHDb/KrsXDKH6nwDRsWM3gVE//+L0wDVG0Clv+CDVLzTc3cZ6y+p32vJ
	AdPyHMSsXRibamSzbYypSufllGG6wDMbElTeLQMgkd8gB7lOjsJqappI8oDX/kNmVauBnX
	Q9ArGClDIaWD+RzPvnSp40ecJ7eB4LOHF8afy44B3ZXDCT+0bGghampHxOI+dOxZJFg0Un
	eLb9PTGA4/PjUsEaxKMTEb0smxiMSfkpL7UF2Wd2Q+Wvl/+XGNKdCzbKj8KeXA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796586626;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mXNkPNLo0D8b8a+OvQmSJMf3YG9pkbygHCh0ufjQp80=;
	b=6ytojzBTjjNGA8sg9SaQgc9VzBgo5vS8PMsPDb1izxdZGpLBvz6mPe+fdG/oVnb6+5pFTx
	oowdyrHzlgAigCAA==
To: Gabriele Monaco <gmonaco@redhat.com>, linux-kernel@vger.kernel.org,
 Steven Rostedt <rostedt@goodmis.org>, Gabriele Monaco
 <gmonaco@redhat.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-trace-kernel@vger.kernel.org
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: Re: [PATCH] rv: Fix BTF confusion in rv.h
In-Reply-To: <20261123083709.62502-1-gmonaco@redhat.com>
References: <20261123083709.62502-1-gmonaco@redhat.com>
Date: Sun, 06 Dec 2026 20:50:26 +0100
Message-ID: <8733sayyrh.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Gabriele Monaco <gmonaco@redhat.com> writes:
> The private rv.h header includes directly the private ../trace.h header,
> this brings a series of unneeded dependencies and, if included with
> da_monitor.h, may cause failures for duplicated symbols in BTF (namely,
> the events symbol).

I presume this is only an issue with the BPF series applied? Should we
stick this patch into that series then?

Nam
