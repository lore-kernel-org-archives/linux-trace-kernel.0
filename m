Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576919;
	b=alqNT9PSZ1Ng4K8OW6G6pKRt93Qlx1cAhDC7Qvpx+YM5EFDcxxBK06cL0wCj5OlnvL51
	 NpNzbsWvKkK/PcnmiM4jYEAP7W6ehksMPDE1p5ZcP+Ozq8yRkaZLswoYpEevIsyOMSVNs
	 6LGZR+EW8i71YjF0/VwcMN9diqnKpTUumQz3cCmvYyUBtT77Zget5O3St/eBZ+GWaDK5v
	 wA3JTmfD/3MpW/C7Z0qTqILEAdLIhGNP67Ao039NARv4I65vcDC3uLIwBUUaCtngtbeMD
	 1KYZLjEZnIJmDuvOgwj81M6qXHYawhNQEoHKSLtXS4eikTQw2+SC8f9kJczAzutzUYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3evPhBdhv1xYp1p0XrRSrOJiFm3kc6xBk1RvLwPm4Zo=;
	b=J9bXCpKPu/srOIc7DjwsUU3/CNPBhapA32aXe+JVX8e6s6nyyvOqmSNCs/Eg1uu4dQSd
	 bWv3D1h0YP+t2B31Bwx0Px9dhCTzeDep6z1MyzhqshrsxpRMIdGhS1+NH1+43E5vFc2V8
	 wWpph0WbyVDvsci5+Tak07x2cBtkLQ8cK+phDwf2QS02bApnWuf6WfnTOKdeue0eb7EGW
	 Yuv2QoyQ4+FhjtYTv+pLym/kNMcnqlkiDWxDpi4B6zfhRCNIP5EdM6BYuMagKboAfm43R
	 cad3A6j++KihTJal6gW/vA7A3B+fI3Aw6lSXG9gccX9K2yOHANk6BjqFOpF1XFl4I9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ou/OxETE";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D589606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D589606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ou/OxETE
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1974636c88.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576918; x=1798181718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3evPhBdhv1xYp1p0XrRSrOJiFm3kc6xBk1RvLwPm4Zo=;
        b=ou/OxETEZqsfkV2hZbygMyM+VLodJxJ0CiufGaIlrzcDtFgSd/6RQwQBoFj53k9wm7
         ALWEpRQPyN4ZXlSe+j9pIe16FCBo79aLzb8MhUKUGZlIF+AHwav8zRzYYLAKPayHisYj
         NCxfoOmoHNL6FP/qLdAwQ7+AWkC5dd4xa0A1AcUmi+IHVjbrqsUAdgL9rNffxrWhu1+8
         sz+cwjHT0iFqMmh57PSTJiTnGbML3NNBi/WOd3Z5Rw400/CIyb7Uc51mHnRXQ/F1bAeV
         u1FBrQdArjilxYkByThaVyKrIRppjszKBNw4XlwuVRquP9quInO7u406hogXdXjupjl5
         25kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576918; x=1798181718;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3evPhBdhv1xYp1p0XrRSrOJiFm3kc6xBk1RvLwPm4Zo=;
        b=b4plxi6ykiThyOP1/Qdx05QZsBCG+gS8FuZn9czAAzD/PMaZFj+XQn3R2xhnfP8zyz
         sdQ6rVVpUUpLysWbJJOWt2jsjfM2ZNFIr13QK5xpu6/gpyb6lyGBzcZePa8lvgXTezeE
         tFrsV5Hh2V3gVIHAMpx8uhEi2lw+/+Wkp3Y8LFQMJ0L6Q647dq+24dyPgCEfzy7wUXjJ
         /YFomkFemEg5WbqKYdA5e0du84e0tSN7wAaZ0VSszxqzQXLZbve3QP6MeayymIS44Rvr
         xoj0lgIT69OEW1Sn9FRfagsAi2uQDhmL+MIyN9sBmLSnUa8OVuVjWHbH9jFAw4DHVOr+
         mtqQ==
X-Forwarded-Encrypted: i=1; AL+hErFW80D0fPjpaXM2hpw4g4dFKm42Nrk9qFxDOtZamgkbGZibqXVblNEY14xuamcZJoeMIG06LYhPTCyxcmiCoQOgbDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr4EcJS0XzfTuLPqBDTMYYJHWJteLdlfM+sVIg5C3sg7mRGywg
	Q+GF8IOb6DGX4o2U/QPZjA+uvRkREk+N+UBR3labdbv18FqYCLWTorio
