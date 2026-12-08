Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764136;
	b=wRrj/8CL/M6A3nWAgh1nBbw1UId5t2DyEX9v+c/CCFctWEbdsJMtWQxQMkBBrEb+3zgW
	 5TgJbG9vXFf5gDYSUWX1HASn57odnBXFTNSMbCuTHZ8a9Uxk/BapwJI/hHFn/IG2Jrunb
	 zsf3yRK6htQu3h8A4FdE/2gtzVfvCwRYEvszKza7rRSGhKJ7qEWqo6L9o7OR6VToR7Cnd
	 G1kkQt555tfqBU6Qbv2X3ZmyhaTXUtqwb8accLYvDP7ME2yU/iYs4ZAhtbZKwKSgLmGh3
	 YZM6Si4/IInnmUv+n16YwjII9VNy3D0t/w3GllJ6HfMWHaogiAHJr2DHTP35oAY/kuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764136;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=30/E63dJG6vUt/FwkEfIirqrFaanqfgOsbyRT1l6lDQ=;
	b=ELcuhncMVAwYtLFO39HS6oZ93PUKamEBBJXUnpfZGleEo2XAOl89yB4L2aSjJLom9XuL
	 OwFpJRRFxGLrnUGuFfwOnXT90sZHWZ+MYZndxkXYA4EsWHJMx6e0PEb1LFQEkp3lFccNl
	 YF8ns4r3elu/Ilpe+9XY5MzdbayiRARI504trV/tYQGp0SxRCybjs5mY5ksinZlCDzKu4
	 QLB7SEM6BwhcQNCyS4BsI5ATzZ2XN1tb61e4yABy7RHdAFdxXu0WprIffQRKhTZ14gOsm
	 v725Xx9GJ4WwdXwTSiAA38zsuv6OvAVSFRYtra89C3QDcXFZ5IKzJcz5ZM6nKXEhErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IQxHaKYH;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F6B606A31D;
	Tue,  8 Dec 2026 21:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IQxHaKYH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764133;
	bh=P+fi2SzJIUVoDQJBfkNs5DSl23m+n8IaWwNA05bBfWo=;
	h=From:Subject:Date:To:Cc:From;
	b=IQxHaKYHceWmrsukpbged0WNE3XhxOgYmQZxzxfjhYHgahaY0qvNGmvvId+zOwFOR
	 LOV+tRdNnQ/IKNkcMuSlKWvuU5qg15mcHpNLj/8OKsClSzEkyVcvw5KQ2e2bcTbNGN
	 3jTdpJkuYJ8GUnf55gTgESP4myAtcQ5JSP7j5w+3aMz8CdRbvwr2Mk8p6vWo4T4iPu
	 GjFTPXmHVyVBkCX9T7SK8Y1NbQ2vqS251qvw3xzKQ3JBdd1rvKso9zrARLK1kgDcTK
	 IsQQrr2qyN+6PLYt4wrFOGJE19yoQainSHULiV0Gc+6gPaCaveXFnkUh8mpZCc0HEb
	 Vj8hA0ROS8jJA==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id DA1CA17E03C7;
	Tue, 08 Dec 2026 22:08:51 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v5 0/8] v4l2: Add tracing for stateless codecs
Date: Tue, 08 Dec 2026 16:08:32 -0500
Message-Id: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23QwU7EIBAG4FdpOIuBgULbk+9hPAwwuJhuu9Juo
 9nsu0u3Ro3d4yTDN/z/hU2UE02sqy4s05KmNA5lqB8q5g84vBJPocwMBBhhRMMX3QPHEHicM3r
 iSN6QjUag8ay8OmWK6eMmPr9s83R2b+TnlVk3Dmmax/x5O7nAuvetS7HTF+CCt7Y2FKIF9PLJj
 32Pbsz46McjWy8s6seQEuq9oYohgwxON8oChXuG/mvYvaGLAVqqRttWCIj/jesWNdP7uXQ4b/l
 /K+yqOxFDGuLIsYDREzoFbbeYtSGHE/HCHtPcVUJYC+AakDJap3QMEaSTZLD1CnRrjVKE0JY/X
 L8ALqVSQs8BAAA=
X-Change-ID: 20260608-v4l2-add-ftrace-aec6e7f60a6c
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Hi !

This patchset aims to improve codec event tracing in v4l2.

The traces added in visl by Daniel Almeida are moved to the global trace
events.
They are adapted to trace each field separately and not just the
whole struct so that userspace can filter on different fields and
libraries like libtracefs and libtraceevent can be used to list the
fields instead of parsing the trace printk's.

The trace event templates are also reworked to avoid long lines, but
quoted string splits are kept as they don't cut words.

A client_id field is also added to each trace event, helping userspace
track different decoding sessions (contexts). It matches the
v4l2-client-id value exposed in the fdinfo of the corresponding file
descriptor.

This series is based on the v4l2 fdinfo series [2], which provides the
client_id.

Also for better tracking, stream on and stream off events are added as
well as HW run and HW done events to track decoder core usage.

The main focus is to be able to generate perfetto traces to show VPU usage,
a perfetto producer using this can be found at [1].
Other controls can be traced later as well, this patch set only focuses on
mem2mem type drivers.

checkpatch.pl --strict reports alignment issues in the trace headers,
they are intentional. No other warnings should be reported.

