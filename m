Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006600;
	b=VfUJWZhl7U8H82ZbmfW7UNtNyYZv9uxIPcLVxox+xebAIbBlbQpoXplPOk2lpMM5k9fO
	 +A+NLDOQRfZX6iN+UUSpEnkyrmeKx8sU69BPxhahk7nPxP2e8WJQRkwHqdXUay95JudcG
	 pCVNX8sAQhtZhrwwgqL/1Jfd/WVNbhC20HLOFWfjIx9OOY1du2UYLQXAcAV4hsyNZ48QX
	 u5scpSFCTQtZBHpXfvMAUtTEEEVJyHa1w62F6CRiEtSfqQhbX2G0ZmdDODc49pGQalO9T
	 3nAlaeVy0kzNgtMvSTyOfeiOzS37ZasFPyf+KDF96ji3z49jpjK0WyFPydOWvJSCmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006600;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=9ZzNUs4chuCO0jCNaRl2YYOW08LmMZ6JjWGsGcn2xrc=;
	b=4OMcLMZBeRt6vNE7nfM4ifSqLLbfK2r9kBMr9TiY+/aRE5TnO18TtpjpIheQ3PUAO6wa
	 qlQ6dGRZiR1N/em4k21d5TdNz2NVMZJz3mHpnH2J1qMKUO6GCc+qSUpQkXBAH932frGlM
	 /O9mBq6ozKEMUfJFwjs1c5gj7JiZNuJb2iGDxBp6yCskHny0RxO9ulkSxbNuC8Nhkms94
	 dScJ+iz6PKVNumdQY62EwUsYCBZP1KNjwPYDv61jhRIb16T/51H60FcprWVNqwauF58sP
	 GjQ2PhFifNcb6kWWZGtQXoVc/xEs1aicLxGds1tZrdTz39fDVg49kVllUUWS2Q39n/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gYOVOjRE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754F5606A31D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gYOVOjRE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797006599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9ZzNUs4chuCO0jCNaRl2YYOW08LmMZ6JjWGsGcn2xrc=;
	b=gYOVOjREQWl+wG9xSOBoYTaUhyygm6N+/aTHMhq0zkCP5ia6pZHfiYBPR/S4GDwAMIbqE+
	DHBwwWZEb+hEDvob4gSOg9Kd1dyTDBHZ5opl9jD2m3S1A6/8HqNZU7Al7PTB0+h1mq971u
	+lcrO3q31BS5csy4QguBnHVQSDE0m6k=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-352-gA402Nv5MdO4HVNfdUHH1Q-1; Fri,
 11 Dec 2026 16:29:54 +0000
X-MC-Unique: gA402Nv5MdO4HVNfdUHH1Q-1
X-Mimecast-MFC-AGG-ID: gA402Nv5MdO4HVNfdUHH1Q_1797006592
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D1017195608E;
	Fri, 11 Dec 2026 16:29:51 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 833CD30002DE;
	Fri, 11 Dec 2026 16:29:49 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v4 0/2] rv: Adapt handle racing preemptions in nrp
Date: Fri, 11 Dec 2026 17:29:39 +0100
Message-ID: <20261211162941.288415-1-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: ezzWH400o_JFhTZRQAPcKp3TSMFz2svBAQUfvmEvsWM_1797006592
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

 Documentation/trace/rv/monitor_sched.rst | 101 ++++++++++++++---------
 include/rv/ha_monitor.h                  |   5 ++
 kernel/trace/rv/monitors/nrp/Kconfig     |   6 +-
 kernel/trace/rv/monitors/nrp/nrp.c       |  61 ++++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       |  54 ++++++++++--
 kernel/trace/rv/monitors/nrp/nrp_trace.h |   4 +
 kernel/trace/rv/rv_trace.h               |   2 +-
 tools/verification/models/sched/nrp.dot  |  25 ++++--
 8 files changed, 195 insertions(+), 63 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

