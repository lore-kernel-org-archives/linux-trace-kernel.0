Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798354072;
	b=nJokK1rYulYUoPTGGrTJPXkAFduq8fWh0gryPZip1EILiaiycUJQMBB9f5qB5eJWfpGG
	 iT4iuOTY8PGIYz7NM2V3agFqLOPrWWMkaisVHrHl2DmczzuVrGby3Q4Fd/ZJtHVj0cBOF
	 RcWA/rjNlA7LxCkExuNS+YMeiWjF00rTQqHKcp8NK80l7D0ZRJSzCREomfNbaLSoo0wc2
	 KPiKKNiCYeaqWTwE5dfq+6HVFmR0BGFbGkK4Z6zXdF1WCsW88F2HpsButL03ypKaHXXNc
	 127elbgqPFkbakUGe1qfvE1uuF3+Ht8NQJe8y+QricJ/ZS8EgggfDYL5jC01OhWi4KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354072;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=dlsPjaJAqGfyZaaJTQhePuJR1Ask6CRacF4OGrECcJY=;
	b=RYJX0NUCkdEKonkeoA4HZqczq9rG+DUMLC/NK8C+MXWRl2T0qCEU1dKCbIawv/J/+33Y
	 j704XcKzKw45WhzbbTlxG3MIMjhIF6SOd/iZp2PoKTDX/b+Wr73YBztlNYxTQy/ZRJTfv
	 MzP95/R9eMKj+7MFJ2dWYMb3tZHdrq43YOUIuQipm4NrCd+af2y1HLVwrzKPPAWylfkT0
	 OdRUqvP5v0+YxpYii2gI7Rs5LjBwUDQ+y+90YCpcXOznoEhMN7LIxw2nUQZiUF0tlMFao
	 idp+P+w89OO1zaNQmMdd96xxBGSpwwhtaOT9HwfILe/mmbbRsP9UvPLgZ8pnWEU+VcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYNM0rW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4110606A31A;
	Sun, 27 Dec 2026 06:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYNM0rW6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798354071;
	b=3is0TYhsWSvSEFcMVNXzmBrxZRaGyFguoPhtP0HE0nwsfCXNkM5sJHJ26X9TP4idc9Nr
	 4V2s/DR7kRKa3j3wmAkwFcGI7UlEjsyb3nupqfXS7U3lop/ppphs/yshdfT+T/OKTnQ8r
	 XUsj0dKQSXdErPi6edJU4lIVhDkdEYcAJY2T3okpSnIR9s34+mdV32yyVkd7lJy5KKNVl
	 iurZ+kpu+ejmfUj+a4VTjiRPOezoWKgubox9dXCqIsKw4aug+sYnrohmF4GIwmsCHJvQC
	 xkSinLDrO/GHVeoJQodH/6W1DniTjO8r8FXg+SNXZdgCVZyiSHa4n1RyWt0Ia+c4OWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798354071;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=dlsPjaJAqGfyZaaJTQhePuJR1Ask6CRacF4OGrECcJY=;
	b=arQdYv02/h2nUuFBip9QJr3xfVr5xqJ4ORhOi68m+bzX8CX8QTirGtMuHUK1ixdgSPXY
	 M2bKGNtvgKF5SKMoFRg/Hc/7wAOjRHHiyCSA5bwdGLJMsijClURGGhgl+V2cr6eugs90W
	 Cna/IHG6YjPHSo2oqis5CbpEdyYGCV4k9y53v4CTPLHXFuAMaeEbS8I+PS0Q0gCkH2yGr
	 WNuTjNQT9Apvx4diNCaacMvD1EQjza2D8KEul2GJYe6Kflrpuy7UgTYDZ8lbSRw8yy9m3
	 Mvtu2wvrttHAXwl6wWiTnVZB16WSTtBQvlQhKv0dU458vtGza/rOV9doXmy3qZ5/3rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA2141F000D9;
	Sun, 27 Dec 2026 06:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798354071;
	bh=dlsPjaJAqGfyZaaJTQhePuJR1Ask6CRacF4OGrECcJY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YYNM0rW6tB0ewYvCoIzS6sNNsrZ5F7CVJiAjMNdxHfYbkP3DScyPnELm2nwZ+tJTY
	 kbv9rdMHr8hrcMBZbjvz0LFuxtX51a3YcA6bETfhz0i7xxY7c3y+xbjmeJOInoxomp
	 z4mzMKZeMeh83duccc1nXNgtlFnqLJ4VbhWTrfTrkNMar2mREzeIconiLWzAnc3Bej
	 JuLLI8FIXFKNLL+HHzgI+83lr2DT4ucsYOf6os9Tq9efWMUjSoKNptSc0nJUlIRulb
	 0MHuFEGr3aT4ZNBADSj5ORk+uVIxZGfRN9bPZDzYPkyjzT/U0Q/LY7UTkyj81M+CpW
	 +1d7XIpnCmjyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D17A57FDD;
	Sun, 27 Dec 2026 06:47:50 +0000 (UTC)
From: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>
Subject: [PATCH RFC v2 0/2] ftrace: Validate module records with checked
 build-time symbol hints
Date: Sun, 27 Dec 2026 00:47:48 -0600
Message-Id: <20261227-ftrace-mod-weak-rfc2-v2-0-07fc86074f69@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCQAxFf6VkbbBGqOJW8APciotMmmmjdCqZ+
 oDSf7fV5Tnce0bI6qYZDsUIri/L1qcZaFWAtJwaRatnBiqp2hDtMA7Ootj1Nb6V7+hRCLkK+y1
 FKSUwzNeHa7TPL3uB8+kI17/Mz3BTGZbgMgucFYNzknZRvVtjad1xHtRhmr551awlnQAAAA==
