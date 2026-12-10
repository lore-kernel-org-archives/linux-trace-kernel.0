Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944288;
	b=4f1on3EyzfgYeQShxvWVC1q4OHW79ywK++wRSORwCDWrhxFGJ5W+Kzvau3LSpY/FkUW+
	 pWFMz5L1/7IDO0Y8ZLaqwlOn46ifJKHkPmVfH93UslbjOyGdD+FcX+C9+OUQ+LBcomCfQ
	 2IO36bxAQlfdsC5v9e5TLobSMqIuHwJA/cfakYpawW0fiuIDfluUdBKv+/KMATVfFCcVL
	 lKXlYhWydweeTlhs2HvB8usm5sWLnRbrYohYnqaAc/U7xbH2AcuILwvmikalNSKzvt91R
	 v8DFiVVPkcpA3I82Xs6KBw8qhOptGpXz9PeaHk6ArvaCZXW3jjL8bJZOOlFM7s0nu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8FhLWG37nSvv0VgNPp+Lie9QdCxO5Sbx27jvT4G+VJY=;
	b=wNm2ElCqodZKRLAZNespEwyIAlKRsdVst4wpkrrNWaFd1wuztqqPxIXjc9lQGGjWJ3Q3
	 dF/UUiMxKL79OYh5PxXeR5W+p+/FQBS+yV/At3NuahInw30VVK+yDZzbV9/Y1TkGphQo+
	 W78dLQsJ0kB8gj4BLE9VwR/0/XS4kH/R7SaM0SSCasnAC4RUrbq188LCXURPNVNXgWY3h
	 Kpg4WoSLZEja051A7YrNBbgjXWYM1PVgHDqI7G5Yuzfe3R14eQYhLomBsLIpiF0D9Qe/4
	 Dz6ktmnKxBKPnha6MAA+MKB/zP0jYqsHntqLw3mBGnxfdrUneg7IfAtF4ZPwycm6QXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCxVuism;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1AE606A688;
	Thu, 10 Dec 2026 23:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCxVuism
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD75C1F00A07;
	Thu, 10 Dec 2026 23:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944287;
	bh=8FhLWG37nSvv0VgNPp+Lie9QdCxO5Sbx27jvT4G+VJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hCxVuismxYnh4r3mck7Vgs2QAeB7xIiuWPPMkiizN2MVd9fH+ZAuNRwuQDSzN2l9j
	 3I0quPIAZoQdAlzKTrGrtlDw4VypnV9QD2CuKMrT8mJhlda4hDAsCzAQ3lSoCEbCC0
	 v6BjwF2Uo8nMSJCqig+WPZFji14v+8i6uu+I8wusoEdkJOcZLl90N2gzbMhse4FDA2
	 TnCqSTrvxdiRVuFOJeyrgh089DYKpJG0ygBysCo+wq293HVbLmja9lRaLPaiJxSFNZ
	 LhwtT+KKxlPJofFKPOcduTtCulqE7MbXHcRSYtXdYgmbmag6V4q1z7VQBm6BqKXvLU
	 xeax2aObMO7Gg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: david.laight.linux@gmail.com
Cc: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H . Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/tracing: Flush persistent ring buffer cache on panic
Date: Fri, 11 Dec 2026 08:11:22 +0900
Message-ID: <undine-1796944282808776589-573b72f82b92329c@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261210083741.2005add9@pumpkin>
References: <20261202053440.2609843-1-mhiramat@kernel.org> <20261210083741.2005add9@pumpkin>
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

Hi David,

On Thu, 10 Dec 2026 08:37:41 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> > +	while (start < end) {
> > +		unsigned int size = min_t(unsigned long, end - start, SZ_2G);
>
> min() not min_t().
>
> I'd use 'unsigned long size' as well.
> Or just change clflush_cache_range() to take an 'unsigned long' size.

Thanks for the review!

Since this fix is targeted for stable, I would prefer to keep
clflush_cache_range()'s signature unchanged here and use min() with
unsigned long size (clamped to SZ_2G so it safely fits in unsigned int).
I will update this in v2.

Thank you,

