Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577405;
	b=PnKV9OJYsbsU5lrbHm0WrtA8/T0yDkLIQF8UuJtf/O6/faus7UrSxa35Iu8Wg4MrHiyE
	 hx5UhrTQg0Ok1xpa4HykR4nGE98O8hZwX943WPXcNcmf36KAoX85qKdNGdvmKaPxGoQnP
	 nZtyqrCRuh/+WA4qNKn7Jl3Fl1gRagfLOsrdrJ53u60U9PoYZSF1Jb/ZJ7c3MRXUOTJ1C
	 W12i/T7QKJChIY5BIxWJEE51Ni20i8pkyOzZQCBBGB+Cxn9Eyoznn+sc2gMbBZOVhUEPs
	 JhdjwGVPJtO4CIuHj2pNZ4chXb59PFR6LhFuBESjnCw50W1Nk1jPcmGg1Q2ILQyvhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BEusgZ89v6zVsqrzsOVFhFB8D2uViMIFdkixhxRRHDo=;
	b=kHaV31d+ujkhDTufSvbSdJu/hngJZmKaOrbzw5MA8KIpMMPLMiiIp/iaFpjRMBZgiDhn
	 AIT1He+SmhKRvmw6+g61zBsMjRJXCePMjNLb7FdduK6bvPg8URUuddhS8fokh3+lbwdOP
	 LlOs4Pktlie6nmxQYk9i0+Dc6G6FFyTKv2w0b9honrBAC9glOr9mYp8MOSC2qAw6/uIe/
	 9i9WIYQkr3xGVGgVPbgPqJCOpXIpPE6Pn6bIMGIoAmb9o8PFXOB41daH9TMZ2gkuSbk5N
	 /JqbsMixeVJYF7NXERxkcaEnni9sRW8kkcKJO6fFjhsbXkjjkf1FKJKcei3YzRLK8kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt+UNBF5;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34318606A32E
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34318606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tt+UNBF5
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1087033a91.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797577404; x=1798182204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BEusgZ89v6zVsqrzsOVFhFB8D2uViMIFdkixhxRRHDo=;
        b=Tt+UNBF5ytjlkgLWVCWWaeX7G/ayOZy76iYJV2rdXHILZAU/S33pWC4VzYiE7pwQE2
         hFjhhaHzcFchB3uLY0xh1UwWMPnChI+WHL711Rhlzuj8s8Zkppc9nvw/0PudJSPBU4mz
         ag5IWR4nSkmvZVBNcamP12T1EqhJwk28f+KXrh79TfAdWp2jD7ERW0hwOFZfzmrzh4qj
         fRpvEiw5cJ8tFpJ80ymozQ+E4VSQuRA4+OBviEw/TVRF2kacKzu4AIiZDcFe3i08HZZM
         Hh0v4QxozZF/uqGiwAGeu9i6ulAw/FeryXN6BnIJiz8mnMYK9sAhLniOfQI2UY4LQ9nn
         aVCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577404; x=1798182204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEusgZ89v6zVsqrzsOVFhFB8D2uViMIFdkixhxRRHDo=;
        b=xbR0kEmtWfae2KCvsmwK+3ejk256dZCiI+YVQQhj294uaX6A4oAAkQ4ugxjGdifxEm
         IM9p1mszTsHPPFNTb2lXPR8jagKcg/9jSAeik7XXfYJE1kYoJZHryJVdAyhPk6FWI79T
         1lcj4lA3B9OkGFwD6mwxXCI5oL0bTORleO4Y+QydSreX+YZNHagtI5NZiEqUpyFqSrEP
         dz/HesQvTByi0Uu6fDbT3/PegBtH8iqLg62PPcF29dx/uiDQvn6sCl+lTAI5AJJc2WTd
         bAj4UEUsRy/bpLJFP3lS/SL7URtutQhfXzUWSKS3C1684SwfNpR9yArgUBf/t7ZahguB
         8hxQ==
X-Forwarded-Encrypted: i=1; AL+hErHXpUmFILhUgMSJE7hBxAHrNeHc2g0bSBPzWnoHMp34uUsT9c7h4JSyJ2Ci2V8fPbWEfAo4aup+VWc8Ky9zQZcNk3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMB02mdmithQocZydijukAsuqNS3A7aj2aYEf0Bqj0u7z4wdOf
	O3ukGyKIQoGyhSjSngjtwOXK7yaqZ/M8poU9XwivufxUFAAcOMRSc9bw
