Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831478;
	b=CD+OjrUkmxh6DuTXfvVfmbKNkIqpkzfhAyLKWnwO8/WCNvkEnVBpYcMHaJvlEffoDNe9
	 hMLZFLOTJ0sUf2XLmRsAFqm3d0HcSXR9qePzKoCIdyuYC7+7gP2dA8RtBWiHkiA2n4GeR
	 bwXRRqHb12ODVI5mSznUtEC+9D97KtBiAHnD8HZIJHIPKfYI+JG3onkYjgxEkZBkfD1d3
	 tUcvohJS2pJWm0Exxk7UYi/gMjb7/0A0FYfNGezx07B0i0JZFAC4QR3AJ7CBYdeBjczby
	 mPUVrdJZT8WWlZAmZcb922fFTH8jebRnrXo/hHLR8gXsj/nnfheCSmfLGIXSAfJRI2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831478;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gHlLBpg7LCxSIYELco/O/GhF44AxPDW7ndOAye4XQPE=;
	b=jY7ubGD5jibQeVNXlcz5tv6YHGmN6xRVHgl1T10QsqT522KyO/TghvMghiYB0lYXNetA
	 xKPYVeAFo2P8io7yE1/RjdXrdk+rXSZFcHbeTTG971zdXjiJitcJ7UB9UwOId8bLnndud
	 qgH7lW9MchAfoJd680lFnnWgQcmuFgO9Ku7Wp/8fRSaDpXiMhyCWU6DUCYBkkWigLrUJA
	 k+rXhOTmfTdtyCweEAYsEAtNBVHWqjoG8HxW7GU3FZyCUzFJJuN9ThZl8h7MqymybhIKS
	 EwkFF4hxt1XS7Z7OfDv0xmxZa8nzHJu42XfJe1aPaUicDKTZxx0EFY9lu0nvYZSwN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7NiyoAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1BA606A31D;
	Wed,  9 Dec 2026 15:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k7NiyoAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F1B1F00936;
	Wed,  9 Dec 2026 15:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831477;
	bh=gHlLBpg7LCxSIYELco/O/GhF44AxPDW7ndOAye4XQPE=;
	h=From:To:Cc:Subject:Date;
	b=k7NiyoAw/Jk8qXcByk55RpaHvtbzFie6pg2EOUctLfj1bmqv5QL4W9aZxFXkDvDS7
	 2c1K62bV6cUPmoccwy77YWd5Xqutx/JEMDZFCDuEmfqzMqkZJIvWKMBuqmRLSCu7ZG
	 VE2Yw71Gx7836FJGLaO3HNjwCBiGzlHDRAw8TNaTMlGnD7f2XYe7R3TBakO1SEcIv1
	 l6cUxvareUDrXuxlbbVDQSKrU8ScAQly8qNffPT7q4Qr3zz2y4ZBdPm/nPWw0A4xbX
	 nadJRS+QYxPEfhloltGsFZaWqUVKLMdO3aiPk0r69LeFX8cdjfC0XuPkKmS1xbrxup
	 2PT/eedsciVfQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, "Steven Rostedt" <rostedt@goodmis.org>
Subject: [PATCH v2 0/4] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Thu, 10 Dec 2026 00:51:14 +0900
Message-ID: <20261209133028.65491-1-mhiramat@kernel.org>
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

This series fixes three corner-case state-transition bugs in kprobes and
optprobe (`kernel/kprobes.c`), followed by O(1) optprobe queue-state
tracking. These issues were found while formally modeling and verifying
the kprobes/optprobe state machine in Lean 4.

Here is the previous version:
 https://lore.kernel.org/all/20261209014332.61784-1-mhiramat@kernel.org/

Changes in v2:
 - Patch 1/4: promote already-unused cooling_list entries to
   freeing_list in optprobe_dispatch_generation() for 1-GP reclaim.
 - Patch 2/4: keep reuse_unused_kprobe() IPI-free when only
   kprobe_disabled(p) is set; return bool from unoptimize_kprobe() to
   avoid duplicate arch_disarm_kprobe(); guard optprobe_queued_unopt()
   with !list_empty().
 - Patch 3/4: guard opt_pre_handler() with
   READ_ONCE(kprobes_all_disarmed) so probes on unoptimizing_list cannot
   fire while globally disarmed.
 - Add patch 4/4 to track optprobe queue state in struct
   optimized_kprobe for O(1) optprobe_queued_*() checks (placed after
   the Fixes patches to keep stable backports clean).

Summary of changes:

1. Cool optprobes when dequeuing from `optimizing_list` in
   `unoptimize_kprobe()`, and promote already-unused `cooling_list`
   entries to `freeing_list` on dispatch for single-grace-period
   reclamation.

2. Fix `reuse_unused_kprobe()`, `do_unoptimize_kprobes()`, and
   `unoptimize_kprobe()` when kprobes are globally disarmed or when the
   reused probe cannot stay optimized, without regressing disabled-first
   registration (perf/tracefs) or calling `arch_disarm_kprobe()` twice.

3. Clear `KPROBE_FLAG_DISABLED` on the target probe (or aggregator) in
   `enable_kprobe()` even when `kprobes_all_disarmed` is true, and guard
   `opt_pre_handler()` with `READ_ONCE(kprobes_all_disarmed)`.

4. Track optprobe queue membership in `struct optimized_kprobe` so
   `optprobe_queued_*()` checks are O(1) instead of scanning all
   generation lists.

Thank you,

Masami Hiramatsu (Google) (4):
  kprobes: Cool optprobe when dequeuing from optimizing_list
  kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
  kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
  kprobes: Track optprobe queue state in struct optimized_kprobe

 include/linux/kprobes.h |   9 ++
 kernel/kprobes.c        | 259 +++++++++++++++++++++++++++-------------
 2 files changed, 185 insertions(+), 83 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

