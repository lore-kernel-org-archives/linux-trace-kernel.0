Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432260;
	b=UgnR9pDyNh9sVlq2bzNgXC/Sd0rEO3B8zsGgRGdhbwqN2/6MkizRvcFzfZQHQdRzveKJ
	 EZupr4Cngf8Jyowxn7PJ8gedJFM5zWhybWEcDwuJg0qvMMCOlyNbMNwHSBoqHFAe9KgA6
	 U1y9Ke7h9cmIllJWy+Y0qeyjdbnuHL99GcRDAt5sc4cFZqOk9KHIAnu85Ek8CC6oWwCv3
	 002PXek1e+v+TdiuHNE9kllsVf30W6gixmDThlNWtVA8Ui165+nILXsY4apDiMV+a1UCS
	 yefD1OVL82sCNPietkrWyt4eKlpwTW9nrlKS702WF90B/LFadGe9x52rr87udbwYYjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432260;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=+zGkBCWFE8IiL7gRRLPdan4q47WEelLSah1+jWZjFK0=;
	b=kO5VdarlKzL9bWe+PxJ5jr6IVflwlaHCepOWSBlFhfkmlpxF/xg6FbevgqxLYBp4qtpp
	 FwEJGLRDfUorUkPc/efEux0/rocOTNGc2KGwt3Y3s7MCefN4qEz0GFk0TzGoKsZSe9Qhi
	 14SCwoBmuV0kFjOHtUpy/c4LwkFPhXLy8oze2Iuiv6FQvQBg5DCkD4qmm86lxtmoQXEt1
	 dBCwdnuNsugCxlwcRP5BfXR8xv+mxr0jxzW+Z5RTbssWHAtNUBFvrGC04SfokRCgXIpLk
	 guYxMJJz/VLE9/puprGRpYDQ+kkIhBqcMXQ90m00DOIi3F+4p0vuZSXefCO99nLT5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LFysLGZa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658FF606A322
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LFysLGZa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797432258;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+zGkBCWFE8IiL7gRRLPdan4q47WEelLSah1+jWZjFK0=;
	b=LFysLGZajXkbWm41glpnLbLjNyaQac2vdbZmHpyEv4wztwCamaJVxpVoOCz2VcqerPDIWk
	aDNfxFb3yuEU6772hUuoxzdY6Yat8oiYa1e20CDsofKurqixuteoWg4Y60+bLq7vUiUUax
	FFUD62UGQRmzHF0xWR0/qKB62Ntm9ro=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-212-8Tffs3B8OuyakV2VjdVARQ-1; Wed,
 16 Dec 2026 14:44:13 +0000
X-MC-Unique: 8Tffs3B8OuyakV2VjdVARQ-1
X-Mimecast-MFC-AGG-ID: 8Tffs3B8OuyakV2VjdVARQ_1797432251
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A48CA1800476;
	Wed, 16 Dec 2026 14:44:11 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3644C18004F8;
	Wed, 16 Dec 2026 14:44:07 +0000 (UTC)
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
Subject: [PATCH 3/4] Documentation/rtla: Move example section before options
Date: Wed, 16 Dec 2026 15:41:38 +0100
Message-ID: <20261216144139.352716-4-tglozar@redhat.com>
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
X-Mimecast-MFC-PROC-ID: EaSLFHJTmpsTVgNHPwsXawBDxDk43JT8oefQkxOxxSQ_1797432251
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Because the OPTIONS sections are very long, the EXAMPLE sections of rtla
man pages are pushed towards the end of the document.

The example is more illustrative of the general operation of the mode
and the output the user can expect. Also, it is much more useful as the
first thing a new user sees than the exhaustive list of options.

Move examples before options to make the manpages more readable.

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 Documentation/tools/rtla/rtla-hwnoise.rst     | 16 ++++-----
 .../tools/rtla/rtla-osnoise-hist.rst          | 16 ++++-----
 Documentation/tools/rtla/rtla-osnoise-top.rst | 24 ++++++-------
 .../tools/rtla/rtla-timerlat-hist.rst         | 22 ++++++------
 .../tools/rtla/rtla-timerlat-top.rst          | 36 +++++++++----------
 5 files changed, 57 insertions(+), 57 deletions(-)

diff --git a/Documentation/tools/rtla/rtla-hwnoise.rst b/Documentation/tools/rtla/rtla-hwnoise.rst
index 2e9530e0050bb..4692c116b8f4b 100644
--- a/Documentation/tools/rtla/rtla-hwnoise.rst
+++ b/Documentation/tools/rtla/rtla-hwnoise.rst
@@ -32,14 +32,6 @@ The tracer uses dedicated kernel hooks to distinguish kernel-side NMIs from
 hardware noise (for example, non-kernel IRQs, including NMIs and SMIs, or
 stalls).
 
-OPTIONS
-=======
-.. include:: common_osnoise_options.txt
-
-.. include:: common_top_options.txt
-
-.. include:: common_options.txt
-
 EXAMPLE
 =======
 In the example below, the **rtla hwnoise** tool is set to run on CPUs *1-7*
@@ -100,6 +92,14 @@ the ideal situation in the same hardware::
     6 #599       599000000            0   100.00000           0            0           0            0
     7 #599       599000000            0   100.00000           0            0           0            0
 
+OPTIONS
+=======
+.. include:: common_osnoise_options.txt
+
+.. include:: common_top_options.txt
+
+.. include:: common_options.txt
+
 SEE ALSO
 ========
 
