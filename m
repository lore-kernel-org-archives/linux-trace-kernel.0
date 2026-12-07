Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679758;
	b=Zlmn/k75+9qbQBwV6sfMGrFtcgT9p9VxMTFDsOWS96GRhAghF0Dz/XKrJjpRxvsFjL3l
	 Uiz+FSTMo1YQlrcJrKxr0CpPErW/DoT2HSg5SmgNMdC8W1X+iJpAAObaUkkxQD/XlPGcA
	 WYR8O6sKm7NZ3h+aEuo9UvFAloeZMBfRuE50vu6qApD3jBxAhAHn18GWdjzLUXvwA6vLU
	 cgNqjqAR5LUNWLjz5W//E46dDOtQqbhUFSyT/tf4pF0WhakgX8O5KXA1Vqi1Prg/lWUmk
	 SRyLAFPyDRcrpiMm0o7Cfza4iLTwnouZwVV7VH+XIRV5TDxisCqg7SYfhvb0Csyxilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679758;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=Zs8r2vgawj1+iEZGqqkBXJTIx1qvnFA2u9mCqLj116I=;
	b=ow4NvW+imuHgcG20Le4eYb24Ih2zaPHlZvvRXXKwJ/9kSRWRjtaL9BAwUeN/6ZUq9Jg7
	 0sMhjFiDnvWJwK85gEP/568D8eymjYOLJ6y/lCsehuc0085Wo/PlnVG95sLA+YFSDS3QL
	 VqGupMMCz7rOTfzfHWDYWHQJi/SZ+/RdHpqfHH60+g1ggt/SFoq/jPBkaMkOdeA0PW+WW
	 2t0JcN/om/ithwW3O1mSQ9sYXgot0tBGaxJkOBHi9TFlFVfcVPQEDUWw9fJ8YXjqMZK9K
	 doDyMhj58dbu4etFGi7eLTqq+x0MKYEGJfU/W/EkAtgSg05QdJgD+E7oaN29jhjU+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IJUGeTm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A660B606A31C;
	Mon,  7 Dec 2026 21:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJUGeTm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D471A1F00A10;
	Mon,  7 Dec 2026 21:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679758;
	bh=Zs8r2vgawj1+iEZGqqkBXJTIx1qvnFA2u9mCqLj116I=;
	h=Date:From:To:Cc:Subject;
	b=IJUGeTm/J+Dl2tVEzU28Lc5cIMLzSnD5rkB1gxMxZvhZMruLCrWh2eUx9udcrge15
	 47DNYa/9mxOv7IE9dBaGUZ/LdAoL4LvMsbE1vfeLt2FXBrK/g5ZIrfBz1opbv+G5g6
	 gA0vNIVQwxN7E3fkLiwSZoK75Kfu7SNOutqOiRc76K6lxMfm4m1Siqs9SEJSMa4tEh
	 sMtBf1KVSTPdFssSVgsM+QnjVpaFEnY2Nn0CBo8ioHmnfg4WR9oqBpUh51NqmthKMN
	 xAlZXrPVt0V2ZJZm8cCppKn+86ha96vU0uXgQCTJO+BVEACDiouRy4DloW+DrFFlWw
	 3CIcWcHA7Ebxw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 3D9A3780043;
	Mon,  7 Dec 2026 16:42:37 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:42:37 -0500
X-ME-Sender: <xms:TSgXa3QnP1akHSP2c2zxQxu5WrHmiwVorYWJoQSl_9VG1gHRQNpTfQ>
    <xme:TSgXaznY1EgWgzBwzRJ1uqDYPCurY80F17mYF0ttPSEFdLbUXZqtChfknHH2NR1Vk
    6HapxJchdPhMgnO3iOpMnbjv6up58ESF6RyvE2gJyh0m8boEl2ttvA>
