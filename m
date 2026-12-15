Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348899;
	b=efmdqs2rewBAgR8t/UKE6cUTVoX3BgZv2OIbgXFz0TYTKjrV8RGrLyDeYI4k1iv4V/bW
	 5Q0fd1MzAdFvMkCdWe6k00RQeYA2A3w8uaoBMVyfuXq1ij50V0T5LVIXIgFuyxtHNF3sM
	 pli8L6T/Mk/lltDG1KeDPRm/J4m31Ehw3uiN0CRAFAzOuikbvj3+wvmqIxqB2ULfhxr4E
	 n1Xn6kGlStGS+t0aQnoQSkCJzNfdBsO37jO/7fXfLDJw1iRftEFvY6JwqnORM5q1o8t2f
	 etaMD/01VGQgJ/VV7FVY7zc9Gi00VRoeQps50gIjQ419yyH/phtjCwPWumYs8QFaeGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+1t0A+pjpQelwKqOvL7Tckl8xiZm9EtnVcscgrNUang=;
	b=F/a9HzDHOfBJSO0p3prWprOsAckV99QZVdzqpzFAkWIVlBIk+Gn6xp4U+GwH6t3LyVL8
	 Z8qfFA5jicM7jBELDLHMehnEZ+vCMOp/ScYkt/u283tzMwUfUNvwkifhY4vC9KM7OZ/Zb
	 U8js72xoQZpktTc3MiNoJXxRaNCEnskDCGdXgLrnJ5PPsgJXZzvwTG7tixwFpzPIgfQjb
	 wyNNIIjzxDbUtysg8i1q6e4XEm/1evZO604H6ZS8ieS2Y1wazcoS3lEIJ81a1d8YtRrkj
	 +qO9gsoLsPEi6HaZmpotsX1TboPSdVu6tce8Jdb/1YwyduZ3nLvzb7Bus2mQjAyFPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CnVS/niV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED64606A324;
	Tue, 15 Dec 2026 15:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnVS/niV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3F51F00936;
	Tue, 15 Dec 2026 15:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348899;
	bh=+1t0A+pjpQelwKqOvL7Tckl8xiZm9EtnVcscgrNUang=;
	h=From:To:Cc:Subject:Date;
	b=CnVS/niVNc3mfFJKLWRXiYKA67vNsXsYrcK1JYhtmSNGaiaecST9MJ2dlwB0bNnij
	 Qq1YTN/gR7K3v9vJK2eax+PtL8MIqU+Nzi7PKbLLAv2gYUo672XhJJ/176LXkVEeIB
	 spvE6mSIdbNcDxYNnU5A5YRIB5Y4ihjLDP9q5XNmAaf5lJ9KKinU1rdc0WPWXWTlch
	 yw7AhsZahKbjsoA7iQc12s/p0+bE6bZ/yWjML6qy434ROzPJDZXuVOYseLbSD+oRWG
	 zg9Ydzt6buAK1mXWYi1Vg1QgNmGgWrmQRxI+hUsdUERVGcRiGTYhUzuBgtrUpAFtSJ
	 dMs2uQiHWttYA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>, Vincent Donnefort <vdonnefort@google.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Catalin Marinas <catalin.marinas@arm.com>, Geert Uytterhoeven <geert@linux-m68k.org>, David Laight <david.laight.linux@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] x86/tracing: Flush persistent ring buffer cache on panic
Date: Wed, 16 Dec 2026 00:34:54 +0900
Message-ID: <20261215153310.55349-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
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

Here is v3 of the x86 persistent ring buffer cache flushing on panic
series.

Previous version (v2):
https://lore.kernel.org/all/20261211085052.19721-1-mhiramat@kernel.org/

Changes in v3:
 - Split out a preparatory patch changing clflush_cache_range() and
   clflush_cache_range_opt() to take size_t instead of unsigned int,
   and drop the SZ_2G chunking loop in arch_ring_buffer_flush_range().
 - Drop the misleading single-CPU wbinvd() fallback; instead warn once
   and skip flushing when X86_FEATURE_CLFLUSH is unavailable, and
   document this in Documentation/trace/debugging.rst.
 - Trim the commit message to be concise and clarify the per-CPU
   persistent ring buffer goal.
 - Rebase onto v7.4-rc7.

Thank you,

---

Masami Hiramatsu (Google) (2):
  x86/mm: Change clflush_cache_range() size parameter to size_t
  x86/tracing: Flush persistent ring buffer cache on panic

 Documentation/trace/debugging.rst  |  5 +++++
 arch/x86/include/asm/Kbuild        |  1 -
 arch/x86/include/asm/cacheflush.h  |  2 +-
 arch/x86/include/asm/ring_buffer.h | 24 ++++++++++++++++++++++++
 arch/x86/mm/pat/set_memory.c       |  4 ++--
 5 files changed, 32 insertions(+), 4 deletions(-)
 create mode 100644 arch/x86/include/asm/ring_buffer.h

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