X-Change-ID: 20261227-ftrace-mod-weak-rfc2-a6b832fc0cba
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Luis Chamberlain <mcgrof@kernel.org>, 
 Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org, 
 Lawrence Lin <deduce@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798354069; l=4507;
 i=deduce@gmail.com; s=default; h=from:subject:message-id;
 bh=2Sbn3UqZvcgNiUA8kGO4D1AFlzhu9RrsR65n+mgNrZc=;
 b=TIa3U60P4Wlb3BrKyejuvhlMQ83CF2WMjMocZ4jnLc44zpXzZBnFBB4ZNyBxHxBnwwIiLnazn
 PXfBHGhqaEIAEcAgSqL3WAJx9qQ+S3FQgRmYaTA5s2mQjtxWYXZ72Lf
X-Developer-Key: i=deduce@gmail.com; a=ed25519;
 pk=Ws6hmG/zoco3lMoykbeaYjo9S7a6sDddQY8EALjp9cM=
X-Endpoint-Received: by B4 Relay for deduce@gmail.com/default with
 auth_id=1106
X-Original-From: Lawrence Lin <deduce@gmail.com>
Reply-To: deduce@gmail.com

This follows the build-time RFC discussion with Steven Rostedt.
The first RFC removed overridden weak entries at build time and skipped
the enable-time check. That was incorrect for modules whose local function
symbols are stripped afterwards.

Steven proposed a build-time section listing the exceptional functions
and keeping the kallsyms lookup for those records. A sparse weak-only
list cannot detect ordinary local functions removed by a later strip.
This prototype adds positive function-symbol hints so the kernel can
verify that the common records still have a usable nearby symbol.

Patch 1 extends scripts/sorttable with an x86-64 module mode and stores a
four-byte STT_FUNC ordinal per __mcount_loc entry. Patch 2 verifies those
hints against the actual loaded symbols before call-site sorting.
Any mismatch uses the existing mainline validation. Zero hints request
a full lookup, bounded to 32 entries before falling back to mainline's
sorted table. Records and call-site NOP conversion remain unchanged.

The per-site table is a design choice for discussion. Compared with a
sparse weak-function table it costs four bytes per call site on disk.
For the tested 52-module configuration, 50,705 sites add 202,820 bytes of
table payload. The table is non-ALLOC and is discarded after module load.
The ordinal lookup array and exception list are also temporary.

On mainline a79543c10b20, x86-64 GCC, virtme-ng with 4 vCPUs and 8 GiB
RAM on starship, median of 10 warm-cache loads with the same config
except CONFIG_FTRACE_MODULE_HINTS, including hint verification time

                      mainline       RFC v2
  amdgpu init+enable   16.638 ms       6.219 ms
  amdgpu enable        10.791 ms       0.061 ms
  xfs init+enable       6.088 ms       1.624 ms
  kvm init+enable       1.853 ms       0.775 ms
  amdgpu insmod       152.128 ms     142.839 ms

The kernels carry timing instrumentation. The RFC kernel also logs the
selected validation path outside the timed init and enable intervals.
The patches do not contain that instrumentation. These measurements
describe warm-cache loads and are not a cold-boot benchmark.

All 185 selftest outcomes match, with 90 pass, 0 fail, 9 unresolved and
86 unsupported tests. Normal, --strip-debug and --strip-unneeded KVM
record lists match mainline exactly. Stripped amdgpu lists also match.
There are no kernel warnings in either configuration.

Missing, truncated, invalid-index, all-zero and reordered hint data use
the fallback. External module weak overrides and module load/unload with
function tracing active were tested. Changed objects build cleanly with
W=1 with the feature both enabled and disabled. Both signed-off patches
pass checkpatch with zero errors and zero warnings.

This remains an x86-64 RFC prototype. Other architectures, livepatch,
Clang, allocation-failure injection and BTF integration are untested.
The per-site format and the 32-entry threshold need maintainer review.

Changes since RFC v1
- Preserve all call sites and the mainline validity decision.
- Check hints against the loaded symbols to handle later stripping.
- Use scripts/sorttable instead of a separate mod-weak-mcount tool.
- Make the feature opt-in and retain the mainline fallback.

This implementation and its local verification scripts were developed
with OpenAI Codex assistance. The task was to follow the maintainer's
build-time direction while preserving stripped-module behavior.

Previous RFC
https://lore.kernel.org/all/20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com/

Design discussion
https://lore.kernel.org/all/20261215155952.40471032@gandalf.local.home/
https://lore.kernel.org/all/20261216103549.2be70931@gandalf.local.home/

---
Lawrence Lin (2):
      scripts/sorttable: Generate symbol hints for module ftrace call sites
      ftrace: Validate module records using checked build-time symbol hints

 include/linux/ftrace.h    |  15 ++++--
 kernel/module/main.c      |  20 ++++++--
 kernel/trace/Kconfig      |  10 ++++
 kernel/trace/ftrace.c     | 117 +++++++++++++++++++++++++++++++++++++-----
 scripts/Makefile.modfinal |   9 ++++
 scripts/sorttable.c       | 126 ++++++++++++++++++++++++++++++++++++++++++++++
 6 files changed, 277 insertions(+), 20 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261227-ftrace-mod-weak-rfc2-a6b832fc0cba

Best regards,
--  
Lawrence Lin <deduce@gmail.com>