X-ME-Proxy-Cause: dmFkZTEaQS2vyjtS9yHqYICBXsGsA/4Vz/9Q8t1XGy4fvuGA+j6QrqBDiqn46EPFuYbhhr
    MYK+rDkdFNGO5PuTlSGBRHFGnLK3smUH3XSY3PqlHSquVBLbskKYfaNqbXRku2GJPtXJz1
    vCyfMNs66jBrmMiF9HF9dnoc3POwKOsouv8Z/DSONaKJFV80f+XqXdkX2VV9evxfa8y2ve
    wQ7p6yR/Fl11QwzYzn7B3wNPfLKmnKPiTq21ZKGOr0YQrRbsPg+WApLvc9yB6NiFlivPSW
    hQ1qLO+LmffpLaoiA1squnbcnXBrNKmi33gNys/LWMneSaNSejQ5x66pwcRIif77zECBDX
    jC9BKQRz3h/770oOaw81KNEO4yaUQgdkO8TpG2nC4Mb9rJtJR89EZFkhYP8iL2qQ7nfXzY
    wCIsDbY2BAL63GaPiu00trWcTdv1hfEuvjZnrDeCrIeFYKPb5ojaXo7Ivg+FrFdhN1jVX1
    sPrZDTMaSe0MRpFOEKlqPHXmflWi/Y+Fu1dtc2rHkkRp89/77gz/dR0CByGZpHZxroCUzM
    SGnVR0BAc0oemYdjfcC4k5XPBiR9PuGQuBq+PiTlHyHOP/vmTkaRkqV45yyea8A6wX1zsL
    W6fFzypnfwkA0TBSHFjStXcE/wVglz0BKSoyKIjm17FQ7AaW1WOnNIiyvZMA
X-ME-Proxy: <xmx:TSgXa4Z2WvmvS-b3WHKsqPJwkejRHMaoZv89w3Z1XUKRgHqjXqrS3g>
    <xmx:TSgXa-3s0ejthHkasqBtGjvXScd3EiPjE0DXtPAHpr27NclM8VP2tw>
    <xmx:TSgXaxr1q_wbTRMKetH2sflWhjNmyQhUu2nVYT5BzWO21euCdMnudg>
    <xmx:TSgXa_zmBuwPFM6CIDWASjI8uN7o1uXc5EWYZNYncPjXB27wy4vrRg>
    <xmx:TSgXa6ANEVO-D7-b_JnHZNfkam4HVJVYNML15djWqb47WG1Of_sILEof>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id DE52AF6008B; Mon,  7 Dec 2026 16:42:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaFrYcZdFvaR
Date: Mon, 07 Dec 2026 16:42:16 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261207201254.15208-1-mason@kernel.org>
Subject: [PATCH v2 0/4] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v2 of the AI generated fix for perf events on modules that fail to load.

v1 checked the module state in tracing, and as Steven said, that's not up to the
callers.  Petr suggested strong_try_module_get() for the same checks in BPF, so
tracing and BPF both use it now.

- Patch 1: a fix for strong_try_module_get() itself.  symbol_get() can hit its
  BUG_ON() while a module is unloading.
- Patch 2: prep patch.
- Patch 3: the fix for tracing.
- Patch 4: BPF uses the function too.

A few other places can use freed memory if a load fails, and this series doesn't
change them: validate_probe_symbol(), trace_fprobe_create_internal(),
register_kprobe(), register_fprobe(), and perf events on synthetic events that a
module has created.

AI generated tests reproduce the use-after-free and the BUG_ON(), and both are
gone with these patches.  The ftrace and BPF selftests give the same results as
before.

Changes since v1:

- Patch 3: use strong_try_module_get() (Steven, Petr).
- Patches 1, 2 and 4: new.

v1: https://lore.kernel.org/all/20261204130200.15208-1-mason@kernel.org/

This is on top of v7.4-rc6, and patch 4 needs the bpf fixes in there.  In
linux-next, patch 2 conflicts with "module: Add stubs.c for CONFIG_MODULES=n
module_put_and_kthread_exit()", and both sides stay.

Chris Mason (4):
  module: Remove BUG_ON() from strong_try_module_get()
  module: Move strong_try_module_get() to module.h
  tracing: Reject event references on coming modules
  bpf: Use strong_try_module_get()

 include/linux/module.h       | 26 ++++++++++++++++++++++++++
 include/linux/trace_events.h |  2 +-
 kernel/module/main.c         | 16 ----------------
 kernel/trace/bpf_trace.c     | 10 ++--------
 kernel/trace/trace_events.c  |  2 +-
 5 files changed, 30 insertions(+), 26 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
