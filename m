Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322618;
	b=PIVYVITzxOh3Y1J9DZwhgLknbLgMwnhwMNTKpSaCxXLALEK/xznHK6gN7a1wBR58N0se
	 UAcqa7aiiDqqLfKQmy8oJw7JW6qQKLfyLw49z3iAUJGG6lixTB2CHTfrRe73fXBtG2ijP
	 by4nmWGd70FmEszX8U6JF+p/uQQeAQyXTlbYSyv6qlnIF+OHAMo80+kw/oYp4aUYqycIV
	 a5NizZ5Desc8JqlIba4UrM5XrC8iU3w4yLocIZZlk93EKTfA2WLnwCEdGfC4T5nE1e8Tk
	 UOPWnYt8GCpCpz8Nd/sszo6e6i8Hfqqjkpt42I4SRecG9qt2WqFR2UAL+5qWeeSuPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322618;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=7ivXbpmmT04mvBqB9Ove5x+J6nd6y4xo+1JE2bSV6Ik=;
	b=eIvSbTlIBNu2NfaPrhMbFcTjjauzU99g+qnmIBQtCVI3C9BuGOMaLlrLkGp8q2AS/ba4
	 pJGONNhtQXtHi6UTL1oNr7vimUrCeXi5GUyj8VXB1KSdSS73Tm9SX+9hBij6LVu29ikIt
	 89JZxwQduIoDz9qGCN5+DhTre9hPoeVxzRRGLWAoCyKOBa6L/xjv7IxP5aFUQP9IDSHGZ
	 g4uhi9Bb5pa9VDBJERpTwxGyjvxXCGlT9nPm79RyruGe1Mi9V2O4cWLikMlzZlwkvkKZ1
	 5GDA1OYTyMiqK61Iq8Y8tDPdcb+3KQEvvNxUpSLbq2nroMpjRotzZo7iHSwA99c+YdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GwqtEonP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39275606A32C
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:16:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39275606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GwqtEonP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797322617;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7ivXbpmmT04mvBqB9Ove5x+J6nd6y4xo+1JE2bSV6Ik=;
	b=GwqtEonPa1isUlcex/9dOr79ZBRjEhL4bxZxiA1YBUbwDy5HnSZwlCZGqdNnHKys4DlSWB
	qS8hIhOBpvtR9nCh5kDspZUinng0xYkEoDE5ACIVeNzwxF4jOoyimBNEj8kVWZ/zjmo8XE
	ZALnUW/5LqjH5VqgpoxB6yZXlwybwbU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-134-QM7WiH_7NC2FenfmV54fuw-1; Tue,
 15 Dec 2026 08:16:51 +0000
X-MC-Unique: QM7WiH_7NC2FenfmV54fuw-1
X-Mimecast-MFC-AGG-ID: QM7WiH_7NC2FenfmV54fuw_1797322610
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 77C2D180047F;
	Tue, 15 Dec 2026 08:16:49 +0000 (UTC)
Received: from thuth-p1g4.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 336C41956086;
	Tue, 15 Dec 2026 08:16:46 +0000 (UTC)
From: Thomas Huth <thuth@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Yury Norov <yury.norov@gmail.com>
Subject: [PATCH] tracing: Replace __ASSEMBLY__ with __ASSEMBLER__ in the trace_printk.h header
Date: Tue, 15 Dec 2026 09:16:45 +0100
Message-ID: <20261215081645.84511-1-thuth@redhat.com>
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
X-Mimecast-MFC-PROC-ID: b6YIw4RYsxd_72QPIZVRHruJPSCHa_qdUsvepHR0hC0_1797322610
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

While the GCC and Clang compilers already define __ASSEMBLER__
automatically when compiling assembly code, __ASSEMBLY__ is a
macro that only gets defined by the Makefiles in the kernel.
This can be very confusing when switching between userspace
and kernelspace coding, or when dealing with uapi headers that
rather should use __ASSEMBLER__ instead. There are currently
some efforts going on to standardize on the __ASSEMBLER__ macro
that is provided by the compilers, thus let's use this macro
in the trace_printk.h header, too.

Signed-off-by: Thomas Huth <thuth@redhat.com>
---
 This fixes the "tracing: Remove trace_printk.h from kernel.h" patch
 that is currently in linux-next. Feel free to squash it there if
 that's more convenient.
 Alternatively, I wonder whether the "!defined(__ASSEMBLY__)" could
 simply be completely dropped here ... there does not seem to be
 any compelling reason for assembly code to include this header now
 that it has been separated from kernel.h?

 include/linux/trace_printk.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_printk.h b/include/linux/trace_printk.h
index 74ce4f8995c49..33b5a1ce1b510 100644
--- a/include/linux/trace_printk.h
+++ b/include/linux/trace_printk.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: GPL-2.0 */
 #ifndef _LINUX_TRACE_PRINTK_H
 #define _LINUX_TRACE_PRINTK_H
-#if !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
+#if !defined(__ASSEMBLER__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO)
 
 #include <linux/instruction_pointer.h>
 #include <linux/stddef.h>
@@ -148,5 +148,5 @@ ftrace_vprintk(const char *fmt, va_list ap)
 	return 0;
 }
 #endif /* CONFIG_TRACING */
-#endif /* !defined(__ASSEMBLY__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
+#endif /* !defined(__ASSEMBLER__) && !defined(__GENKSYMS__) && !defined(BUILD_VDSO) */
 #endif
-- 
2.56.1