X-Gm-Gg: AZFdTZeTuNbKOD4T2RlSrMf/WgV3DYbeLIrpeDnkL1hT/F77mFDYTB6THF28cTCzhNl
	bakt1m/ZERjoQw06hBLWlMJ9Yd+OPMI3Hgqj/qrUk1yjf2nrm9caogFkBp4uezC0zRP1tM5Qy7t
	GNQWIl5zxU2imb2pWCWT35FU/VZOzdpQ0jVTw/1g2pyvPC0sN5N7+DqqVXH3IaMc239bN36xzRC
	/rk7aEI4KBcu7ftmhYDbrx+zueC0bmOgLYn0mj7gpRDTWjlWDAw9Qev6ttF/EYacobcujno3/BY
	suOLMWXZvkMhGZXGtM6B7pGzd5+/DILAdQqH0d7UQ+r9k6wbsYQpVWG4naoz90HVzw5Z9woNPn3
	KOQ4hNogaps7tZHh4pvdZ0IRp4KLCGZd1H2ayT8Wv7igdZ7XfAOrhn0Lld3hXrQPcBrVLPYwSp6
	u1pC9wAGuVQBbDPZOugbLEtXtJnPG7sZnt4baz0vrjJC3iCSANaqvORQSRAqS02Mm0FiEptLHRP
	lZyj5g8B9xasiEJKy+cRS0F7+khUotcantEDD0XkCZ6x/inHemOBlkL5qhRR4S4ze/TNpoQtp7E
	R2YvpofmeoYAKTfUK3uGkRpFuDcv9AKEcZmPFSA4rpKxh0oMEu/ea+63o3MYyJfvQDEOWESlAy/
	XVJXGmFIqsvvhe0O/DAJ7VbF6Xx/To6OofS7JrBwiWAlyOGFdKw==
X-Received: by 2002:a17:90b:5246:b0:3b9:5393:1fa3 with SMTP id 98e67ed59e1d1-3b96fe68ab8mr3846890a91.6.1797577404284;
        Thu, 17 Dec 2026 23:03:24 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm19993584a91.13.2026.12.17.23.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:03:24 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-afs@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] rxrpc: Guard optional tracepoints
Date: Fri, 18 Dec 2026 12:32:53 +0530
Message-ID: <20261218070253.6272-1-sowmyatorra@gmail.com>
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

Commit 89b475abdb10 ("rxrpc: Add a tracepoint to log injected Rx
packet loss") added rxrpc_rx_lose. Guard its event definition with
CONFIG_AF_RXRPC_INJECT_LOSS and provide a no-op definition when that
option is disabled, since the call site uses IS_ENABLED().

Commit 7a7513a3081c ("rxrpc: rxgk: Implement connection rekeying")
added rxrpc_rxgk_rekey. Its caller is built only when CONFIG_RXGK is
enabled, so guard the event definition with that option.

With the tested x86-64 configuration, CONFIG_AF_RXRPC=m, and both
options disabled, size reports a reduction of 4922 bytes in rxrpc.o:
3146 bytes in text and 1776 bytes in data.

Fixes: 89b475abdb10 ("rxrpc: Add a tracepoint to log injected Rx packet loss")
Fixes: 7a7513a3081c ("rxrpc: rxgk: Implement connection rekeying")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 include/trace/events/rxrpc.h | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/include/trace/events/rxrpc.h b/include/trace/events/rxrpc.h
index ec145da21ca8..6fa24ace6898 100644
--- a/include/trace/events/rxrpc.h
+++ b/include/trace/events/rxrpc.h
@@ -1761,6 +1761,7 @@ TRACE_EVENT(rxrpc_timer_expired,
 		      __entry->call)
 	    );
 
+#ifdef CONFIG_AF_RXRPC_INJECT_LOSS
 TRACE_EVENT(rxrpc_rx_lose,
 	    TP_PROTO(struct rxrpc_skb_priv *sp),
 
@@ -1782,6 +1783,13 @@ TRACE_EVENT(rxrpc_rx_lose,
 		      __entry->hdr.type <= 15 ?
 		      __print_symbolic(__entry->hdr.type, rxrpc_pkts) : "?UNK")
 	    );
+#else
+/*
+ * Due to the use of IS_ENABLED() this is still visible when
+ * the config is disabled.
+ */
+#define trace_rxrpc_rx_lose(sp) do { } while (0)
+#endif /* CONFIG_AF_RXRPC_INJECT_LOSS */
 
 TRACE_EVENT(rxrpc_propose_ack,
 	    TP_PROTO(struct rxrpc_call *call, enum rxrpc_propose_ack_trace why,
@@ -2783,6 +2791,7 @@ TRACE_EVENT(rxrpc_rack_timer,
 		      ktime_to_us(__entry->delay))
 	    );
 
+#ifdef CONFIG_RXGK
 TRACE_EVENT(rxrpc_rxgk_rekey,
 	    TP_PROTO(struct rxrpc_connection *conn,
 		     unsigned int current_key, unsigned int requested_key),
@@ -2806,6 +2815,7 @@ TRACE_EVENT(rxrpc_rxgk_rekey,
 		      __entry->current_key,
 		      __entry->requested_key)
 	    );
+#endif /* CONFIG_RXGK */
 
 #undef EM
 #undef E_
-- 
2.47.3

