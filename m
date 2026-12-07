Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655597;
	b=J7pQAeelMCWxBGQ5bLJemvgfpnTKPg4gVIpLAIFkKGIv9U82hTZn0ow1FssED+QFcqcw
	 q7vruZ77PjH1aX0oV/OiIo6tVAx1J7rxRmCtORJL6+z9vYifpAxJbe9BNI2ZeQv5rAfCD
	 +GgVHSdWXWQti9AG58fow/eKL7Dy2I3bfpnZ2zA8tfslR5rysS5qRYlJuPRQP5szZdGCC
	 nEvTZBgX1zODzBy//RrS9Myv6accqxlB1Admk0yVBD9fbv82ZRVhHn+7mpo01NWo+F9nH
	 Ckicpy10Ea1rtVnYL0cow79jTm0/+fVR7MzqZqyD5P5Q7q6ZTym/qtgn3L2emll53kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655597;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=/zVUw8PAtWzksPyod4CioT1v5JVvrsQc34FlNM5yXHs=;
	b=KMLjSe+BiQvLVbhzTUk/6q84WUE7O2D7gxeBd0MekqDK0vg3GksJtN8mBMoxb0tf5IaV
	 25qAmOIPH9VRC3FNRU8mefIoTylCwwvdNju2lGS0zWQfYBhMRulLWVJ//vtuIj3mUyppL
	 Y0AGhPe8KPdV8HJMObaxID0zGe056yhjouqkkEfE60uZlvNn8BUYfZ/1n/JaEhI86OzIB
	 b5VEsuEZ4pSXVmqcD6gcEcVdIlEjrI8sGoEyt1+Ahv31zpCp9S7m+hEsGmQx5uPGv9vDV
	 98fMQEkMkjF42jdcv5pkoum1LEa1Pv9mwvmV+d3/d37e4RpAPtGR7XLu960mgMbSwxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IZWx8zRz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DD4606A690
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20DD4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IZWx8zRz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796655597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/zVUw8PAtWzksPyod4CioT1v5JVvrsQc34FlNM5yXHs=;
	b=IZWx8zRzceIqYZhJzMX8Vg1cLz9rBFOMI7Ho/prXSF91pg+HOJyMzLFf9EbX+94j1zhPv/
	FBoB3k/3V2z+eJ95VDFCZkBDgs4ZLJiVcJBtjxCOGnYuy4FOaVeWYqvPR9g1U7vWjTPH8E
	TDWY7+QE8x+DyzXahoSfbrkzYYS1+Gw=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-332-96bWvm3KPI2YxWxRZ_VVHA-1; Mon,
 7 Dec 2026 14:59:51 +0000
X-MC-Unique: 96bWvm3KPI2YxWxRZ_VVHA-1
X-Mimecast-MFC-AGG-ID: 96bWvm3KPI2YxWxRZ_VVHA_1796655590
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8274F18053A5;
	Mon,  7 Dec 2026 14:59:50 +0000 (UTC)
Received: from tglozar-thinkpadt14gen5.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 483E61955D9B;
	Mon,  7 Dec 2026 14:59:48 +0000 (UTC)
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
Subject: [PATCH 3/3] rtla/tests: Test reset of osnoise stop tracing options
Date: Mon,  7 Dec 2026 15:58:53 +0100
Message-ID: <20261207145853.727801-3-tglozar@redhat.com>
In-Reply-To: <20261207145853.727801-1-tglozar@redhat.com>
References: <20261207145853.727801-1-tglozar@redhat.com>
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
X-Mimecast-MFC-PROC-ID: n4QXbjlpys55jmGLvK5X1Nd23SLiKl2I4idkiO2soR8_1796655590
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Add tests for both osnoise and timerlat tools that pre-set osnoise
options stop_tracing_us / stop_tracing_total_us and check whether rtla
without -s/-S/-i/-T/-a option correctly resets the option before
starting tracing.

If tracing is stopped even though stop tracing was not requested due to
a race between setting the stop tracing options to zero and starting
tracing, rtla will show "... hit stop tracing", failing the non-match
check of the test cases.

Note that this failure mode can never happen with timerlat in BPF mode,
as it relies on the BPF program to signal stop tracing and is unaffected
by the tracer stopping tracing on threshold.

Signed-off-by: Tomas Glozar <tglozar@redhat.com>
---
 tools/tracing/rtla/tests/osnoise.t  | 4 ++++
 tools/tracing/rtla/tests/timerlat.t | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index ae920b893bf35..c1d2e41b29ebb 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -59,6 +59,10 @@ check_with_osnoise_options "apply default stop_tracing_us" \
 check_with_osnoise_options "apply default stop_tracing_total_us" \
 	"osnoise top -q -s 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/stop_tracing_total_us\"" \
 	2 "^osnoise/stop_tracing_total_us=0$" "" osnoise/stop_tracing_total_us=999999
+check_with_osnoise_options "reset stop_tracing_us" \
+	"osnoise top -p 100 -r 100 -q -d 2s" 0 "" "osnoise hit stop tracing" osnoise/stop_tracing_us=1
+check_with_osnoise_options "reset stop_tracing_total_us" \
+	"osnoise top -p 100 -r 100 -q -d 2s" 0 "" "osnoise hit stop tracing" osnoise/stop_tracing_total_us=1
 
 # Non-default tracer option tests: verify CLI options correctly set tracefs values
 check_top_q_hist "verify -p sets period_us" \
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index d81f1bed85069..f5ecacf9d1eb5 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -69,6 +69,10 @@ check_with_osnoise_options "apply default stop_tracing_us" \
 check_with_osnoise_options "apply default stop_tracing_total_us" \
 	"timerlat top -q -i 1 --on-threshold shell,command=\"$testdir/scripts/check-tracefs-value.sh osnoise/stop_tracing_total_us\"" \
 	2 "^osnoise/stop_tracing_total_us=0$" "" osnoise/stop_tracing_total_us=999999
+check_with_osnoise_options "reset stop_tracing_us" \
+	"timerlat top -q -d 5s" 0 "" "timerlat hit stop tracing" osnoise/stop_tracing_us=1
+check_with_osnoise_options "reset stop_tracing_total_us" \
+	"timerlat top -q -d 5s" 0 "" "timerlat hit stop tracing" osnoise/stop_tracing_total_us=1
 
 # Non-default tracer option tests: verify CLI options correctly set tracefs values
 check_top_q_hist "verify -p sets timerlat_period_us" \
-- 
2.56.1

