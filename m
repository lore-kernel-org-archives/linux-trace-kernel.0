Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432263;
	b=R7hem+eEDakzRhZkKZ1Hh1DuL8RikbWaQCqISM3xxisuXCTSNQbecgDs9Odu74yRJKKm
	 wCRFtLDgRhX/WhIysL4K7WNx5wNyDOY57ZGe3Ew5CEBHvuL/ZpzBHDCS/C4USzEIEGGN6
	 5CcD4yI9hZ0ce4ni8c+hCr4CCypeXzDYTkKCyZNSy2khBihxZEGLB68HGRvFOQv96zIjm
	 BEHp2BbToFElv/zB0Bf7OEFpsvaRuU9LZwTMGWgn5h22aMR7Xe86LE8JFzn5+ySmA6XSu
	 akaSXYSjU3LRFJX8QbxDIVjv3RCYwPcvtsN5BQ11vmEyrBBlr5H8NaGnhzDiwHpWzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432263;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=GequTBL475swTZfegKxvuxRN+tuGKeo6Rt0tKfAm0uc=;
	b=0Aw+J+YjIXNaWjwdXKyj19d3ZTJt5QisWSuGeQG08JIUKNUQWzK90OOep9paovpk4Jfc
	 Csa4HMzHoDnBNTYUlEkIBlSm7y9CuYXoL8HA2rRwZ+N1uOtqa6XMqdLJ1CZnbUPXQtdPl
	 1CaMDh4qFOfKPBTxSU0L64Cu/EVTlCPgSLzUwp5ENbtImmHkBlJ/zwn2gJaj0dRAhF59u
	 nk60IdWpKzBp5boUfsNc9jOwfLNfIgPhpj7XSFBmakDB8O/BpMr+HuMGr+bAP/QSHrPW0
	 BpwVZRYIMQ+SCJayPoK/dPdGXzmxkWUMln77BII59q17qi2celtde5J0G6Ylpoxl0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Y11uPJ/v";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E87D606A326
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E87D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Y11uPJ/v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GequTBL475swTZfegKxvuxRN+tuGKeo6Rt0tKfAm0uc=;
	b=Y11uPJ/vQMsZRz022rj/Ky8U3J59pTPybxMwAqRr07nKYnZYGceuLbfr9ZRYXwIpfGuhsa
	8vSIiTyMYzFlCdLPQkKpxUa5H/SYJXQ8lorkx745hf0jm9p5GO5DgtpbJI06S76KJLBYu+
	KgQZ67E4RphVK84eFVZet64vAVLElXw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-336-5ailRET4MFiDpvqUrYRQmQ-1; Wed,
 16 Dec 2026 14:44:16 +0000
X-MC-Unique: 5ailRET4MFiDpvqUrYRQmQ-1
X-Mimecast-MFC-AGG-ID: 5ailRET4MFiDpvqUrYRQmQ_1797432255
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EB165180044F;
	Wed, 16 Dec 2026 14:44:14 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0CA6A180047A;
	Wed, 16 Dec 2026 14:44:11 +0000 (UTC)
From: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Tomas Glozar <tglozar@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	John Kacur <jkacur@redhat.com>,
	Luis Goncalves <lgoncalv@redhat.com>,
	Crystal Wood <crwood@redhat.com>,
	Costa Shulyupin <costa.shul@redhat.com>,
	Wander Lairson Costa <wander@redhat.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH 4/4] Documentation/rtla: Standardize and update timerlat examples
Date: Wed, 16 Dec 2026 15:41:39 +0100
Message-ID: <20261216144139.352716-5-tglozar@redhat.com>
In-Reply-To: <20261216144139.352716-1-tglozar@redhat.com>
References: <20261216144139.352716-1-tglozar@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: 2s5010Qr6_9ASZQCn-gnX3-5qQcZh8PDcIdtOYTrWpw_1797432255
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The examples in rtla-timerlat-top(1) and rtla-timerlat-hist(1) use
shortened versions of commands: "timerlat" in place of "rtla timerlat
top", and "timerlat hist" in place of "rtla timerlat hist".

Use the full commands to reflect the corresponding manpages of osnoise
tools, which do not use shortcuts, and to be less confusing for new
users.

Also, add -k to the command line, as the output reflects kernel mode,
and user mode has been the default since commit fb9e90a67ee9
("rtla/timerlat: Make user-space threads the default").

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 Documentation/tools/rtla/rtla-timerlat-hist.rst | 2 +-
 Documentation/tools/rtla/rtla-timerlat-top.rst  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/tools/rtla/rtla-timerlat-hist.rst b/Documentation/tools/rtla/rtla-timerlat-hist.rst
index e51be07287358..6037f16fc3ccf 100644
--- a/Documentation/tools/rtla/rtla-timerlat-hist.rst
+++ b/Documentation/tools/rtla/rtla-timerlat-hist.rst
@@ -31,7 +31,7 @@ hist** will change the priority of the *timerlat* threads to run under
 *1ms* period is also passed to the *timerlat* tracer. Auto-analysis is disabled
 to reduce overhead ::
 
-  [root@alien ~]# timerlat hist -d 10m -c 0-4 -P d:100us:1ms -p 1000 --no-aa
+  [root@alien ~]# rtla timerlat hist -k -d 10m -c 0-4 -P d:100us:1ms -p 1000 --no-aa
   # RTLA timerlat histogram
   # Time unit is microseconds (us)
   # Duration:   0 00:10:00
diff --git a/Documentation/tools/rtla/rtla-timerlat-top.rst b/Documentation/tools/rtla/rtla-timerlat-top.rst
index d7a330b213d08..ca7fc001e919d 100644
--- a/Documentation/tools/rtla/rtla-timerlat-top.rst
+++ b/Documentation/tools/rtla/rtla-timerlat-top.rst
@@ -30,7 +30,7 @@ In the example below, the timerlat tracer is dispatched in cpus *1-23* in the
 automatic trace mode, instructing the tracer to stop if a *40 us* latency or
 higher is found::
 
-  # timerlat -a 40 -c 1-23 -q
+  # rtla timerlat top -k -a 40 -c 1-23 -q
                                      Timer Latency
     0 00:00:12   |          IRQ Timer Latency (us)        |         Thread Timer Latency (us)
   CPU COUNT      |      cur       min       avg       max |      cur       min       avg       max
-- 
2.56.1

