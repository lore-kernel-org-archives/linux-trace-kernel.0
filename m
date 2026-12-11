Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997152;
	b=ECXgHnrp6NVQN/H6bdD48SEJ5QUGs8uuBJnPkEtCYUdmFT9wHWUrLRzjvnhb/fVgb1at
	 hFvvxgGvuOuLFLUGqio1QcJ14EHnOHJ8Z4ny1oHW9icQzyIGPt8uzSZYP6+siFLjTqE+A
	 wFVC9bqBi7wZXkYo6e1/70uwoTTN0CLP94Grjmj6bhDAjhMdsF3Vmv7B2CtbAcDV2MyMN
	 AXaLZb2aGnBVF+DHMa4ZH3lN2EszBZ8Gi2yzmQDxsXzq91BjKVse5psCGhhspVVyzugyQ
	 jLi5Mg/6piK/eGlkRoOSqu23/ggIPtDk2Qdy52Wr19n9/Aie5bhXLowSb70sZXBNDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997152;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=j6F1HBz0LRrFFKkhBfspk4J4X4HW63vQ4sFTBdXLKL8=;
	b=SqX02IdNvy2Nk47sK9MCIcTAL3DxqtC3EGVP/7Z+sShSNRRxEEwALuf2Yx8vNQXA4RMb
	 AertvnFoZLtJqS1r7q0QRUEsfydkuRWgsgD1pydial4T503RcuFlX2OMGeIYTGkVNIvL/
	 iwixQF6XqpPf0mMDsYFOtDHRrr1RuFRFLj5d6xasW+T/yYjfJ4eDK8+7hXN3DnhF8HY0n
	 u3WBPFvztn0G/EyIh+VkTU20AdQYtb8pTX+N+JvJg5HqjCRp+SqGnFsvfrs7vCTNQXS9z
	 CTf5iF5RYxg2FTVjr+dMwwb5k0VVzukN4AEk+MeAbn7c4vI1UbsfDgXA1lPSWKJ7Jcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aDT8ECBL;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFBA606A327;
	Fri, 11 Dec 2026 13:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFBA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aDT8ECBL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997149;
	bh=G+xfVRE1nRUFQklEC91ULVNvTNwTTzrix/Kk4EUloUk=;
	h=From:Subject:Date:To:Cc:From;
	b=aDT8ECBLB/1DZXv7jmMhhKzVucfRm262dTPfb77rfCDwt359BWn2ZWxUmHGnGEZfl
	 QORdEZU/8fqGZt6MyBHkYsGsmH2cFyqeC8LGzHqy6InP06l8DldD8eyjm6K0SA/xIO
	 iZC23B8ftCszVxzWgB1j5pFnQN7yvym7sLKWqgXTcLxenrrkrVFzgKluIP1ZzjlVra
	 E1J38eeIBZZieWWlYi2nVMDYsJz5Tm1OiXx8GniFFjfEI1UsldqpQkCnrwVjG9QhTy
	 qprjQNPHEfbfAF+7bMpuxCoPya92/dBOF2Ud854LBXI7PV89nU46U5g0Ket4WJKCSv
	 dqe9FdIiOm3+Q==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A002617E0564;
	Fri, 11 Dec 2026 14:52:27 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Subject: [PATCH v6 0/8] v4l2: Add tracing for stateless codecs
Date: Fri, 11 Dec 2026 08:52:20 -0500
Message-Id: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23RwU7DMAwG4FepciYocdKk7Yn3QBycxGFBWwtpF
 4GmvTvphhhiPVqyP1u/T2ymnGhmQ3NimUqa0zTWwjw0zO9wfCWeQq0ZCDDCiI4XvQeOIfC4ZPT
 EkbwhG41A41mdes8U0+dFfH651vPRvZFfVmbt2KV5mfLXZWWBte9Hl+JOL8AF721rKEQL6OWTn
 /Z7dFPGRz8d2LqhqF9DSmjvDVUNGWRwulMWKGwZ+q9h7w1dDdBSddr2QkDcMtqbARtJlbYaGqn
 tDBqjWvxvnK9xZfo41j8s1wxvbxiajZhCGuPEsR4VPaFT0A/FrCk7nIlX9pCWoRHCWgDXgZTRO
 qVjiCCdJIO9V6B7a5QihL7ecP4G9ItGshMCAAA=
X-Change-ID: 20260608-v4l2-add-ftrace-aec6e7f60a6c
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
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
Changes in v6:
- Move TRACE_SYSTEM outside of the include guard in v4l2_controls.h
- Fix the HEVC SPS flags in visl.rst
- Keep the v4l2_controls print formats parsable by libtraceevent:
- Add the HEVC ext SPS short/long term RPS pointers to union v4l2_ctrl_ptr
- Trace all elements of the HEVC slice params and AV1 tile group entry
  dynamic array controls
- Trace controls before copying them back to userspace, so that a
  new_to_user() failure doesn't skip tracing applied values
- visl: Drop the control lookups only used by the removed traces
- Emit stream on/off events from vb2 when queues actually start or stop
  streaming, instead of in the STREAMON/STREAMOFF ioctls, to cover file
  close and read()/write() and avoid duplicate or unpaired events
- Link to v5: https://patch.msgid.link/20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com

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
To: Tomasz Figa <tfiga@chromium.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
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
      media: Trace stream on/off when vb2 queues start and stop streaming
      media: Add HW run/done trace events
      media: hantro: Add v4l2_hw run/done traces

 Documentation/admin-guide/media/visl.rst           |   30 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |    4 +
 drivers/media/common/videobuf2/videobuf2-v4l2.c    |   24 +
 drivers/media/platform/verisilicon/hantro_drv.c    |    8 +
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |    4 +
 drivers/media/test-drivers/visl/Makefile           |    2 +-
 drivers/media/test-drivers/visl/visl-dec.c         |   96 -
 drivers/media/test-drivers/visl/visl-dec.h         |   17 -
 drivers/media/test-drivers/visl/visl-trace-av1.h   |  314 ---
 drivers/media/test-drivers/visl/visl-trace-fwht.h  |   66 -
 drivers/media/test-drivers/visl/visl-trace-h264.h  |  349 ---
 drivers/media/test-drivers/visl/visl-trace-hevc.h  |  464 ----
 drivers/media/test-drivers/visl/visl-trace-mpeg2.h |   99 -
 .../media/test-drivers/visl/visl-trace-points.c    |   11 -
 drivers/media/test-drivers/visl/visl-trace-vp8.h   |  156 --
 drivers/media/test-drivers/visl/visl-trace-vp9.h   |  292 ---
 drivers/media/v4l2-core/v4l2-ctrls-api.c           |   15 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  151 ++
 drivers/media/v4l2-core/v4l2-trace.c               |   53 +
 include/media/v4l2-ctrls.h                         |   23 +
 include/media/videobuf2-core.h                     |    7 +
 include/trace/events/v4l2.h                        |   86 +
 include/trace/events/v4l2_controls.h               | 2691 ++++++++++++++++++++
 23 files changed, 3086 insertions(+), 1876 deletions(-)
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

