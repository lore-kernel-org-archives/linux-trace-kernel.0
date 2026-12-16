Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430583;
	b=S25IVt9Pi3LgdjN2UQ+AGo9KGFnLsbSd5YPSJplKGC4/kK7gujiDsjr3pXneJ5gLVbqW
	 E3oft9pOlai4n662qCDqWAeHZ5iL2OvUl9qjUyhBFO0N7QmUAxfkm3oaIi2LGmypSQgdT
	 HemddK4A7mhhzVKtQWSKgbaNogH9wXBLdrO04PxRFQ639uFyj7l3xQYZZ9jmrCrkBWQwB
	 PGEYSRi137Ob5qDoJ3Th/9znR3lepNuRIhhJIzuqHIp1kyUfwsQ/Y/8QLG2N0WH9LAANh
	 kf8xY+RE8ZSVj4pWpageI6ZMUecfmhJiXKaUxOXfOGCEqdp1ygVoTQnpB9l1/nVW1UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430583;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=wYB3zRkyfIsjydnI8jy0b7OwL3DuYKBrml4PpXFwMrc=;
	b=twbraB98dPCvA3m7Td1F8ilNABkYJzQk9zGdm5KzsKeFrU6dcUbyyWeCeVchjmIje9lv
	 h4pWtU2H/cG9mFIaJUdJZEc+ba5sOBlp0wh8Tvc4URU61+aY/7lheGQ/8qQjD2OmI1xbU
	 XVcEQtpr6dHmJvwXWCrjKdHUplvpiRRFYiVsWfXYY2MzLuBUFX/A4870q5GetFxCIFGgq
	 ISwOlU8r0j43sN8q6d9wHsXKMU9ggSq762vZWPDPsGhujwGCwsawHRTWL7QPAbMDkizdk
	 waEP22cfBaWlH+WZiPncsEtWdm6NqTBpZA28x7RHPDw3TPlRxaa2iFF1Y0ZeshTwrZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Guu5C4gt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CD3606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Guu5C4gt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797430581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wYB3zRkyfIsjydnI8jy0b7OwL3DuYKBrml4PpXFwMrc=;
	b=Guu5C4gtcw1svj81Z541eze9sGEzti+oKa9ncDVjz0TsHKa4AUkqVato59mlzfdJY0h6e9
	kyXYyr0u4hlVHVj+WuFvxxF+xFMSVHGAPGvNHQheco7Bfpq2WJGHhsre04YV0m7PyaysNO
	9U9t3x7MPT+DMm/DiiIWStYnQwBQD+8=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-533-BxngnTFtPem_kaS2zA9wpg-1; Wed,
 16 Dec 2026 14:16:17 +0000
X-MC-Unique: BxngnTFtPem_kaS2zA9wpg-1
X-Mimecast-MFC-AGG-ID: BxngnTFtPem_kaS2zA9wpg_1797430576
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E5D9B180047B;
	Wed, 16 Dec 2026 14:16:15 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A4FD41956088;
	Wed, 16 Dec 2026 14:16:13 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v6 0/2] rv: Adapt handle racing preemptions in nrp
Date: Wed, 16 Dec 2026 15:16:07 +0100
Message-ID: <20261216141609.334529-1-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: Db6Bb4vk9iVgO9p_jVS1fOxfW6b54CuxDioV_jxDjL0_1797430576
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

Changes since V5 [2]
* Dropped guard on rescheduling as not strictly needed and potentially
  wrong in very rare conditions
* Dropped irq_entry again since the new edge was weakening the model

Changes since V4 [3]
* Restore irq_entry event to cover irq with cleared TIF on nested_preempt

Changes since V3 [4]
* Fix racing corner cases theorised by sashiko

[1] - https://lore.kernel.org/lkml/arqhnt6lW8qiCo19@gpd4
[2] - https://lore.kernel.org/lkml/20261215150829.474610-1-gmonaco@redhat.com
[3] - https://lore.kernel.org/lkml/20261211162941.288415-1-gmonaco@redhat.com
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
 kernel/trace/rv/monitors/nrp/nrp.c       |  59 +++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       |  56 +++++++++++--
 kernel/trace/rv/monitors/nrp/nrp_trace.h |   4 +
 kernel/trace/rv/rv_trace.h               |   2 +-
 tools/verification/models/sched/nrp.dot  |  23 ++++--
 8 files changed, 193 insertions(+), 63 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

