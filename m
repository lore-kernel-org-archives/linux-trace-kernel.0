Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381810;
	b=mgfGDfpVg961QaYaueG0chg5G8SnHQ+k/JdBETQ2EP3ydsMU6qbpzKaXFKB8B4AUBeDO
	 PEgvnpQF4U6xPVzfxJOI2oIU27fn2VkkC9mV558VbvBH5tAmuaDVBOXY779LPvLE5y87e
	 mp7j1abyDSCDLnoSDB61Snm6rAZCIb/ZySZwtjKsa5oeDNPqrhRX2MuDQGus791U0l94I
	 ToNVb30v72Je/E9tqx54W9CyOoV9Kyfl1THPCWwHOTONzbLWDtyCnhb0VSBI7gEqP1W29
	 09ffu2ez5qVzlPFzLjOsnVnyaHyw5F7/ShooQBqZM2WIsJTiSTP5JI3Mxbsi/fuLMEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=1Ww4CbBAR35C7Ukvo/5yGpimZkt4S45xsehH0TwVNWQ=;
	b=C1kdbfofGWc4b2Y7o8TO0ba03jx5Gr57N2fk8I+MBnMBaHCAe0LGeSeTpKcwqTpDbWmz
	 DnHWUZdzz+2rBSc0/87foDfpab91iEihJdIlYJXsWdMpPl4ElcFOOcdfevx1ngAu+HyFj
	 cvCQeQ4XZF5anztjNE4t2ww+DGQ36+a8FTpB77vrf5cBELlpz0DQ8+KYo4snAmlAzHLCI
	 +P9L0NajgzVE5vv03zSxu2KPIfpIK2YZ9b3rSNqk+CSXVcUDQHvnRZQij9m9Z5x7p/kmE
	 5s4aghQcckwG3xdavoXBTUNYIKX9jvA8QQdD2AYqMZN5U3o7myceCQvbr6QOnY9t3Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxT6EThI;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A316606A683
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A316606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxT6EThI
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0461e040so670259f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796381808; x=1796986608; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ww4CbBAR35C7Ukvo/5yGpimZkt4S45xsehH0TwVNWQ=;
        b=FxT6EThI85lpr6yLFUfa0RyQVDupiLaokUH2E5SMCSY3IpSE+tutHrN4kOQV7SgsQO
         3Bh05eZ0pKxwXXOBB1Snm/rxCwhj2mfv+DDTAZZyxj4ew8wouPuQQ5slj/vgxhUcVPoQ
         R1L0U0anlCuJatXqaWqTexdm0aDJypul4YCkwv0ygTX8wSHxMG6OxShEsuYVvgj+bqwH
         hJiWNru+PxSp3cPs7J7/xMjJQ2UY9pNnRwvAdZdbKYoYw2pG+1PhGxDrniHDo6H77SNX
         SgpOm7364hEyvMfrv5BYLP2os+p5hxvcCOAMTQFpwkijTb20aq2h7HTd+4qwhogm3q39
         AWlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381808; x=1796986608;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ww4CbBAR35C7Ukvo/5yGpimZkt4S45xsehH0TwVNWQ=;
        b=gVKLv0jxDGKK//uI9F5fbxy4V354vl37Io+3ZH8JyudfznHCpAJq80q9Afkg5B1HnO
         cmAfbiX0Qo0cKq1ZTOssUbEjQL+iz1QVLYfZTCj/HMDXH3fe/PXwfDAYJFKigXdOuWF2
         EiX915sTbiXrHNeYYpKHXYwyJFo+6wpYzqhtAWEWsZ7OKIuOQaLYhCu8Fd2ySSNcGIV/
         dLDJsZraiUy+Vcspjm986qcQwDgVvktH42TRzjcFW9G0vSfo31D9Lnti+i14PPD+NZ4D
         nkJ757fYWbu2J6yDR1mDke+hjrh4lFSD9fCFk7gyl5tJC+qSXsph2FF9ScTZxJSX2HF3
         nY8g==
X-Gm-Message-State: APuU4Z/6FMRseLuvnX86Y+kr0zuf+vF4Jt98E6XaQu5c9b7YVmOSLVaP
	avRep+NSeVnAV2ib0ImwtE8kvj2XtSzsT4bT/nRa1TJy/qwe6G+s4ubyJ9Fbu0P1QadGNQ/2ATO
	48kea6GsU+Ksz2L3dty2ugw==
X-Received: from wrru16.prod.google.com ([2002:a5d:4350:0:b0:4a5:aaa3:3335])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4383:b0:4a6:ed6f:7a6d with SMTP id ffacd0b85a97d-4d1ea1d5cf7mr3721688f8f.28.1796381807791;
 Fri, 04 Dec 2026 02:56:47 -0800 (PST)
