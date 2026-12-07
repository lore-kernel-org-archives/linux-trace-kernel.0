Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655606;
	b=OGwht2eWnMBkvW0WGHKlSIPLTRwbY6iMGLJzzPT91hvYFIkp8Mhs3NsjUT1fNii1fR5y
	 ZOCqNHRpdjaQR2TTErMzQSMlEk0FSSC8gK0p1inKGqZJF6fgO9MNBflzQW4+Jyk6PgXro
	 07nxN2tMtHaV4CUe/8zwyN3mw+G9VZF/dDLvudddqYdEoFxzlhaWUNq3ckMEfEc9ywg1d
	 15IY5iO3BO8Jamdy5usrCUEiH8r/VIDTk/FLnhgrD4eVEqqEKvT6h7fu8NIJ7W3oEbeC1
	 LfIAInk7Axgx5d8EGHylnB2k3O3QsIrEuCTYZzHyV4zCYYCcX7UmkMQxBPs7ugEMD4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655606;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=buZszJokapdH8sLG5XuPXvCD94beDzT6diYDuK140yo=;
	b=wdrtvn0UR4VbsjPDtIsuahTD8FT9m8vHn6rQWASc2c9Y0nHc3gR1BNeHrDHp/uuuMPhr
	 8ghPueYMiBA2cMAXMeyqCpMNOmN+9KpZ1nLpmgHuhAL3Gvttu/TV6iD7PM4e5/kpTXX5t
	 0aCNa8Jf9O3mZv71gLuqxWP6OsLxuYwKTgLJnUBBSfKtedW13VG7G5leVYEkkOwWYXAIg
	 C3c7xMvZcRvCwM0WfKkg/8UtyBkupGj9L9t2hCbt7wsVPeIB1vr0oGgLJQpjzXrPQqhBq
	 UWEU/xD0wOgLgqSUPb+vFZCl68C17xmjRC7CV4Rd4uu3SWMJprL6p6xiphPVzpjSKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="gR4m/L3+";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F033606A688
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F033606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gR4m/L3+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796655597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=buZszJokapdH8sLG5XuPXvCD94beDzT6diYDuK140yo=;
	b=gR4m/L3+enmHz70n/Ayesu2xmu7Gb5/up8DXG4P8TKhtJWXt5eq1AyyEmtdlW2+XqH5drZ
	aoPMj86AA/Gupx+UPG2esMKdbL4doEenHQg+G7gzrV7Oti6rsZhaLesApg0XRUPS7UaIak
	peytWNk6mSMqxLBherQuaHhTV8T/RwU=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-301-CTUbSHsXNbKBSf_ma7Aezw-1; Mon,
 7 Dec 2026 14:59:49 +0000
X-MC-Unique: CTUbSHsXNbKBSf_ma7Aezw-1
X-Mimecast-MFC-AGG-ID: CTUbSHsXNbKBSf_ma7Aezw_1796655585
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3E5431964CF4;
	Mon,  7 Dec 2026 14:59:45 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 850B71955DA4;
	Mon,  7 Dec 2026 14:59:42 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Tomas Glozar <tglozar@redhat.com>
Cc: John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	Chaosheng Qu <chaosheng.qu.linux@gmail.com>,
	linux-trace-kernel <linux-trace-kernel@vger.kernel.org>
Subject: [PATCH 1/3] rtla: Always reset stop tracing before starting instances
Date: Mon,  7 Dec 2026 15:58:51 +0100
Message-ID: <20261207145853.727801-1-tglozar@redhat.com>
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
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 7dn6rUDfYduRm8bCAoo6-Nbozo0VDnB2NAOlfcF2LEI_1796655585
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Commit c219d4ee1d63 ("rtla: Set stop threshold after all instances are
enabled") moved setting the osnoise options stop_tracing_us and
stop_tracing_total_us from osnoise_apply_config() /
timerlat_apply_config() to osnoise_enable() / timerlat_enable() right
after the tracefs instances are started.

This fixed a race where tracing stopped prematurely when not all
instances have been started. However, a pre-set value of
stop_tracing_us / stop_tracing_total_us may still interfere with the
measurement.

To prevent pre-set values from interfering, unconditionally set both
stop tracing options to 0 in common_apply_config(). If stop tracing is
needed, the existing code will set it later, after all instances are
enabled.

Fixes: c219d4ee1d63 ("rtla: Set stop threshold after all instances are enabled")
Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 tools/tracing/rtla/src/common.c   | 16 +++++++++++++---
 tools/tracing/rtla/src/common.h   |  2 +-
 tools/tracing/rtla/src/osnoise.c  |  2 +-
 tools/tracing/rtla/src/timerlat.c |  2 +-
 4 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/tools/tracing/rtla/src/common.c b/tools/tracing/rtla/src/common.c
index ac4172bcc4444..fa653fc74f3e3 100644
--- a/tools/tracing/rtla/src/common.c
+++ b/tools/tracing/rtla/src/common.c
@@ -118,6 +118,16 @@ common_apply_config(struct osnoise_tool *tool, struct common_params *params)
 		goto out_err;
 	}
 
