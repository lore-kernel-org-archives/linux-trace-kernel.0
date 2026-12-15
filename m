Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347332;
	b=OHr5elgtBbOsawolNgHhh2sOu86EdfxjBSO2/sMBB8V34IDuMEQ6DBu0MCtoqFMmN+Rl
	 nglK8ygjlKndK9SvXWnC6hGfdgWqIyvG2UJqwrr6+1IYELCy5ergx9Ng8SmWRVrzO76sM
	 G3Wdgjxh7BYoeHbz3/TG6QtFQIkq7S0WZLGYUIuHWiHR5ogKnBS59EdJtP6Iv4AeDj4I4
	 PJ1QxA1apgnf/jTtJwEhePQ0QThYATLYy2yHsW4L9hSeVFthPoGAC2BoxtF+5mxJNihac
	 wco5i/bPKkkXqdv5l4toNQzjReGUnO1U/CM8YReWZWMX9ppk5lRGz9ouLipMSpFmlCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347332;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=ppa8qM9TUGbav2KLoSJWsfQcdS0NKhCHSTHi/DyOKCp0I0XlQBfloUu1Ks0wr+L7jnV1
	 BTdL/6FZ/fMiemWUviBTeYZdtpqNw2plyQvNa5zkap0EeZYyTQA/rRl7ZrL7mXul1lNHM
	 PX91ROfG3bUFX3eIZxmLw0RuHmgI1jL3GRDZHm9dT2GazRytRBVZULk+e6+EQSbpM5mWz
	 hue9lpEAfP0QZPjSAtFlXqa+qivUBdjgCwoqiR4tjtPNyRIVpg2YkspVKE2sxBi7OkNl9
	 8577v2+uHg1hiMa2LfsKV3pB0TLUNw5K1rRH83VGQFVd7HisF7Mgm8ovXl1BJhrTw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gmklkrUT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B35606A685
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25B35606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gmklkrUT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797347331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=gmklkrUTtRQk/F9s7nORhG46sZ75zhH+fcaEJfS/u9ZAgSuWAdQc3Rk9VpOgUphM2gO99p
	lYxsyuEa1h4zB119bd/jOfapsa1TsBaDCpSDf8dCNTAosfiparh/Cqq8jQIP3OtWIMcKFN
	7p2xbx50DOpdlVwFHagpvlYr0Gq3eVA=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-197-b6kaZIzfOPiSM-2wvKA8uQ-1; Tue,
 15 Dec 2026 15:08:48 +0000
X-MC-Unique: b6kaZIzfOPiSM-2wvKA8uQ-1
X-Mimecast-MFC-AGG-ID: b6kaZIzfOPiSM-2wvKA8uQ_1797347327
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4CADB19560AA;
	Tue, 15 Dec 2026 15:08:47 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1A737195608B;
	Tue, 15 Dec 2026 15:08:44 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v5 1/2] rv: Skip HA auto cleanup for monitors without a timer
Date: Tue, 15 Dec 2026 16:08:28 +0100
Message-ID: <20261215150829.474610-2-gmonaco@redhat.com>
In-Reply-To: <20261215150829.474610-1-gmonaco@redhat.com>
References: <20261215150829.474610-1-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: kYDjfeyRuej6p0bcnfk5l6qwWWs6PGVhWGKkfDHM-W8_1797347327
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Some HA monitors do not use timers. Per-task monitors arm a cleanup
handler on task-exit to disable timers, but this isn't necessary if
timers are not in use for the monitor.

Ignore the cleanup handler for monitors that do not use timers.

Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 include/rv/ha_monitor.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
index 6e1c7fe5449a..2f66e63b2a59 100644
--- a/include/rv/ha_monitor.h
+++ b/include/rv/ha_monitor.h
@@ -39,6 +39,11 @@ static bool ha_monitor_handle_constraint(struct da_monitor *da_mon,
 #define da_monitor_reset_hook ha_monitor_reset_env
 #define da_monitor_sync_hook() synchronize_rcu()
 
+/* No need for cleanup. */
+#if !defined(HA_TIMER_TYPE) || HA_TIMER_TYPE == HA_TIMER_NONE
+#define HA_SKIP_AUTO_CLEANUP
+#endif
+
 #if !defined(HA_SKIP_AUTO_CLEANUP) && RV_MON_TYPE == RV_MON_PER_TASK
 /*
  * Automatic cleanup handlers for per-task HA monitors, only skip if you know
-- 
2.56.1

