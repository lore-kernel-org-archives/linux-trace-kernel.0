Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965821;
	b=jBcsNH1mrxFyPAuLKcclHiDCrr5zppzMnfDdOx6onkgIAZDe/Y6KJsMpDB0oepAypHP7
	 bxuU7XlY8aUvv53OgTc5vcGrCxwlQW5otu3lAFuBTT6vvKXWMGHeKMsX5b7n+UeROEjlH
	 X4IMjC1P9OYESo2Ym6pefETOgtjlH+IdZjiY1LWXX0q6tRCX0qt+PO98JE7ZiLGLhdi6x
	 CRcx5/UlwLAb1djS8wMMaNEi/TINKuCQHBvJneGXvKiu2WCtEKZrO6BCh47C5wzJspfF8
	 +4LszoH8p4q3yS30rWPqa827YDxOXdFeo1lvUUvohGj14Sg5Kt5O1+8veh52JIRghXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965821;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LzdMerJuR8MfaZrjdAIQCIQH2augzSL6FIoUDMd2Io4=;
	b=gErim/dv8ggzD8nmfw/u2UnxOsZKPrDWdly+Yg+/J2jsTINbutBLFh1jDr0wCxSopKd8
	 67nk2OjIIfX7DwV9QJK+yUkLpD0qvKKN16AsbLl1/IuENK6GaiVaaXP4mUwqBoWKh413c
	 HUwt/aoyAfmeEuf3U4nb8HX9AVA8LMbOFddo6jt+CqMLnBgQICS60nRbnuiqr7cEN2ytP
	 RRXhW5lMxf78T8N7CVPqrNSXbbkpBmWEL4geAYEFqbdnFvSD6/sB9llmE75CgL7Cbol+Z
	 Mv79Q1HpTG3ZMcKiHLEcQswaqVNYZwk3jShkby/G6rApVWUNK4mO3S+qWNsiI6QqInA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QhYv9AlK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E82D5606A31A;
	Tue, 22 Dec 2026 18:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QhYv9AlK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 196DC152B;
	Tue, 22 Dec 2026 10:56:56 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EA1A53F628;
	Tue, 22 Dec 2026 10:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797965818; bh=PVlvRUTwJs6SK5jCuDH6kYgBW+MPkMsTkbywscqmbII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QhYv9AlKA8niPXhkvCgEG6lyJCPaxavYBXEAYqqST+RBSqjW9WiWENGPC/pswRBa7
	 FAR+aVw2YWGmfiJ5oZZQQVx3OvC9S1x5QA6xASNqlRQNfeHUMJtA+3Ophs6pLA5qDF
	 QvxzVZZIjrP2jc3Pyl2KGJDPgsnycGMK/NdqaGcE=
Date: Tue, 22 Dec 2026 18:56:49 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>, Dave Martin <Dave.Martin@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] arm64: probes: Reset BTYPE when simulating an
 instruction
Message-ID: <ayrH3DEVrdq5HAlN@arm.com>
References: <20261215104727.74721-1-od.bjerke@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215104727.74721-1-od.bjerke@gmail.com>

On Tue, Dec 15, 2026 at 11:47:25AM +0100, Odin Bjerke wrote:
> A simulated instruction leaves PSTATE.BTYPE unchanged. If it was
> reached by an indirect branch and passes control to a guarded page at
> an instruction that isn't a landing pad, the task gets SIGILL. For
> example, a uprobe on an empty atexit() handler in a program built
> without BTI kills it in exit() if libc is built with BTI.
> 
> Reset BTYPE where the simulate_*() handlers set the PC, as
> arm64_skip_faulting_instruction() has done since commit 0537c4cd71e3
> ("arm64: BTI: Reset BTYPE when skipping emulated instructions").
> kprobes shares the handlers, but has no known trigger: with
> CONFIG_ARM64_BTI_KERNEL, every indirect branch target is a BTI or
> PACIxSP, which kprobes steps.
> 
> Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20261214184053.7427-1-od.bjerke@gmail.com/
> Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>

The patch looks fine to me, matches the Arm ARM (BTYPE becomes 0b00 for
everything simulated here other than BR and BLR).

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

(I guess if there are no other comments, Will should pick it up after
holidays)

-- 
Catalin