diff --git a/Documentation/tools/rtla/rtla-osnoise-hist.rst b/Documentation/tools/rtla/rtla-osnoise-hist.rst
index 1777afc598d35..4d4a53f4432d8 100644
--- a/Documentation/tools/rtla/rtla-osnoise-hist.rst
+++ b/Documentation/tools/rtla/rtla-osnoise-hist.rst
@@ -23,14 +23,6 @@ collection of the tracer output.
 
 .. include:: common_osnoise_description.txt
 
-OPTIONS
-=======
-.. include:: common_osnoise_options.txt
-
-.. include:: common_hist_options.txt
-
-.. include:: common_options.txt
-
 EXAMPLE
 =======
 In the example below, *osnoise* tracer threads are set to run with real-time
@@ -56,6 +48,14 @@ histogram is set to group outputs in buckets of *10us* and *25* entries::
   avg:          0         0         0         0         0         0         0         0         0         0         0         0
   max:         30        30        20        20        30        40        40        40        40        50        50        50
 
+OPTIONS
+=======
+.. include:: common_osnoise_options.txt
+
+.. include:: common_hist_options.txt
+
+.. include:: common_options.txt
+
 SEE ALSO
 ========
 **rtla-osnoise**\(1), **rtla-osnoise-top**\(1)
diff --git a/Documentation/tools/rtla/rtla-osnoise-top.rst b/Documentation/tools/rtla/rtla-osnoise-top.rst
index b75937aa126b5..45fe7de2e4cd6 100644
--- a/Documentation/tools/rtla/rtla-osnoise-top.rst
+++ b/Documentation/tools/rtla/rtla-osnoise-top.rst
@@ -25,18 +25,6 @@ collection of the tracer output.
 
 .. include:: common_osnoise_description.txt
 
-OPTIONS
-=======
-.. include:: common_osnoise_options.txt
-
-**--ipi**
-
-	Track sources of IPIs.
-
-.. include:: common_top_options.txt
-
-.. include:: common_options.txt
-
 EXAMPLE
 =======
 In the example below, the **rtla osnoise top** tool is set to run with a
@@ -54,6 +42,18 @@ a summary of the report at the end of the session::
     2 #59         53100000       290842    99.45227        6582           39         855            0        53110         1406           12
     3 #59         53100000       204935    99.61405        6251           33         290            0        53156         1460           12
 
+OPTIONS
+=======
+.. include:: common_osnoise_options.txt
+
+**--ipi**
+
+	Track sources of IPIs.
+
+.. include:: common_top_options.txt
+
+.. include:: common_options.txt
+
 SEE ALSO
 ========
 
diff --git a/Documentation/tools/rtla/rtla-timerlat-hist.rst b/Documentation/tools/rtla/rtla-timerlat-hist.rst
index 12b723746d680..e51be07287358 100644
--- a/Documentation/tools/rtla/rtla-timerlat-hist.rst
+++ b/Documentation/tools/rtla/rtla-timerlat-hist.rst
@@ -22,17 +22,6 @@ occurrence. This tool uses the periodic information, and the
 
 .. include:: common_timerlat_description.txt
 
-OPTIONS
-=======
-
-.. include:: common_timerlat_options.txt
-
-.. include:: common_hist_options.txt
-
-.. include:: common_options.txt
-
-.. include:: common_timerlat_aa.txt
-
 EXAMPLE
 =======
 In the example below, **rtla timerlat hist** is set to run for *10* minutes,
@@ -100,6 +89,17 @@ to reduce overhead ::
   avg:          0         5         0         5         0         4         0         4         0         5
   max:         16        36        15        58        24        44        21        46        13        50
 
+OPTIONS
+=======
+
+.. include:: common_timerlat_options.txt
+
+.. include:: common_hist_options.txt
+
+.. include:: common_options.txt
+
+.. include:: common_timerlat_aa.txt
+
 SEE ALSO
 ========
 **rtla-timerlat**\(1), **rtla-timerlat-top**\(1)
diff --git a/Documentation/tools/rtla/rtla-timerlat-top.rst b/Documentation/tools/rtla/rtla-timerlat-top.rst
index 6d20ee6a6261f..d7a330b213d08 100644
--- a/Documentation/tools/rtla/rtla-timerlat-top.rst
+++ b/Documentation/tools/rtla/rtla-timerlat-top.rst
@@ -23,24 +23,6 @@ seen with the option **-T**.
 
 .. include:: common_timerlat_description.txt
 
-OPTIONS
-=======
-
-.. include:: common_timerlat_options.txt
-
-.. include:: common_top_options.txt
-
-.. include:: common_options.txt
-
-.. include:: common_timerlat_aa.txt
-
-**--aa-only** *us*
-
-        Set stop tracing conditions and run without collecting and displaying statistics.
-        Print the auto-analysis if the system hits the stop tracing condition. This option
-        is useful to reduce rtla timerlat CPU, enabling the debug without the overhead of
-        collecting the statistics.
-
 EXAMPLE
 =======
 
@@ -123,6 +105,24 @@ threads' priority. That is generally not needed because these threads have
 priority *FIFO:95* by default, which is a common priority used by real-time
 kernel developers to analyze scheduling delays.
 
+OPTIONS
+=======
+
+.. include:: common_timerlat_options.txt
+
+.. include:: common_top_options.txt
+
+.. include:: common_options.txt
+
+.. include:: common_timerlat_aa.txt
+
+**--aa-only** *us*
+
+        Set stop tracing conditions and run without collecting and displaying statistics.
+        Print the auto-analysis if the system hits the stop tracing condition. This option
+        is useful to reduce rtla timerlat CPU, enabling the debug without the overhead of
+        collecting the statistics.
+
 SEE ALSO
 --------
 **rtla-timerlat**\(1), **rtla-timerlat-hist**\(1)
-- 
2.56.1

