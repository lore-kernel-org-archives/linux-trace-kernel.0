Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349077;
	b=qnu3vYYb1gFsCXxYHvf4iUyZLHJEfcqTwYkSTczIHTx4CVbggTI9RB6o5eagt9G2att1
	 d5FOMgPLONXeN0MlBcIHYqijv6ssCEp6wP+H588vmDcpSp4Be9t5Omrtsqk1qiSLQQovm
	 8pM/fNhWwZN4lMVfUmekHtcSBD7ajF70iArnYqKMqmTlfVVgsmiIuvgQmxbFO6/B0Qju9
	 kuDK1WzaJsmaVlPjnE1Be7KNEg6DkyRE884pWZC9rLmdYsnU5OOTXABMvGGQbUzHzGjVY
	 soxCSoqHDw+SGnoBIntZ3HRwrAsfK6lDIIwejgdp3WVU2HiZozyIs716e1SxRp3HIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349077;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=rr452V8aI0P7uRpgno85ptmiQpj/k6IadJ5SqaunxYA=;
	b=pTAmqLL0jxr68O6iHyQH8V+wwD5breOLY71XHpbaHR4cjLeU/nTussHp50RcX3iuAsVD
	 CLr/29tH/YRRwTypVqzLb19rfJrUXwjs9Ov5qYNc11iqyDMF739jOLXaUY7AaDjTmOr//
	 /m1c3BRJdgRmu2S4ymdnZleotXtBm/YGKWHFC6Eq8Dd4ZjsrPBWVHfh22LRHPo1NmTa6q
	 iwyo7G4dPP4yjR07tpVPU84KMayY7XKOsC7vlx2HMSB/UCzv0ovdYCHT91WQLf1Nv0Q2D
	 x77qK2CoNjCrl2QBisOknI71AhSZ4ZBr0mNY35JUmNx0CGy1thnwVDcEq17V/LnA2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AbeH78IL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C5F606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AbeH78IL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797349075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=rr452V8aI0P7uRpgno85ptmiQpj/k6IadJ5SqaunxYA=;
	b=AbeH78ILqGoj1Xp5/a7z1wv4akDRvK7TMz7ORIPUhev73ePmFpdj0jBDrxpTljRLQPTi6D
	MicIs5ioRvNjNpiXZ4To0qtH1i3oHw8nG4l1TTNPMVfuIILF+x6WsFI656iD510zrzJ9Mi
	7f96DdYtzJ+pD7Ydlntd4LvdwRjo6OA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-383-2sITFzpkN-OvxY1diklF0g-1; Tue,
 15 Dec 2026 15:37:53 +0000
X-MC-Unique: 2sITFzpkN-OvxY1diklF0g-1
X-Mimecast-MFC-AGG-ID: 2sITFzpkN-OvxY1diklF0g_1797349072
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7630019560B6;
	Tue, 15 Dec 2026 15:37:52 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A9B1018004F5;
	Tue, 15 Dec 2026 15:37:50 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Tomas Glozar <tglozar@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 0/2] tests/rtla: Fix unit tests build on Debian derivatives
Date: Tue, 15 Dec 2026 16:37:46 +0100
Message-ID: <20261215153748.520313-1-gmonaco@redhat.com>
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
X-Mimecast-MFC-PROC-ID: K5fjzY3qUWa6RSh4jj5ueh2jz1p_PsBCR8DZqCCC1Go_1797349072
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Steve reported that rtla unit tests don't build on Debian although check
is installed, this is because the build system assumes -lcheck is enough
to build, which oddly isn't on Debian.

To: Tomas Glozar <tglozar@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-trace-kernel@vger.kernel.org

Gabriele Monaco (2):
  tools/build: Fix ldflags check for libcheck
  rtla/tests: Fix ldflags for unit tests

 tools/build/Makefile.feature                |  2 --
 tools/build/feature/Makefile                |  2 +-
 tools/tracing/rtla/Makefile.config          | 11 ++++++++---
 tools/tracing/rtla/tests/unit/Makefile.unit |  2 +-
 4 files changed, 10 insertions(+), 7 deletions(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

