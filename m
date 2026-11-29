Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795913279;
	b=DoqNhmqmXB1dudbGvdsSowBzV4gZmjgjsJ6KZJeFC0evDAlWV4SHIozbNbxibv9q4tKU
	 U0pIgyaikk2ErakNBEPVpO2dkUO9UK+DNxC2P2EGUCp4Gxmg82RH6q5e/GPuw40hjKdqR
	 UwSWCSlqO8T5QSK+wJ0RMESVtw8HdLQI9YNf7a59DGbLsUS1xhwGroJphJHHpoFWO7QmH
	 7gXNTiEtVgb+31zvMbZ6s2TlfyZgpNeTZLBf1HLqobpVBSEudRWGwHUKPHbA4DLe8GYsc
	 5Ey5PUfNEr+ALp/ccCcshOCHKVWHoAzytJbdfHzgXZ1TIkzKLJOGR+2LVPXaKctg4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795913279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WON8xpzmnTNmLXWDuNYTQ4D7lCozbVe3Rkk9K1Tewos=;
	b=y3zv4OdAr4viOi49KcHu4GqY5MZSWFLS79VKl61GKsjAlVXDGN1jWwm27aqbiEfIEUiG
	 KpxnEFLmK5UG8CPk4iio0KwILJwsEl5o8hmFLi7WSyOKDcZREpnzn7EMmDl3jmZ36tyOq
	 CC+hGtedgcgCcpekUysOhODHS0/x92LW8ad1urXE/fvvFIFlwzmCiKgZbr7fTLW70qLrn
	 6HzCm0E4tLo6/yo90Y/ZfrB6Iv4XkshtWesq8Ey2UJpD7iox0DxAv3YW3nUCkaYB0hw0C
	 rACUTZOJr/fdpfnQUWQdnd1AvOFULU5KY3CvqgUB/NWYLEV079H6Mlgy7C6mYsijr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq3PbKzo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58AC606A31C
	for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq3PbKzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC7BD1F00896;
	Sun, 29 Nov 2026 00:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795913279;
	bh=WON8xpzmnTNmLXWDuNYTQ4D7lCozbVe3Rkk9K1Tewos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bq3PbKzo+u3WrSPVnTOsuTN7iF7j1mhWJZpS8G1keDs+CejdMzWKtLnXAed/yJ4iX
	 9L3Fo564dfVUznsmUMItGLdUT84GQDqmrwjPoZ8ut/RMp/yigjYKeT6a/avKFQody4
	 YP0MroS1PCyqLlluhDRSzVP7QK0v6KgV2joW0/AEvvoBH0YPYDlLEm8pLK3nKPYz8X
	 wFAK/4rQiE30jaULQTBoz53fdu5lS80g9w3QBYM5S+VVRR9pZspfeamF2m116OAYvf
	 6U0lcwUBvQOvg25zLWnmhsqK/87m4gWKV7wpK29UW2AY3UTBlrE0DMcVNd9MefUkcT
	 Dufg46K3XSl8g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 1/5] bootconfig: Add multi-config ID helpers and xbc_init_configs() support
Date: Sun, 29 Nov 2026 09:47:56 +0900
Message-ID: <undine-1795913276897965341-98c78d030d2083bc@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-237662@kernel.org>
References: <20261127144614.61194-1-mhiramat@kernel.org> <20261127144614.61194-2-mhiramat@kernel.org> <sashiko-outbox-237662@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Fri, 27 Nov 2026 15:02:18 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:

> [Severity: Medium]
> Can an unclosed brace in a later config be misattributed to an earlier
> config in xbc_init_configs()?
> 
> When a subsequent config reopens a key that was already defined in an
> earlier config (for example, top-level "kernel {") and omits the closing
> brace, __xbc_add_key() reuses the existing struct xbc_node from the
> earlier config without updating node->data:
> 
> lib/bootconfig.c:__xbc_add_key() {
> 	...
> 	node = find_match_node(node, data);
> 	if (node) {
> 		last_parent = node;
> 	} else {
> 	...
> }
> 
> Because xbc_node_get_data(n) still points into the earlier config's slice
> of xbc_data, xbc_parse_error() sets xbc_err_pos to an offset within that
> earlier slice.  The error-mapping loop in xbc_init_configs() then reports
> the earlier config's index in *err_idx and its offset in *epos instead of
> blaming the config that left the brace unclosed.

Oops, good catch! Yes, that should be a problem. Let's check the unclosed
brace position and config boundary (offset).

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
