Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404343;
	b=f32cgYA8gJeWuH1kKg2LWXZRdt7zZ58my7Qkd3W4NBHVEilgVxPuJj2lDBtJGSNdsJ2X
	 Ape5zmBUNzb1TzR6bB20oK/nPzel5VRI9e2UywR9v2mdNr7vkJRz1XOxr+IFole7XFAhJ
	 ha874UIVIOE3xzPYelGqftfXFScJWlAJGZ9qHE16WxA/myvO00dwtSbz3EstaZEpJBE8l
	 GqBZ2odU1fPCmGUzXdxr4p1HFAGnpqVvC1ChRGkXBZ6Wx9zZfZYNQMDUr7D4k5H508AgZ
	 e7yXX1az4O6HZdoApUG2P1r31dYkUQCaMlSILeQYHU7junzjYM5WdSGnwKo1ylHeQCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404343;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=XUQl83Wql/CE7slM3FLEndWA3tkHasJbgmCzc+1lbM8=;
	b=FeV+9JCB7r+aEsFh9KBv1I0oC1Rp7uCaxi9Mqif3Gr5NTXFSRPiEwbqSWPTiU9ra7vLz
	 lUB8h0fNJvx9Ycn/1A4b5K9lMvBuK4gsgGDomvWo2We0zhICyqehq6N7dhl+ctJMQDsON
	 ptdPyeSgrzWgqvji6svxbdo9byjVmrdCRj07q4IUKItnlJ+5kOG4ttyPOFDXgU7Cs4iu/
	 Cvd441FKp6Xq3ESc/App2yi6iEOUqfi0RQTdh/Vp4t4g3vffDR2Dd6n73vmn45JY46SZ4
	 ZZzlrp92DYxj2bRVIC+6ZyI37+uNSRZIL6FigucJP1nojTl4vLqXOKSdgLs0BvHKM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SbquNlD2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9DB606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC9DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SbquNlD2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797404341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XUQl83Wql/CE7slM3FLEndWA3tkHasJbgmCzc+1lbM8=;
	b=SbquNlD2AQQdb5dEtU97et1f+cyKAQU34O47ZgsqExzwTt2KANLppdL9DukGnObWxDn+Xe
	D36dOQlEG3uCGcEfHxhraSK/tTZPS/7t4KCsf+SGXETn/5NlvL6b3AL3A38XR+ocs8hlA7
	V1pouTyICJNt/77Qm5YyZ1iwEAYORuY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-618-Nut-3UB-M7uUeji_Aef4Ew-1; Wed,
 16 Dec 2026 06:58:59 +0000
X-MC-Unique: Nut-3UB-M7uUeji_Aef4Ew-1
X-Mimecast-MFC-AGG-ID: Nut-3UB-M7uUeji_Aef4Ew_1797404338
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3ED9A195608A;
	Wed, 16 Dec 2026 06:58:58 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1EBE358E;
	Wed, 16 Dec 2026 06:58:55 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Costa Shulyupin <costa.shul@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>
Subject: [PATCH v2 2/2] rtla/tests: Fix ldflags for unit tests
Date: Wed, 16 Dec 2026 07:58:12 +0100
Message-ID: <20261216065809.74085-6-gmonaco@redhat.com>
In-Reply-To: <20261216065809.74085-4-gmonaco@redhat.com>
References: <20261216065809.74085-4-gmonaco@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: 2gK0W27QtahiwB0xzB3WvBp2jBXKlxQz-ijp9s6iQa8_1797404338
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The unit tests use libcheck and hardcode the -lcheck flag, this however
doesn't work on Debian derivatives.

Set the appropriate flags with PKG_CONFIG appending them to the target
only.

Reported-by: Steven Rostedt <rostedt@goodmis.org>
Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
Tested-by: Steven Rostedt <rostedt@goodmis.org>
Fixes: 3a4080e5e426 ("tools/rtla: Add unit tests for utils.c")
Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 tools/tracing/rtla/tests/unit/Makefile.unit | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tools/tracing/rtla/tests/unit/Makefile.unit b/tools/tracing/rtla/tests/unit/Makefile.unit
index 839abda64b76..26d7df1254a3 100644
--- a/tools/tracing/rtla/tests/unit/Makefile.unit
+++ b/tools/tracing/rtla/tests/unit/Makefile.unit
@@ -3,8 +3,11 @@
 UNIT_TESTS := $(OUTPUT)unit_tests
 UNIT_TESTS_IN := $(UNIT_TESTS)-in.o
 
+$(UNIT_TESTS): EXTLIBS += $(shell $(PKG_CONFIG) --libs check)
+$(UNIT_TESTS_IN): CFLAGS += $(shell $(PKG_CONFIG) --cflags check)
+
 $(UNIT_TESTS): $(UNIT_TESTS_IN) $(RTLA_IN) $(LIBSUBCMD) $(LIB_STRING) $(LIB_STR_ERROR_R)
-	$(QUIET_LINK)$(CC) $(LDFLAGS) -o $@ $^ $(EXTLIBS) -lcheck
+	$(QUIET_LINK)$(CC) $(LDFLAGS) -o $@ $^ $(EXTLIBS)
 
 $(UNIT_TESTS_IN): fixdep $(LIBSUBCMD_INCLUDES)
 	make $(build)=unit_tests
-- 
2.56.1

