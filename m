Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349084;
	b=J1weHqwQYwrN7YokR4OsriZKTNDRfsGbpGnIpsUPKRo0cCe3dhgN/c8GOa6XM4ZDs5XC
	 Lvxxz8WvYbpvzO0a884Fp4PIYnA4AVf0epYUNHTiuIuHdOXN08ailG7cVPOJpHGBfVP0U
	 DHoxmDfyOCSDLwXcj+KdEsZUHfPG5xaEprYB6Ad2nGX1FaBCewC4GPmlisiyimi88Zu2Z
	 meTh0GwOub8use2aOv2bWCDnRpE6QFQSo9sk/wBsUSQ5RadmCu5MHUDXMWck3waG2kZ4c
	 Yj9Ml5904O8WTYzsw1VyreV6TOx50wXoV/A0+kjnUpkw38pj857HxflxET6rCndgniw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349084;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=eDxPAf3IkCUUthWZilSgBo27yKfA+CiEfHQIWE0LELo=;
	b=BusTg7UgIztcLiOawXTC8tp2/jZHNz4T/qUfpACxkAgcdDuNMDbby+JJoeYJ0zdy2d9c
	 e8xiJsbA5Fdq89JtF8vqwJsTfeXX9/0nafMvhcWH5sqfQabge3pHs9uDcuNstBWOr5vkw
	 tP0xnQJFOb8bPix7Q9lXoSirRswU924d3tmW88rppPQvYuMNvkfn2S4lhaIB3D+gIb4jC
	 Z8ZSn9EJXv7FBe+vhYHnMBDrimjwC/Ag6uFbXbSV99pv+rZ+FUR/jbO+9pz6HDlfiU6yd
	 K+a/Pa4PWHeuBaSVuakMZnwrp7TcP+Reo2ooZ6TEfrR+sGqeanN5/1IcRN7+J/kxVGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BlQUlgGk;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28133606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28133606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BlQUlgGk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797349083;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eDxPAf3IkCUUthWZilSgBo27yKfA+CiEfHQIWE0LELo=;
	b=BlQUlgGkcKAlWRIonkJntvV7jdz6xuxvihmIesi+4DKkFfPo4VajWZg7S2Kkfu6k8jsqYi
	pNJWmJ2lvkUr8bJWH+NH34MhMedk4MVXJslIKMWFrOixZx5D9XowGvLthaOdsPNn3UiDL+
	tJcB0rT7IyWZyuFjsHrqZFYMCyG4MMA=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-281-yxHTAxm3Of-kWDPreMbTTQ-1; Tue,
 15 Dec 2026 15:37:58 +0000
X-MC-Unique: yxHTAxm3Of-kWDPreMbTTQ-1
X-Mimecast-MFC-AGG-ID: yxHTAxm3Of-kWDPreMbTTQ_1797349078
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E91B21956041;
	Tue, 15 Dec 2026 15:37:57 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 28BA7180034F;
	Tue, 15 Dec 2026 15:37:55 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>
Subject: [PATCH 2/2] rtla/tests: Fix ldflags for unit tests
Date: Tue, 15 Dec 2026 16:37:48 +0100
Message-ID: <20261215153748.520313-3-gmonaco@redhat.com>
In-Reply-To: <20261215153748.520313-1-gmonaco@redhat.com>
References: <20261215153748.520313-1-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: M-oO9bOWO3LBJYeyWzho34_uBmVYb_0fbSuwPgCWO_c_1797349078
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

The unit tests use libcheck and hardcode the -lcheck flag, this however
doesn't work on Debian derivatives.

Set the appropriate ldflags with PKG_CONFIG like it's done for
libtraceevent and libtracefs. Adapt lib_setup to allow libraries not
starting with lib.

Reported-by: Steven Rostedt <rostedt@goodmis.org>
Closes: https://lore.kernel.org/lkml/20261211102346.6101d5ae@gandalf.local.home
Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 tools/tracing/rtla/Makefile.config          | 11 ++++++++---
 tools/tracing/rtla/tests/unit/Makefile.unit |  2 +-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/tools/tracing/rtla/Makefile.config b/tools/tracing/rtla/Makefile.config
index 0bdd258b76de..9bb8ccebeea7 100644
--- a/tools/tracing/rtla/Makefile.config
+++ b/tools/tracing/rtla/Makefile.config
@@ -13,10 +13,14 @@ ifndef ($(NO_LIBTRACEEVENT),1)
   endif
 endif
 
+define _lib_setup
+  $(eval LIB_INCLUDES += $(shell sh -c "$(PKG_CONFIG) --cflags $(1)"))
+  $(eval LDFLAGS += $(shell sh -c "$(PKG_CONFIG) --libs-only-L $(1)"))
+  $(eval EXTLIBS += $(shell sh -c "$(PKG_CONFIG) --libs-only-l $(1)"))
+endef
+
 define lib_setup
-  $(eval LIB_INCLUDES += $(shell sh -c "$(PKG_CONFIG) --cflags lib$(1)"))
-  $(eval LDFLAGS += $(shell sh -c "$(PKG_CONFIG) --libs-only-L lib$(1)"))
-  $(eval EXTLIBS += $(shell sh -c "$(PKG_CONFIG) --libs-only-l lib$(1)"))
+  $(call _lib_setup,lib$(1))
 endef
 
 $(call feature_check,libtraceevent)
@@ -64,6 +68,7 @@ endif
 $(call feature_check,libcheck)
 ifeq ($(feature-libcheck), 1)
   $(call detected,CONFIG_LIBCHECK)
+  $(call _lib_setup,check)
 else
   $(info libcheck is missing, building without unit tests support.)
   $(info Please install check-devel/check)
diff --git a/tools/tracing/rtla/tests/unit/Makefile.unit b/tools/tracing/rtla/tests/unit/Makefile.unit
index 839abda64b76..b5fb6f9e6984 100644
--- a/tools/tracing/rtla/tests/unit/Makefile.unit
+++ b/tools/tracing/rtla/tests/unit/Makefile.unit
@@ -4,7 +4,7 @@ UNIT_TESTS := $(OUTPUT)unit_tests
 UNIT_TESTS_IN := $(UNIT_TESTS)-in.o
 
 $(UNIT_TESTS): $(UNIT_TESTS_IN) $(RTLA_IN) $(LIBSUBCMD) $(LIB_STRING) $(LIB_STR_ERROR_R)
-	$(QUIET_LINK)$(CC) $(LDFLAGS) -o $@ $^ $(EXTLIBS) -lcheck
+	$(QUIET_LINK)$(CC) $(LDFLAGS) -o $@ $^ $(EXTLIBS)
 
 $(UNIT_TESTS_IN): fixdep $(LIBSUBCMD_INCLUDES)
 	make $(build)=unit_tests
-- 
2.56.1

