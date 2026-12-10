Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908427;
	b=YgUOyXUhQ3bElkRTw8krB91zZSxufLxugIYa5k7IoJiW6S3Ij6/8XOVuCZrZR/hXArra
	 YR7vxLlf4Njq1LHm5ULqdkkBTCQsEV+WMNXQDOdHlA62T1YumVToqpXUYGsWjpyEdqmGB
	 n2agSrE1BU/P71FpwVFz7O8xNn+6JYVTYrcRpv2w+go4cD0S7WL4me0Z9kLoq4DOH3PWs
	 DWgMvMZ/giX8H61eb7Sid/FMMGs1r83WdBHT+OeWjOEYf7rBejZUbvE2Y/C4YiD8f4ho8
	 DGidCJuZdK47xcol8eZ2A90T+MSG/ezDsWFkXBZQP9c8ExtyeosWlpeZSZkKIeUNJIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908427;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=Idgm3wgTIhlDP+bwROWHhg7TOydAFNcMIK85QRV28+Q=;
	b=H+4mkmjwnCoAN71f59QkkWBWFhRWsgh+PZiNyoiWWRT1YO1CeMpTRSID0HN6sVR5jpcR
	 iG6m9+cRth/LW6842BnhWH9ipjKq3Q1ANfdnmDkdWsERa0DbdgMBgVquoDZT6kwGlIhQ9
	 2jlDOIcGZQfP/dmD0RBA0r/EnwDbnPhmd2lx21LuNgbMG6Q3wKYjPLr6rT6y50G1+PfPY
	 9gNpgzpwUjGIBOc4LrWw3R6SqGKIHFb0lq9FNr2sPX6zDCCjbshV2C0zXCReujHhBtsgP
	 ZiIFXjLuklW2a98mjAxolk5DTQF1JsjPZpk+dz79PzgyK1mAveQAd4dORNarZRXgdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LmKM9sbq;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E3D606A330
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E3D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LmKM9sbq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796908426;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Idgm3wgTIhlDP+bwROWHhg7TOydAFNcMIK85QRV28+Q=;
	b=LmKM9sbqfELb37uNZZkiNzZPYh1yP4kFDxHpg4GzD2nRwNsJc5w/LJ0GGqiI4LKprsTDVx
	P6SNgcMuLkBJZ3S7P99cnJ7ayYFaKglqvZaVBxhHGGJ5L/BCfgFg2Q3WH1JlPPtpghzrGc
	RpSlgQexoIBCIYiXpiZnh8ORe+Rbdm4=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-607-12gF708VNpOpfTg1YwizCA-1; Thu,
 10 Dec 2026 13:13:41 +0000
X-MC-Unique: 12gF708VNpOpfTg1YwizCA-1
X-Mimecast-MFC-AGG-ID: 12gF708VNpOpfTg1YwizCA_1796908419
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 682601889A6A;
	Thu, 10 Dec 2026 13:13:39 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B11E13001450;
	Thu, 10 Dec 2026 13:13:36 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	Avi Weiss <thnkslprpt@gmail.com>,
	Chaosheng Qu <chaosheng.qu.linux@gmail.com>,
	Gabriele Monaco <gmonaco@redhat.com>,
	Heath Sanchez <heath@mathgraph.org>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Tobias Schaffner <tobias.schaffner@siemens.com>
Subject: [GIT PULL] rv changes for v7.5 (for-next)
Date: Thu, 10 Dec 2026 14:12:20 +0100
Message-ID: <20261210131219.187752-2-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: AktYW2xVqL3UXJFrAS9d5GDLapFHXw6zDFuc2-jwFvk_1796908419
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Steve,

The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gmonaco/linux.git rv-7.5-next

for you to fetch changes up to 11d406533d439a176c38ac64714b06e3d8c8939f:

  tools/rv: Skip empty pid error in selftest if command failed (2026-12-10 12:07:45 +0100)

----------------------------------------------------------------
rv changes for v7.5 (for-next)

Summary of changes:

