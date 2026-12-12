Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067585;
	b=v/nCFhkO/GjgV/rITGmcikC6E2iMw8rl3edCXpS+ZXhkXal4y0szINuSWf6klZqx4RHj
	 PUhpqLF/Q215c0AbAL5IkoAEuGR1BFxHqOxXEHKF1WDqwX5wNf+4J1YwthY6pjkyM9Mht
	 QWa1MoNwJ+WwMO+Ci3jV5KVdUvhMODMOp6ke119mmUNnlwGgUk3609d7pSrX+JVDQaJYa
	 PdlSvd7/6f3OmJ4KgMKHpEMOvj0352WDS+DeiNjk0hOVjy+uRQ6+OrraFE+pLV8SvlW/G
	 nghN7crtbCWt1Zkl1DJwuGUl1rACatJyxqiXSCyoNwNE6+Hn0KV0u22iuEqMkmD4WdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067585;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+4SvpOi/qU8zmdQ1W+Plfi2/TlxI+bzi+z5TXh2XfUc=;
	b=rZ5rffR/Y5/9uTMlSleNZ1/rGK9J+iTOe1CXODN/0bTb+eWNJNSBPhUvrMt0uhY62I5z
	 vyvBvbCXtgjaKiVamYOaFYLRKvmtyAc/V85+/VDGc3c2GNB7GSFPTGliLusVDFxkRSz8S
	 Cx1wyoFKGMRNO1nUJeLpkLgOad0eCdWG/f/zPd2jHsargRoKd2yqWGJeO3Ymeig5qk39F
	 /6LfX0/2qXiRIr/+kDty1XT5+UQ8spgCNRABK2q+ZPMJdBpLkILpwtPLptXioWWeTnwyV
	 lFb6Zbi2YEATN3LK5b9khCuQ/y+/q9I4y7HbPk+ZW0kzCI2636hYWJsmLroBRUxejEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=FGHfD2KB;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=uaSkSXpa;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE3D606A329
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE3D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=FGHfD2KB;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=uaSkSXpa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067583;
	bh=kwOGjlZoFHvRefPjb6ho3EVMegk0FClaxgyAjtlMYGY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=FGHfD2KBhcOnR+O6U30A/fVmCoS2NNzMD38Dke3PsVMHkSoS+8pzniI3vVhRb3aiO
	 79FnVXflygP4Zi3kUfgb7/SK7wUU6zVTX2f11+0xG33rDr1gUtiYf40kLVEM1kHTcw
	 IuYp228SKDSmDODXo/0mcXlZWifLrp1IM+LuCtkAmBya0s7jVexIOirTvIy8zyF2vT
	 yPKZsPileiRzHjCEERhSUjQ7PbFrJzJ8u++X459qUyxbI48yqY3KzfJ4knyKNEoXhi
	 y4h1n6H4/XNzYBb2N8zIs2AsaeJ7PHC2QPU/ihzNy4I9Nkow/63kmZtq4FTCC9UvZe
	 86dAzVFMUoSjw==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id 6QDHRbWFR4GgYfrXbFIn1Q
  for <linux-trace-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067583; bh=kwOGjlZoFHvRefPjb6ho3EVMegk0FClaxgyAjtlMYGY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=uaSkSXpau+2SNBDatVSxo/nWDkB5aZD8O1t9SSLnin956Wp7xgNSHSzoGcjOBw0zc
	 a84olYADkzhQHM4XXYznpE51fLsedCUB4+Pm2S/ehcA83+9WpK05Z364tD3adJtGjW
	 2dXvJ7kwgpvzW99KzQe41+8D0IvRJulC2IxX5dH/M2nTvoWThrUXGVKQDsjyn0zX4C
	 OGXIoab+qFFhRo3iG8Ljy4CRnc2aiIQHlIEfM7ExXaU6Ip52YxoEzCpLFeIRJuAMTN
	 msypujFGg4AWAn7S8YCHd2i8mk7KOOJhnLtrFnm/vTZsUITjRk8yueTTO0r3LRb1aY
	 vKn/G5Up6YcMA==
X-Session-ID: Gwv008LkSf6i7eyI4Dknvg
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sqKqKAblFqJZ+HmZaAu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id Gwv008LkSf6i7eyI4Dknvg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:22 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Li Zefan <lizf@cn.fujitsu.com>,
	Joel Fernandes <joelaf@google.com>,
	"Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4 1/5] tracing: Unwind trigger state when event enable fails
Date: Sat, 12 Dec 2026 18:26:17 +0900
Message-ID: <07a3dc74081c04788cb84979ee1d65d926d6a27d.1797036808.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

register_trigger() and event_enable_register_trigger() remove the new
trigger from the event's trigger list when
trace_event_trigger_enable_disable() fails, but they leave the trigger
mode and soft mode references that the failed call took.

With the trigger mode reference left set, a later trigger on the event
no longer enables the event. With the soft mode reference left set,
disabling the event no longer unregisters its tracepoint. After an
explicit enable of the event, removing its trace instance frees the
event file while the tracepoint callback is still registered, and the
next hit of the event reads the freed file.

Undo the failed enable with trace_event_trigger_enable_disable(file, 0),
as hist_unregister_trigger() already does for histogram triggers.

Fixes: 2a2df3211588 ("tracing: Add 'traceon' and 'traceoff' event trigger commands")
Fixes: 7862ad1846e9 ("tracing: Add 'enable_event' and 'disable_event' event trigger commands")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events_trigger.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index a2487ad7fef8..cc4266cd4249 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -721,6 +721,7 @@ static int register_trigger(char *glob,
 	ret = trace_event_trigger_enable_disable(file, 1);
 	if (ret < 0) {
 		list_del_rcu(&data->list);
+		trace_event_trigger_enable_disable(file, 0);
 		update_cond_flag(file);
 	}
 	return ret;
@@ -1893,6 +1894,7 @@ int event_enable_register_trigger(char *glob,
 	ret = trace_event_trigger_enable_disable(file, 1);
 	if (ret < 0) {
 		list_del_rcu(&data->list);
+		trace_event_trigger_enable_disable(file, 0);
 		update_cond_flag(file);
 	}
 	return ret;
-- 
2.43.0

