Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358621;
	b=P6g/vsXPyiqqwFb9CyJaBk5iYGT2v5gyw7wBpvUXM/oUWWU5HYVKIoDkPMezWsd4H1qH
	 BbtMOYbokj03XN1VIypjUtldHeqaUisN8JvknLbFKjobrprqQKZ7CAE8V0JQu4SiYLnpI
	 x+kLAgEgCVvwB5hBXPs+K5Id7oeuGtXymGoGKSPC6DV+x/jBSZW5yhKf+HV9sL3n8OUrK
	 v/tEfBs3xGaUuzE1yQm9X8FNl5Dkazs2DbADdvWTg/hjszu2ibuly79BHFvoRQmvnTq8y
	 ArB9aIvf/zPMgBn3uUFZKoleprgLt8IhN9yPOy7eAKDcHn28IWzyJ4AtlsQ7so7xjmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358621;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=43MTO39MaMduPPcsTLqq8jlQswSwL4tXl0AMZ+p9H/4=;
	b=thQ6LQyThvYHNPZDpySoS2TwY5+4MFwZ5/5BJSdRfvlrCIEL9SwtXZxYDF8evcX0Dhg1
	 PXFFnU/W8VHUlGPM68kRwd8VXrFwRjOWP2KcF/bQM9fOmeYypNuY9QBrPqeSlJDaTVr8Y
	 /IaQxMm5NRFmcvz/2OstAk/iWne/wMwH9JsJIFR252XKLp4wKuXSnsxPD3ap+oWBZgqkk
	 sS+bqHWSSPeQhCQoH2LdaLTSRltHybt92rclphV4Qjz+Nr1ghexxvnvOZXKn5aqwVrG5J
	 JqociUpWuxUkMZLoiDgJPs/IpBk8OIu8SRYLH+h4NHj4gxGFBE/f+AkmmtbNoMeNQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q39QGEzB;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56C8606A32C
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56C8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q39QGEzB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797358619;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=43MTO39MaMduPPcsTLqq8jlQswSwL4tXl0AMZ+p9H/4=;
	b=Q39QGEzB2z2WuEAGi5Td/aWijHAxybdWZgrWRPxK8y9aO+hK49F6nzxgv4ZW2Yj2fhPqIp
	NyiPBXnZzdKybtFQLJOyHtAMbK6FMj43v3aNYjFV0YrSSFNbvlumH1muLcMRFrMhePLaEY
	IBqbwt+zWYwC3fMpfi2CcwqnG73W41U=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-601--TPfGz_kMBOy5XIejMSpSQ-1; Tue,
 15 Dec 2026 18:16:55 +0000
X-MC-Unique: -TPfGz_kMBOy5XIejMSpSQ-1
X-Mimecast-MFC-AGG-ID: -TPfGz_kMBOy5XIejMSpSQ_1797358614
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1903B1956080;
	Tue, 15 Dec 2026 18:16:54 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DBE931800286;
	Tue, 15 Dec 2026 18:16:51 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] tracing: Remove __ASSEMBLY__ check from the trace_printk.h header
Date: Tue, 15 Dec 2026 19:16:49 +0100
Message-ID: <20261215181650.753615-1-thuth@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: x0FXxI0q1G_JrfBdJtkIlVL8T0stCtRyba5dCEw0mjQ_1797358614
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

There are currently some efforts going on to standardize on the
__ASSEMBLER__ macro instead of __ASSEMBLY__, thus the __ASSEMBLY__
in trace_printk.h needs to change. Considering that there no
compelling reason for assembler code to include this header anymore
now that it has been separated from kernel.h, let's simply drop
the check for this macro here.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 Link to previous discussion:
 https://lore.kernel.org/lkml/20261215093725.529da460@gandalf.local.home/

 include/linux/trace_printk.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_printk.h b/include/linux/trace_printk.h
index 74ce4f8995c49..5eaee9c77803a 100644
--- a/include/linux/trace_printk.h
+++ b/include/linux/trace_printk.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 #ifndef _LINUX_TRACE_PRINTK_H
 #define _LINUX_TRACE_PRINTK_H
-#if !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
+#if !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
 
 #include <linux/instruction_pointer.h>
 #include <linux/stddef.h>
@@ -148,5 +148,5 @@ ftrace_vprintk(const char *fmt, va_list ap)
 	return 0;
 }
 #endif /* CONFIG_TRACING */
-#endif /* !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
+#endif /* !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
 #endif
-- 
2.56.1

