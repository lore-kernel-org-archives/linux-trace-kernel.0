Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134343;
	b=M4P8zLAgLLtzSlHcs73EYVG4LAHv/r6D+3Z3t3OHSKhdoA5Ny4T3JcjaUygq2gbzaseL
	 GNbNYo6BzKECw4Np8t7oClAK7etZ+hcD1FxYFBXAQCTjgJftieQk4GoCRMFHSuMWWRx2t
	 uVsQwU6rnuZQ/S98GQPLqeNN/sxQNU8z188filk2L9kKOLKdbB4ExGybY1xaeyapJx1Rp
	 Z3U573DU1zg+o0+neZrvf3DcUKuBCfWh2IWNkls3PuipCGy4tvW9+XkuVr9HW6Bu6CxOn
	 xy2O5OotG0EZrUNqCVDfGuYRYalwmTUjpSQo4Vy41rEcGMdB2TsboWNBQIqCXRPBMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3007vZ/yLWNAD+ApozdWor62Q1oNuvtnOk42sQpp2b8=;
	b=ED1M6lk/Q6UN11i29qk1ZhD0EfRaJ1pi2jjuvQu6XsA1YJoNeSZAz7iVKrzbhQ86qMcD
	 9IgTRgpkOBjpYbsVX9I4w8MK1hQhfiwPU/1qBdrIupX3qprk3j7au6Nv7wg/CyDPFYq/i
	 fnAL52IMlZTkz6et8KehhxPQxK+6sMBZzskyALHQk1I/osjat04IylJSvXrRyDFbnumbJ
	 9+WVjgAd2CGY4CCWHlNs7QcFtdH3GykvyJrAmvZCIId0B9R2XOhW4Ks/RAQfqwSrMJxvy
	 DemGS+/NmwuUuCcpw4OhK8ee94nuGtr3jSuOuKXgG+Rq8eFq8xV3aKS/b2xYDP2p5ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boeHEEi9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B749C606A322;
	Tue,  1 Dec 2026 14:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boeHEEi9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA7D1F000C1;
	Tue,  1 Dec 2026 14:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134343;
	bh=3007vZ/yLWNAD+ApozdWor62Q1oNuvtnOk42sQpp2b8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=boeHEEi9cl1gD6BUPFTuSX46/Go3E/tZWTMX6rSwhl6dNJgLwq4KMXKjUFESPJ7MZ
	 916CU3Buapbw/BCEjGeOyQW7hEajxsm5YGS9mJUkccd7AfqubJqvyEU1m67XHPQqrL
	 Gp1EjiN1ucuc5mqB0m4FUYsFirU9D/aHdTnxF0Kti3IFj6ZSHtsAmyG5UnZBZqa52n
	 hlEEeX43mWtIAUawnfOCbkvkPj3cDvTAEkt5w2D3FtJYZRuwyc8UK5GF5AiB47q5qD
	 uPqEKJmcJz26LyFtJ1B1tsouDPo32sWwErWDlxkv0/1hiPt2lj3Aa6HzEQH9Fbr7Af
	 QzD5o/IW/3u+Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jinchao Wang <wangjinchao600@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Thomas Gleixner <tglx@linutronix.de>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, x86@kernel.org
Subject: [PATCH v21 05/11] x86: hw_breakpoint: Add a kconfig to clarify when a breakpoint fires
Date: Mon, 30 Nov 2026 02:02:57 +0000
Message-ID: <20261130020252.32126-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261130020252.32126-1-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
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

Add CONFIG_HAVE_POST_BREAKPOINT_HOOK which indicates the hw_breakpoint
on that architecture fires after the target memory has been modified.
This is currently x86 only behavior.

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Reviewed-by: Jinchao Wang <wangjinchao600@gmail.com>
---
 Changes in v11:
  - Move select to alphabetically sorted place.
---
 arch/Kconfig         | 10 ++++++++++
 arch/x86/Kconfig     |  1 +
 kernel/trace/Kconfig |  1 +
 3 files changed, 12 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index ce6fe06838ea..740ba1eb2663 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -474,6 +474,16 @@ config HAVE_MIXED_BREAKPOINTS_REGS
 	  Select this option if your arch implements breakpoints under the
 	  latter fashion.
 
+config HAVE_POST_BREAKPOINT_HOOK
+	bool
+	depends on HAVE_HW_BREAKPOINT
+	help
+	  Depending on the arch implementation of hardware breakpoints,
+	  some of them provide breakpoint hook after the target memory
+	  is modified.
+	  Select this option if your arch implements breakpoints overflow
+	  handler hooks after the target memory is modified.
+
 config HAVE_MODIFY_LOCAL_HW_BREAKPOINT_ADDR
 	bool
 	depends on HAVE_HW_BREAKPOINT
diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index c9e3325f2970..b0936d49745c 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -287,6 +287,7 @@ config X86
 	select ASYNC_KERNEL_PGTABLE_FREE	if IOMMU_SVA
 	select MMU_GATHER_MERGE_VMAS
 	select HAVE_POSIX_CPU_TIMERS_TASK_WORK
+	select HAVE_POST_BREAKPOINT_HOOK
 	select HAVE_REGS_AND_STACK_ACCESS_API
 	select HAVE_RELIABLE_STACKTRACE		if UNWINDER_ORC || STACK_VALIDATION
 	select HAVE_FUNCTION_ARG_ACCESS_API
diff --git a/kernel/trace/Kconfig b/kernel/trace/Kconfig
index 6200c3ea4cc5..5e2015d1d3b6 100644
--- a/kernel/trace/Kconfig
+++ b/kernel/trace/Kconfig
@@ -874,6 +874,7 @@ config WPROBE_EVENTS
 	bool "Enable wprobe-based dynamic events"
 	depends on TRACING
 	depends on HAVE_HW_BREAKPOINT
+	depends on HAVE_POST_BREAKPOINT_HOOK
 	select PROBE_EVENTS
 	select DYNAMIC_EVENTS
 	help
-- 
2.43.0

