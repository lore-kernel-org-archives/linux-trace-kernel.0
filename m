Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347329;
	b=rVG93MQrlkabzCjAVQhb54vyREqMvqXQdj8hru6F8qOCcdQNm3ZBICQVzkhcHOzcjp0i
	 y0fAUJY3EscjqnyJUhg/GOpZgUoXT+8VNQToKEz+IeUcUnJh9aTNJq5dQFjoKXeMHxdqz
	 fWbCrP6BNwe+bAiXIIsVqEN+KDP0veng1F3Wf+2BVp9A/wpGQ5cCt4wOLvnspzVf1vxrU
	 8qfbgS6VNSkY5UjzZOChV8qZzGuqTcrdi9e8vABKKaM4PUvdaUnk35AuBDWc+YeOrwJrW
	 GENxEf9ydkAP4c9xnuDcipnrAR2j/Nk1XuPr4jipQX0+V6Tw61CBThkXLGZ5WxSM4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347329;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=PRoV8OxzI76u7e4Z1Oybmcns7yn7MbOeCfshGxePAus=;
	b=DftRsIcEN8CXMBc+1CjAtj+LmdAg2GFAqb2eAVxVh03O57SO8/sUEdd20ghfk6TGGpfn
	 pJpqvJkG4ZwFGyQW4bOYD23P0EyM3y0baoJz6sVfUbofC7bFKz4WwB0hZhPoFfFXtaoTQ
	 k0RdAuZ9U+GIq5HRAzbENQZOVinEHr61TWgVAyjXpA/gY+4js/tJeWt+juT3wbuNp7pde
	 ysPv5yf4d55fVVC6kfEiiT7DgCo8eXtjao8SDCSPywp42Kmf6RF1eyodUlwFpgIBnbZlG
	 WbHs6T6WOQLv2QLhuhI8j/ZUZQd8ZZtMptpYrNg4ITuKV2u2QBOuv7fBw7+VuQtcxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iLEOJxtV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC47E606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC47E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iLEOJxtV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797347327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PRoV8OxzI76u7e4Z1Oybmcns7yn7MbOeCfshGxePAus=;
	b=iLEOJxtVbKTaBWFUxP3CWtTqKZRwvtbKsPhjFdpi7WWD22wEt7E0sFGTfDKpSMl5Yrr+AZ
	lJOf8eagFCiL2mv/+e4z0OB2PNUu6kaC9bw6bG30nc1aVy06clXHLJxBszHbNWXrsg24e4
	UV0cnltQqsVE3MrOYT+E0JAHB6ftZNU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-195-FwIMm_bwOe-edP2nEgClkw-1; Tue,
 15 Dec 2026 15:08:43 +0000
X-MC-Unique: FwIMm_bwOe-edP2nEgClkw-1
X-Mimecast-MFC-AGG-ID: FwIMm_bwOe-edP2nEgClkw_1797347322
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 022B21800473;
	Tue, 15 Dec 2026 15:08:42 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9E8701956086;
	Tue, 15 Dec 2026 15:08:39 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v5 0/2] rv: Adapt handle racing preemptions in nrp
Date: Tue, 15 Dec 2026 16:08:27 +0100
Message-ID: <20261215150829.474610-1-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: _W4SxsOpij2KVWPk36IXAjtTAJVHo1FcP8oqB3qXHZk_1797347322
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

Changes since V4 [2]
* Restore irq_entry event to cover irq with cleared TIF on nested_preempt

Changes since V3 [3]
* Fix racing corner cases theorised by sashiko

[1] - https://lore.kernel.org/lkml/arqhnt6lW8qiCo19@gpd4
[2] - https://lore.kernel.org/lkml/20261211162941.288415-1-gmonaco@redhat.com
[3] - https://lore.kernel.org/lkml/20261210093243.82378-1-gmonaco@redhat.com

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
 kernel/trace/rv/monitors/nrp/nrp.c       |  65 +++++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       |  58 ++++++++++++-
 kernel/trace/rv/monitors/nrp/nrp_trace.h |   4 +
 kernel/trace/rv/rv_trace.h               |   2 +-
 tools/verification/models/sched/nrp.dot  |  25 ++++--
 8 files changed, 205 insertions(+), 61 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