+	/*
+	 * Reset stop tracing thresholds before starting the tracers.
+	 *
+	 * This prevents a pre-set value from stopping tracing prematurely. Stop
+	 * tracing is set later after starting all instances if needed.
+	 */
+	retval = osn_set_stop(tool, true);
+	if (retval)
+		goto out_err;
+
 	return 0;
 
 out_err:
@@ -421,18 +431,18 @@ int hist_main_loop(struct osnoise_tool *tool)
 	return retval;
 }
 
-int osn_set_stop(struct osnoise_tool *tool)
+int osn_set_stop(struct osnoise_tool *tool, bool unset)
 {
 	struct common_params *params = tool->params;
 	int retval;
 
-	retval = osnoise_set_stop_us(tool->context, params->stop_us);
+	retval = osnoise_set_stop_us(tool->context, unset ? 0 : params->stop_us);
 	if (retval) {
 		err_msg("Failed to set stop us\n");
 		return retval;
 	}
 
-	retval = osnoise_set_stop_total_us(tool->context, params->stop_total_us);
+	retval = osnoise_set_stop_total_us(tool->context, unset ? 0 : params->stop_total_us);
 	if (retval) {
 		err_msg("Failed to set stop total us\n");
 		return retval;
diff --git a/tools/tracing/rtla/src/common.h b/tools/tracing/rtla/src/common.h
index ec2f6f86ec3a0..294f3bb0cfa04 100644
--- a/tools/tracing/rtla/src/common.h
+++ b/tools/tracing/rtla/src/common.h
@@ -192,7 +192,7 @@ bool osnoise_trace_is_off(struct osnoise_tool *tool, struct osnoise_tool *record
 int common_apply_config(struct osnoise_tool *tool, struct common_params *params);
 int top_main_loop(struct osnoise_tool *tool);
 int hist_main_loop(struct osnoise_tool *tool);
-int osn_set_stop(struct osnoise_tool *tool);
+int osn_set_stop(struct osnoise_tool *tool, bool unset);
 
 void common_usage(const char *tool, const char *mode,
 		  const char *desc, const char * const *start_msgs, const char * const *opt_msgs);
diff --git a/tools/tracing/rtla/src/osnoise.c b/tools/tracing/rtla/src/osnoise.c
index 19b22a65fe72c..de149f9c8a1e2 100644
--- a/tools/tracing/rtla/src/osnoise.c
+++ b/tools/tracing/rtla/src/osnoise.c
@@ -1016,7 +1016,7 @@ int osnoise_enable(struct osnoise_tool *tool)
 		}
 	}
 
-	retval = osn_set_stop(tool);
+	retval = osn_set_stop(tool, false);
 	if (retval)
 		return retval;
 
diff --git a/tools/tracing/rtla/src/timerlat.c b/tools/tracing/rtla/src/timerlat.c
index 169aa9a6569d6..4961538ebb46e 100644
--- a/tools/tracing/rtla/src/timerlat.c
+++ b/tools/tracing/rtla/src/timerlat.c
@@ -199,7 +199,7 @@ int timerlat_enable(struct osnoise_tool *tool)
 	 * on threshold
 	 */
 	if (params->mode != TRACING_MODE_BPF) {
-		retval = osn_set_stop(tool);
+		retval = osn_set_stop(tool, false);
 		if (retval)
 			return retval;
 	}
-- 
2.56.1