X-Gm-Gg: AZFdTZc5sXreC1P+Cu3SrIAJ0p4CFpJflylFe8qvpb8YAFaJHzhChvU49scgtw2rj92
	5ndxQNqXtY5CHSD12HnkMh5p3/Il6CnkIkFef/lN+JXZL6uRdKZxDngQ4frNZGumyoQLK8V8pwZ
	lmIGX9U3jy7Co7WjIKVS1hNqqm8uuuvz+fJrhMghzgevc5DxbrFRscCX6KX1gRJY+zm8DSR97kQ
	/X+b91rg7mZt6yjVYGgUBLrX+JaFmmNmNzDZVzW8VNDCEX5CR6AR/qApH6Ff2IuuEkyi6oYD9wz
	VDmX6JUCaSvuGQMIZir0ugUfNLL/3/ELLSgZE8bY+Z+FCUwGhz/QBRZjuzQlqISeq0v/J+7I3sa
	T7gGQ0M/XAjKUiTUOGR26vr8VKs3dX3PXXcFqHa4jQzfzyrZp6OaDFs3Uph2BQy3SXFNbl7Wht5
	p2Pkq1BDYM9CaIp4qQXmPE7c+/yPYTzdhFDB+VFKplvzKN+WhXsofbEKD/VzZEube9IW45wwHXH
	mTikCDL81Ytw2+SASJ15t9RwVxX4RsHknNmCQUfFV9UenY6beG6z4UuWf+Vk4g67rddRwhYi0ZI
	ZUDyUyC3FVhvnRV1oa6Cjd+OBZbyX6MX4yqYRaGceqiqx0rB4BkRHGqI7Gc19i9vqrjeq6V2Y/4
	M/pGkMZqW/j3EtVrs/xv0HnTRhNZYOBlHbz79wvB+wAeBDEutA5k=
X-Received: by 2002:a05:701a:cc88:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1bc09e49fbemr3818829c88.31.1797576918478;
        Thu, 17 Dec 2026 22:55:18 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22607829c88.12.2026.12.17.22.55.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:55:18 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com
Subject: [PATCH] rxrpc: Remove unused drop_ack tracepoint
Date: Fri, 18 Dec 2026 12:24:51 +0530
Message-ID: <20261218065451.5821-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Commit 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the
call and local processor work") removed the only caller of
trace_rxrpc_drop_ack(), but left the event definition behind.

Remove the unused event.

With the tested x86-64 configuration and CONFIG_AF_RXRPC=m, the
change reduces rxrpc.o by 4310 bytes: 2302 bytes in text and 2008
bytes in data.

Fixes: 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the call and local processor work")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 include/trace/events/rxrpc.h | 29 -----------------------------
 1 file changed, 29 deletions(-)

diff --git a/include/trace/events/rxrpc.h b/include/trace/events/rxrpc.h
index 56dc9b614071..ec145da21ca8 100644
--- a/include/trace/events/rxrpc.h
+++ b/include/trace/events/rxrpc.h
@@ -1837,35 +1837,6 @@ TRACE_EVENT(rxrpc_send_ack,
 		      __entry->serial)
 	    );
 
-TRACE_EVENT(rxrpc_drop_ack,
-	    TP_PROTO(struct rxrpc_call *call, enum rxrpc_propose_ack_trace why,
-		     u8 ack_reason, rxrpc_serial_t serial, bool nobuf),
-
-	    TP_ARGS(call, why, ack_reason, serial, nobuf),
-
-	    TP_STRUCT__entry(
-		    __field(unsigned int,			call)
-		    __field(enum rxrpc_propose_ack_trace,	why)
-		    __field(rxrpc_serial_t,			serial)
-		    __field(u8,					ack_reason)
-		    __field(bool,				nobuf)
-			     ),
-
-	    TP_fast_assign(
-		    __entry->call	= call->debug_id;
-		    __entry->why	= why;
-		    __entry->serial	= serial;
-		    __entry->ack_reason	= ack_reason;
-		    __entry->nobuf	= nobuf;
-			   ),
-
-	    TP_printk("c=%08x %s %s r=%08x nbf=%u",
-		      __entry->call,
-		      __print_symbolic(__entry->why, rxrpc_propose_ack_traces),
-		      __print_symbolic(__entry->ack_reason, rxrpc_ack_names),
-		      __entry->serial, __entry->nobuf)
-	    );
-
 TRACE_EVENT(rxrpc_retransmit,
 	    TP_PROTO(struct rxrpc_call *call,
 		     struct rxrpc_send_data_req *req,
-- 
2.47.3