- Add per-edge dwell-time statistics

  Gather per-cpu monitor statistics of how long instances spent in each
  state and group them by event (i.e. each edge in the state machine).
  When enabled, this functionality is available in all active per-cpu
  DA/HA monitors via a special stats file. Since this is cpu-local, it
  requires no locking or IPIs, it requires however a native 64-bit
  cmpxchg.
  Fix some headers inclusion issues to prepare for these changes.

- Various fixes for monitor logic, build and nested monitors

  Treat IRQ state in opid as a boolean to avoid failures where a true
  value is different from 1.
  Fix NULL pointer dereference if the kernel is built with an empty
  container monitor last in the list.
  Fix build in some configuration (UP with X86_LOCAL_APIC and only
  wakeup as enabled LTL monitor).

- Improve model and arguments validation in rvgen

  Reject automata that are not deterministic, that is where the same
  event can lead to different next states from the same current state.
  Also reject invalid monitor type in the command line. Add selftests
  for both cases.

- Reporting improvement in rv tool selftests

  The rv tool selftests may require the process pid and emit an error if
  that cannot be found. In case the process exits prematurely it may
  finish before saving the pid, so the missing pid is reported instead
  of the error that terminated the process.
  Report the appropriate error if the exit code doesn't match.

----------------------------------------------------------------
Avi Weiss (1):
      rv: Fix empty tail container detection

Chaosheng Qu (2):
      verification/rvgen: Validate the monitor type
      verification/rvgen: Cover an invalid monitor type

Gabriele Monaco (2):
      rv: Fix BTF confusion in rv.h
      tools/rv: Skip empty pid error in selftest if command failed

Heath Sanchez (1):
      verification/rvgen: Reject ambiguous state/event transitions

Karl Mehltretter (3):
      rv: Normalize opid IRQ state to a boolean
      rv: Select RV_LTL_MONITOR for all LTL monitors
      rv: Fix UP build with CONFIG_X86_LOCAL_APIC in sts and nrp

Tobias Schaffner (4):
      rv: Guard rv.h against double inclusion
      rv: Add per-edge dwell-time statistics
      rv: Collect per-edge dwell time for per-cpu DA/HA monitors
      selftests/verification: Test per-edge dwell-time statistics

 Documentation/trace/rv/runtime-verification.rst    |  30 +++
 include/linux/rv.h                                 |   9 +-
 include/rv/da_monitor.h                            |  40 +++-
 include/rv/edge_stat.h                             | 214 +++++++++++++++++++++
 include/rv/ha_monitor.h                            |   2 +-
 kernel/trace/rv/Kconfig                            |  13 ++
 kernel/trace/rv/monitors/nrp/nrp.c                 |  30 +--
 kernel/trace/rv/monitors/opid/opid.c               |   2 +-
 kernel/trace/rv/monitors/opid/opid_kunit.c         |   6 +
 kernel/trace/rv/monitors/sts/sts.c                 |  30 +--
 kernel/trace/rv/monitors/sts/sts_kunit.c           |   1 +
 kernel/trace/rv/rv.c                               |   3 +-
 kernel/trace/rv/rv.h                               |  11 +-
 tools/testing/selftests/verification/config        |   3 +
 .../selftests/verification/test.d/rv_edge_stats.tc |  37 ++++
 tools/verification/rvgen/__main__.py               |   1 +
 tools/verification/rvgen/rvgen/automata.py         |   7 +
 tools/verification/rvgen/tests/rvgen_monitor.t     |   8 +
 .../rvgen/tests/specs/test_nondeterministic_da.dot |  16 ++
 tools/verification/tests/engine.sh                 |   5 +-
 20 files changed, 424 insertions(+), 44 deletions(-)
 create mode 100644 include/rv/edge_stat.h
 create mode 100644 tools/testing/selftests/verification/test.d/rv_edge_stats.tc
 create mode 100644 tools/verification/rvgen/tests/specs/test_nondeterministic_da.dot

To: Steven Rostedt <rostedt@goodmis.org>
Cc: Avi Weiss <thnkslprpt@gmail.com>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
Cc: Gabriele Monaco <gmonaco@redhat.com>
Cc: Heath Sanchez <heath@mathgraph.org>
Cc: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Tobias Schaffner <tobias.schaffner@siemens.com>