Date: Fri,  4 Dec 2026 10:56:06 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204105606.3819690-1-vdonnefort@google.com>
Subject: [GIT PULL] trace-remotes: Updates for v7.5
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org
Cc: linux-trace-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

The following changes since commit bd9a57b57a8b3efedfa19449f3f42b15bda896dd:

  ring-buffer: Annotate the speculative iterator event copy (2026-11-25 09:20:53 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vdonnefort/linux.git tags/trace-remotes-v7.5

for you to fetch changes up to 4a73b49356832a080cc81e169b7a9aeaf87b5c33:

  Documentation/kernel-parameters: Add trace_remote (2026-12-03 19:10:37 +0000)

----------------------------------------------------------------
trace-remotes: Updates for v7.5:

- trace_remote= command line

  Following the trace_instance convention, this new command line option
  allow the configuration of a trace remote.

- Add dump_on_panic

  This option allow to dump the content of the trace remote on panic,
  just like tracefs can already do with local trace buffers.

- Add dmesg redirection

  Similarly to tp_printk, add an option to redirect the events to dmesg,
  easing debugging.

- Add poll_ms

  Previously the trace remote poll period was hardcoded. This option
  make it user configurable.

- Compressed event lengths in simple_ring_buffer

  Save ring buffer space by encoding the event length directly into the
  event header.

- Misc

  Release tracefs and eventfs resources on registration failure, use
  kstrtobool where necessary, use READ_ONCE() for tracefs fields and add
  documentation for the trace remote tracefs layout.

----------------------------------------------------------------
Vincent Donnefort (19):
      tracing/remotes: Gate tracefs files opening on trace remote registration
      tracing/remotes: Release tracefs,eventfs on registration failure
      tracing/remotes: Use kstrtobool for boolean tracefs files
      tracing/remotes: Initialise pos in trace_start()
      tracing/remotes: Annotate remote shared fields with READ_ONCE/WRITE_ONCE
      tracing/remotes: Use a single per-remote polling work
      tracing/simple_ring_buffer: Add support for compressed length
      tracing/remotes: Add dmesg tracefs file
      tracing/remotes: selftests: Add a test for the dmesg tracefs file
      tracing/remotes: selftests: Prefix hypervisor folder
      ring-buffer: Use panic-friendly locking in ring_buffer_iter interface
      ring-buffer: Add kerneldoc for ring_buffer_poll_remote
      tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
      tracing/remotes: Add dump_on_panic tracefs file
      tracing/remotes: selftests: Add a test for the dump_on_panic tracefs file
      tracing/remotes: Add poll_ms tracefs file
      tracing/remotes: Add trace_remote cmdline options
      Documentation: tracing/remotes: Add detailed tracefs layout
      Documentation/kernel-parameters: Add trace_remote

 Documentation/admin-guide/kernel-parameters.txt    |  19 +
 Documentation/trace/remotes.rst                    |  66 +-
 include/linux/ring_buffer.h                        |   5 +
 kernel/trace/ring_buffer.c                         |  39 +-
 kernel/trace/simple_ring_buffer.c                  |  23 +-
 kernel/trace/trace_remote.c                        | 853 +++++++++++++++++----
 .../{hypervisor => 00hypervisor}/buffer_size.tc    |   0
 .../ftrace/test.d/remotes/00hypervisor/dmesg.tc    |  11 +
 .../test.d/remotes/00hypervisor/dump_on_panic.tc   |  11 +
 .../{hypervisor => 00hypervisor}/hotplug.tc        |   0
 .../remotes/{hypervisor => 00hypervisor}/reset.tc  |   0
 .../remotes/{hypervisor => 00hypervisor}/trace.tc  |   0
 .../{hypervisor => 00hypervisor}/trace_pipe.tc     |   0
 .../{hypervisor => 00hypervisor}/unloading.tc      |   0
 .../selftests/ftrace/test.d/remotes/dmesg.tc       |  91 +++
 .../ftrace/test.d/remotes/dump_on_panic.tc         |  50 ++
 .../selftests/ftrace/test.d/remotes/functions      |   2 +
 17 files changed, 1024 insertions(+), 146 deletions(-)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/buffer_size.tc (100%)
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dmesg.tc
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/00hypervisor/dump_on_panic.tc
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/hotplug.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/reset.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/trace_pipe.tc (100%)
 rename tools/testing/selftests/ftrace/test.d/remotes/{hypervisor => 00hypervisor}/unloading.tc (100%)
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/dmesg.tc
 create mode 100644 tools/testing/selftests/ftrace/test.d/remotes/dump_on_panic.tc
