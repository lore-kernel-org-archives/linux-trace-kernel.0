Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914982;
	b=ARUQVeHIXU0b1q7OC5yDtIYTJvk3UyEVj3TI5LE/iVSUqJp8uUWgwqTZT3YGqx2/SNet
	 zcqNnNbDd9eodeC2ICGm/kLan3Ai9jsrpyDR6XjuxuqgEsk2xuuBCXsODwmVm40cx6WSU
	 5rTUK4WJeP8SQQ4fs1h4NMWuX9x/Pyn4AS13KKNz1QernzR+LgBsmfCeNZbT9tzS4Kx3G
	 HQNM/0FXVxUxze1xd5ADp/W/zynqorSkgIGB+yzKcK1EivnhMhcCnO0wYXUdZaO21uioD
	 Y6FjKw0WbmT5D3XhZr8H9v1vE/1X3OeJ8UoEm/lbAzvE7Z63DdtFD8lKiZ0QOtLtFfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lIPsNoGBrOavKaGIxrMNUGmbC+xL+3k7nfbRJeMiKzo=;
	b=Z9a7BXw2j9HGL80XjmacdxEIBhLFMs5pLdal9lkzIbG98zBXxavLjxgQ/np30/VVcBAw
	 eaBZtwDKsp/n7ZGQ92cxVN+BLpAAf+XpMCpNUOjW9nEL8moKdgfg4IKpegmP3MSZ9ZUCf
	 DFMfGhau8Y+wojV9UZTWYJuVSkzYTY7MX8SYTkGKmdqbg4E8Bvz8gUN30plz7OqyL/coU
	 MXo/fepsbsGSH3k6zLRgdkYWMI6ljjabJgIFVAXxX6VrF+h59ZjUxDwS9dOtPk15E1X9H
	 0tUA1Z69yw5KVx6UKwo7BSXUStgJZP50n4jG7TsVQvwIIyrztMQ1pYVezBENaXHx+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf5HmSth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCCE606A31A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf5HmSth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07CE1F00936;
	Thu, 10 Dec 2026 15:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914982;
	bh=lIPsNoGBrOavKaGIxrMNUGmbC+xL+3k7nfbRJeMiKzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bf5HmSthkA+yb4tAPDLEUGkBHA3j4UuLyL+q6/q4reSn/BQvLvCnBY8SNqIx1OukG
	 6WDauW4wwH4/6GB5hiDTNA/5b3/ACMyek8uJHUX0POX9FUk2F0xoQFUSuDnpJjkLhe
	 LmapoP1kQRFDtwxD5XfFPKmmcPfhDv72M0bDJS65XOHNfrIVUTlySgoycMD72nftNs
	 wobkB11aoCMbHL06vcnHDwcaUmLfQtZTkyZWHj3/wa2pjRyR+FNhJ6J/zPdwnUwtUs
	 icopFGdWS15h6u2+nh5sdE+/1SPZQ4FhzpRMeEFvyc2n5qNa9sIQ0ktGyKewAxf5Dt
	 PQcvoygmvhhcw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
Date: Fri, 11 Dec 2026 00:02:59 +0900
Message-ID: <undine-1796914979726103813-1e1edf089d345eb7@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-259149@kernel.org>
References: <20261209133028.65491-1-mhiramat@kernel.org> <20261209133028.65491-3-mhiramat@kernel.org> <sashiko-outbox-259149@kernel.org>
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

On Wed, 09 Dec 2026 16:11:24 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Can this disarm a trampoline kprobe when kprobes_all_disarmed is set?
>
> Guarding kprobes_all_disarmed with !arch_trampoline_kprobe(&op->kp) in both
> do_unoptimize_kprobes() and unoptimize_kprobe() should prevent this.

Good catch! On PowerPC, arch_rethook_trampoline is jump-optimized and
must never be disarmed by kprobes_all_disarmed. I will guard
kprobes_all_disarmed with !arch_trampoline_kprobe(&op->kp) in both
do_unoptimize_kprobes() and unoptimize_kprobe() in v3.

> [Severity: Medium]
> What happens if the disabled probe p also has a post_handler?
>
> During that window, CPUs taking the live jump run p->pre_handler() without
> invoking p->post_handler().  Since a post_handler probe cannot reuse the
> jump on enable_kprobe(), should this forcibly unoptimize and disarm ap and
> move it to cooling_list when p->post_handler is set?

Yes, good catch. A probe with post_handler cannot reuse the jump on
enable_kprobe(), so returning early when kprobe_disabled(p) &&
p->post_handler leaves a window where pre_handler runs without
post_handler. I will update reuse_unused_kprobe() to only take the
early return when !p->post_handler (and forcibly unoptimize/disarm and
cool ap when p->post_handler is set) in v3.

Thanks!