[1]:
https://gitlab.collabora.com/detlev/v4l2-perfetto.git
[2]:
https://lore.kernel.org/all/20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com/

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
Changes in v5:
- Base the series on the v4l2 fdinfo series [2]
- Drop "media: Add tgid and fd fields in v4l2_fh struct"
- Replace tgid/fd with the v4l2_fh client_id in all trace events, matching
  v4l2-client-id in fdinfo
- Rename the v4l2_fh_class event class to v4l2_client_class
- Trace all controls of a cluster, not only the master
- Only trace active H.264 reference list entries (by slice type), valid
  H.264 DPB entries and active HEVC DPB entries
- Add the entry index to the HEVC DPB entry trace
- Add missing AV1 frame fields (frame_type, interpolation_filter, tx_mode,
  global_motion, segmentation feature_data)
- Add missing HEVC decode params num_delta_pocs_of_ref_rps_idx field
- Fix missing flags, field types and print formats in control traces
- hantro: Use the cycle count from the fdinfo metrics series instead of
  reading it in the driver
- hantro: Trace hw_done on VP9 prepare errors to keep run/done paired
- Document that hw_cycles is 0 when the driver cannot provide it
- Document client_id in visl.rst
- Reword commit messages and fix typos
- Link to v4: https://patch.msgid.link/20261127-v4l2-add-ftrace-v4-0-24138479002f@collabora.com

Changes in v4:
- Update visl doc with new trace names
- hantro: Move hw_cycles in vpu to avoid ctx race in irq with watchdog
- hantro: trace run before starting watchdog and done after canceling watchdog
- Trace controls from p_new instead of p_cur
- Trace controls if there was no errors
- Add missing EXT_SPS_LT and EXT_SPS_ST tracing
- Allow fd to be 0
- Also report queue type in run trace
- Move v4l2_ctrl_vp9_frame tracepoint symbol to the VP9 code block
- Use s32 instead of u32 for file descriptors
- Fix a HEVC flag print in trace
- Link to v3: https://patch.msgid.link/20261125-v4l2-add-ftrace-v3-0-1d1db48372ed@collabora.com

Changes in v3:
- Rebased on master
- Fixed sps_st field size in traces
- Fixed checkpatch issues (except parenthesis alignment in trace headers)
- Link to v2: https://patch.msgid.link/20260610-v4l2-add-ftrace-v2-0-9756edf72ac1@collabora.com

Changes in v2:
- Don't modify the printk format
- Trace all fields of the structs instead of the whole struct as a buffer
- Remove fdinfo patches (they will come in another patch set)
- Fix long lines
- Rename v4l2_requests.h trace header to v4l2_controls.h
- Add basic documentation

To: Daniel Almeida <daniel.almeida@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>
To: Masami Hiramatsu <mhiramat@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Heiko Stuebner <heiko@sntech.de>
Cc: kernel@collabora.com
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org

---
Detlev Casanova (8):
      media: Move visl traces to v4l2-core
      media: Map each struct field to its own trace field
      media: Add client id to the v4l2_controls trace fields
      media: Add missing types to v4l2_ctrl_ptr
      media: v4l2-ctrls: Trace stateless controls when they are set
      media: Add stream on/off traces and run them in the ioctl
      media: Add HW run/done trace events
      media: hantro: Add v4l2_hw run/done traces

 Documentation/admin-guide/media/visl.rst           |   28 +-
 drivers/media/platform/verisilicon/hantro_drv.c    |    8 +
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |    4 +
 drivers/media/test-drivers/visl/Makefile           |    2 +-
 drivers/media/test-drivers/visl/visl-dec.c         |   76 -
 drivers/media/test-drivers/visl/visl-trace-av1.h   |  314 ---
 drivers/media/test-drivers/visl/visl-trace-fwht.h  |   66 -
 drivers/media/test-drivers/visl/visl-trace-h264.h  |  349 ---
 drivers/media/test-drivers/visl/visl-trace-hevc.h  |  464 ----
 drivers/media/test-drivers/visl/visl-trace-mpeg2.h |   99 -
 .../media/test-drivers/visl/visl-trace-points.c    |   11 -
 drivers/media/test-drivers/visl/visl-trace-vp8.h   |  156 --
 drivers/media/test-drivers/visl/visl-trace-vp9.h   |  292 ---
 drivers/media/v4l2-core/v4l2-ctrls-api.c           |   15 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  143 ++
 drivers/media/v4l2-core/v4l2-ioctl.c               |   22 +-
 drivers/media/v4l2-core/v4l2-trace.c               |   50 +
 include/media/v4l2-ctrls.h                         |   19 +
 include/trace/events/v4l2.h                        |   83 +
 include/trace/events/v4l2_controls.h               | 2708 ++++++++++++++++++++
 20 files changed, 3069 insertions(+), 1840 deletions(-)
---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20260608-v4l2-add-ftrace-aec6e7f60a6c
prerequisite-change-id: 20260610-v4l2-add-fdinfo-a790fceab329:v6
prerequisite-patch-id: 67cc947b66df690df25d2d46632f221c26c5cbc7
prerequisite-patch-id: 936e19d965caf476d82f90b230f9a7be5a7056bf
prerequisite-patch-id: 087431e5b4edafc657446a5104c99eccc2641e94
prerequisite-patch-id: 15fe104c6da3e977496e8c160d033f92bc44a8f1
prerequisite-patch-id: 4e26c408287d32dff9a88d3d1a8ad77143949c9a
prerequisite-patch-id: b04912566b050f39e0e08ca643726a502839ca9d

Best regards,
--  
Detlev Casanova <detlev.casanova@collabora.com>

