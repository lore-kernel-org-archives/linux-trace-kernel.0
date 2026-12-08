Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745348;
	b=v1tXV3Dbh5UpB5XAqlKILChe5FU8/h7tEuiJljxdu8sv8yy/fiVmQCu4weOlkXpWVY8E
	 mDAjpMBQ6HVeqM0RhAIpnNpf9sec9cbr5pNryvQPP33XEj9WiAM/2x6isv9vYbIYLlQ3a
	 IcCI3Pt8uWr2LroMh3jsJJdk/6TJ50k6TX6NVOQu2B0XCzOHrtPMkiDU1AZOlhmfg3Wcj
	 zBYkkCDHA1n5nrOEhvrQauRrLwmqLUffyX4tIIItY7XdQu1KTv4K/N5IOw+2FB7nxeSyN
	 Ut1Rm2Tu/k7sTJRYNf9p6vnZnrxsQj5MugxBsTygSnsDl4Eu6+LqG0hKeRqWhYHm1iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745348;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=d01U1hx5JGaQfREQKAUu0tIVOdqVD4FXXwIEg7KpPEY=;
	b=ddgUu72gbygp2pqJXzjLlcrWfDtIa6/HiAHUnWREr7a03b5pKxbreRC21RSEZiZKNVB9
	 9sXFdDUp0efmDe9v/lKjDOqDuGNvUhs+QwrlULECdhttOf6XAI0NlWwVeamKj0iJO0kgo
	 DPRKWBpUujrMUvnPedkCIhx7xBmji8XpBx5B92oT/d8WMmMJq9bEEuBRLOwFRcdMRohYW
	 AsF6eh37+11AF2DFuD7gmBeeUCJkXaY9kcqUFYKxrg/0Hf1nRNjR8sWNczbjLTD/sWuE1
	 PDVQZs25V4WoPJ0nPVDKHO/wR+94ZXWs+T+0gHT+tv1Sw/4sWOR9Tri3eGl3QJ2qObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QKiOp5iW;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAD5606A685
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:55:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAD5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QKiOp5iW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796745348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=d01U1hx5JGaQfREQKAUu0tIVOdqVD4FXXwIEg7KpPEY=;
	b=QKiOp5iWWZ9ExweQ/1nIXFdV6K7RPOGkogXCK+DTaJeJsXvsitd/wn2Z+Un1DWyRHjSJFT
	GTY/rLSgxtOKwQDHjny0c/ux+hOehUmItDz2yqEZHcNIk6z42I8aWmvrOnLqr/w/ZwqxN2
	9J3MWJZ69DbEsbKgipDA+S1ElqGdMpI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-248-56YM6GApMp6hTeSPY59uDQ-1; Tue,
 8 Dec 2026 15:55:40 +0000
X-MC-Unique: 56YM6GApMp6hTeSPY59uDQ-1
X-Mimecast-MFC-AGG-ID: 56YM6GApMp6hTeSPY59uDQ_1796745338
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5D5E1192FDD0;
	Tue,  8 Dec 2026 15:55:38 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.local (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E0EEB195608B;
	Tue,  8 Dec 2026 15:55:35 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v2 0/2] rv: Adapt handle racing preemptions in nrp
Date: Tue,  8 Dec 2026 16:55:05 +0100
Message-ID: <20261208155507.242272-1-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: cVpDdE93EUGrHsCy_rErniGI9e0flQQXgxf9t0XAgjo_1796745338
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

As Prateek pointed out and Andrea validated, the schedule_entry event
may be seen before the set_need_resched event that caused the
preemption. This rare race can occur because the schedule_entry is
emitted before taking the rq lock and is now emitted after the flag is
visible. [1]
The nrp model expects a strict order and catches this as a violation.

Add a branch to handle this inverted order. Essentially allowing a
preemption provided the set_need_resched is visible before being done
scheduling (switch out or sched_exit if there was no switch).

The nrp model is now transformed to a HA to validate the TIF is set
during preemption. This triggers a useless timer cleanup callback.

The first patch in this series skips the cleanup callback when not
necessary.
The second patch is the main change described above.

[1] - https://lore.kernel.org/lkml/arqhnt6lW8qiCo19@gpd4

To: Steven Rostedt <rostedt@goodmis.org>
To: linux-trace-kernel@vger.kernel.org
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Nam Cao <namcao@linutronix.de>

Gabriele Monaco (2):
  rv: Skip HA auto cleanup for monitors without a timer
  rv: Adapt handle racing preemptions in nrp

 Documentation/trace/rv/monitor_sched.rst | 49 ++++++++++++++++++---
 include/rv/ha_monitor.h                  |  5 +++
 kernel/trace/rv/monitors/nrp/Kconfig     |  6 +--
 kernel/trace/rv/monitors/nrp/nrp.c       | 55 ++++++++++++++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       | 48 ++++++++++++++++++++-
 kernel/trace/rv/monitors/nrp/nrp_trace.h |  4 ++
 kernel/trace/rv/rv_trace.h               |  2 +-
 tools/verification/models/sched/nrp.dot  | 20 ++++++---
 8 files changed, 168 insertions(+), 21 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

