Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895201;
	b=hqfYm9CsfH42e+bZg8INoFFlEeXaTK53ksWWFLoM6xcHUvM8NfVeBmNI+JLeRXq+QDQd
	 9Z94sSYC0H8KrxW1DnsV/2hOQFfR99GpumGhwIYY/S5yWflzzwRGpKbLkxh22L5fKmtMk
	 5OycnwIunMOHDhzSoBfsPolLvVlv4wkMZ6Y8V8xMzyhF0C0YmWNTTbxt2CSXbaOmZ6siS
	 YltbK9ycuApxrm+Y2E9nFCA9UHkVuq9NS/F/tC+aKGjzsT+petHht45qSythwVTo6Wmx6
	 9pMDAOcJaV9+kIWORee7J7ZAa6Na5eP8tWL95e4xEU1oHfsdQ2elFaK9GXh23hG5aJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895201;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=pOeldiIgOpmMrP97t0XN6lYjplVLElXhzIO2jFG2ExY=;
	b=cuOUylEOmYvljoleDgu1yqu2sE68kp+65i8t4T4NjdBz+ohO9mQTjuEzG5tY7Zevbosn
	 kbNaGpqHRjv/1VgKLCemzvWT6EOWu51OUxHH0QgiL87i3WlpDk/x5CWICOwu81f2aT2rb
	 RNyB01XqV6pD2V5Bfydawq6sqJDSw0ek2DFknHho6mgu8941q8ox5TooXyOL2jbLwbSlG
	 H6hBvgW1VUNXtSCz2ZBZiD43TplZCmchlJD/MN6vnx7BEt8z5W0OyHhuX/6Qcz6JmG4rg
	 xD81PutRgGK5IlrJfdKNCA+wkfQFrHzvemKGPPzs7RZW3ysy77yUkRH1WDbNf81vN2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TTJ6nkBH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F22606A327
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F22606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TTJ6nkBH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796895200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=pOeldiIgOpmMrP97t0XN6lYjplVLElXhzIO2jFG2ExY=;
	b=TTJ6nkBHFKKY92i1qYsi/uPym4CTWGXWKceIsDPa8uqynNS9FQ0N/Qiu9raFmrCwkadMdi
	S3bKhbeqyQ2zQj9y31+Zd+pRy4FZ/D4gDFrZclqvWR+t6TJMHXTBwp/HxA57WU0w7KIMIT
	fZ/xok5WIowSkx/v1CfOtLUAFrASWt0=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-547-SjPxBVmYMb-sqTrrl70jTQ-1; Thu,
 10 Dec 2026 09:33:15 +0000
X-MC-Unique: SjPxBVmYMb-sqTrrl70jTQ-1
X-Mimecast-MFC-AGG-ID: SjPxBVmYMb-sqTrrl70jTQ_1796895193
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B292918F5F3A;
	Thu, 10 Dec 2026 09:33:13 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3E75BC0B;
	Thu, 10 Dec 2026 09:33:11 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v3 0/2] rv: Adapt handle racing preemptions in nrp
Date: Thu, 10 Dec 2026 10:32:41 +0100
Message-ID: <20261210093243.82378-1-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: duwF6zAwa7yRaFULG_l4TTbtcaDBG9AMyE9n0AH5XTY_1796895193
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
 tools/verification/models/sched/nrp.dot  |  23 ++++--
 8 files changed, 194 insertions(+), 62 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

