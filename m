Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720365;
	b=cDlI6NoMEkZVyESpsDWRCwts5HCmHX5A+QbTjIjbriEqTbVUswRxUj4X/I3uiLgV2aXW
	 6byf592Ij4Gn90x/kutjF2OxOjlYXnHCCvG0tndSwZwrtDJvYf855PCtH3v67/YZm1FH6
	 iVTdTw7VH8FxPSYvNLuot+/BjHQqfPnL0eFWh3onacgOFDvtP9nxg0BLoYtZXSsaF81Nw
	 YT+d6QQb70AqpmN7eB/qoBLT2Hd9sJapeoJbGWS6qpk6fhv3LgmCYcJjjbSNz0CGZBB3i
	 BMu4XqzwIt+R08z+o0iBwC96uYdDjSGcUXg2j153+kWOsosIOcBopAOVDEkEv6kdI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HgUSjz6uGg/zGuJZrdYXID+CRIO5oERIZ+k+OUNp3Zs=;
	b=uz/7Icg+8hjB2HMXLCf5zTqT3iZ5YxszT+ZnwYvkWgcFjS7cqX69CEAEbr1y536V0vHD
	 R1rLL5EtzEbxmfZCYezpWWbpFx4aceB6NTERdApwFx5GYr9SitNLFIEBCehasUsjK2Uf3
	 vChoK+GntSNQqWmLTw4sgBRlnXUAbOABudACXL0fTKq+4wYOYTRnBar2AvajBFVveVwPn
	 oghvJXqqu470vk0Xi6HeDn4KDLhgYKYYGrh5/O/H78AKxPJgqi+zj0JDN55r8wsCTSydc
	 HbEuEkhFv5Z07yQU1T9+WT8SeODAPo7hFrk0iaBGq745lkt5nPgwU/lVLtZS3qM6SwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUlo6ca6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12539606A31F;
	Thu, 31 Dec 2026 12:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUlo6ca6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6BD21F000DA;
	Thu, 31 Dec 2026 12:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720364;
	bh=HgUSjz6uGg/zGuJZrdYXID+CRIO5oERIZ+k+OUNp3Zs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NUlo6ca6i01Z5LWlsK+K24f13wE68+M828c4tjkI42fFHZu05zBNBKh8eVI6zZAOo
	 xpmDkr5MvQNTFDc4n6PtOnarFFV7UlA17fA3SRrrLC3uqMN044Mb9qvCw7xmYqqqJQ
	 Yv1A90sjTXKyJl4BORPFajqzskinazrjLQrmUSuZB0nW8lV0rpF7IIMzfSIr6cR4pD
	 1N8oPXCHFySFfa6uwdRo7WcAW6kP0RdV5noeYu8YJMzMyIXcuZy4DFFaBcbL4PDPZ6
	 tIdhEki2DRY3OjJ4r2Bo3lW8sQsGNsSVaIKVyVhe/OfSCK/3IKXwyMhyz/DD2P6k/E
	 U0gomLM4yyIIA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH v2 14/26] fprobe: Use default rhashtable hash function
Date: Thu, 31 Dec 2026 21:32:41 +0900
Message-ID: <undine-1798720361381215889-602376d20e9c7a41@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-293024@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org> <20261230150245.82233-15-mhiramat@kernel.org> <sashiko-outbox-293024@kernel.org>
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

On Wed, 30 Dec 2026 15:50:10 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Low]
> Can rhltable_lookup() now call an un-blacklisted jhash2() or
> rhashtable_jhash2() from inside fprobe_ftrace_entry() and
> fprobe_fgraph_entry()?
>
> Keeping a small seeded fprobe_node_hashfn() marked NOKPROBE_SYMBOL, or
> marking jhash2() nokprobe_inline, would keep the lookup hash path protected
> alongside fprobe_node_cmp().

Ah, indeed. OK, I will keep a seeded fprobe_node_hashfn() using
__jhash_final() and mark both fprobe_node_hashfn() and fprobe_node_cmp()
with NOKPROBE_SYMBOL(), while still dropping the redundant
fprobe_node_obj_hashfn() callback and unused table-size macros.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

