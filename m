Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337749;
	b=JYwTu4FuXodoK8aq7tvycVGqW/9K6Dp+9q1aLp+I6ME15eMIaK+OuwEXd4bA48If97sv
	 TRLV5vpc17wWbNYSclj6+g7GQinmsXrrgjwUaVPXW4QuA6wU+f1EdHrPQnfORAUsF+7yP
	 7TMfaqKwJejelPiCxe4OzE3WXF5Hb8AgyPi1LXv5Q3zeK41OFTRNXbQ/8qQTUQpmBJLjx
	 TcbMwT+/1Bim81yTp3mLngDZvbg/bR2FO2dKSm6iSwxyzqtZ5JFE0GQ5L8+LBiJRvlBJ9
	 jpM4YY84PwWtIN/xPJjye0Al9WDEa4FjlqO+ruV8Q82qJUZBlEoV9B1CnpucwIkxqFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m456hhZmqiOvYDL+ZknLA3M8q9xuMQmKPDB9iofHS2g=;
	b=2gDbYs9QbVFg4MNBEjKasc4XPMP4LAbxnI1VeCz6nXOaB1Dhw8pE/OUHsvrJ95H3PXrq
	 Axq5SvWLXwx9lNjViBEti9oUv/I75oU8ltlVb3UetVgTp0Q2pwGFPvTS7zMv50/8zIg1O
	 U94XXGAM5X/tc83WGY5coXcEfbpmfJ+xqPgIEClZrg14G2mGwLsOaRNYz8NJAeh3nvWRx
	 eN4Vnvyz8CoCzpchO6TJyhmgwgl3XoOpB6aVRUSyeT5OGwtdfBavmQsVOAGSbqjqUw8bm
	 J/bMu328vYU3kR2SUftaatRVWV7tiiSVxl5Xlg2arlOK5i0c8/bfbY7grJKuAtJGf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKR0pOv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EDC606A329;
	Tue, 15 Dec 2026 12:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYKR0pOv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29211F01564;
	Tue, 15 Dec 2026 12:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337749;
	bh=m456hhZmqiOvYDL+ZknLA3M8q9xuMQmKPDB9iofHS2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JYKR0pOvWFX7cuFFbvzsNxuVLRsyh1uNYgE0rwBOzXAUFRC9nfVwnoXiQvEsbv++H
	 uMiWMPSKfdOszNUYuj77sGqwkR3OvDoGm6x01FX9Qx2sNqyBu87ggjPTF44JHFRUbj
	 S01VyNMPUCYC/cZrGHUE4qO9Lse1TkDovTRHG781kGH2BcO0oog25KSLh6JF7bV7i4
	 FNQF05HIXywp8Z3yJoTohAzHwRsBW80neu2Ydhx1SHWr55jnx7GTn9sX8L/1D+NLaq
	 4HJ1/eIqNrFKJoYguz8E0hQhJYWDhYGQlKVRXuoj4DRXYSFTFN18TKs8RmV53QR+R5
	 Xku0CL2eq5NHg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: NicoleBarnes6102@outlook.com
Cc: "rostedt@goodmis.org" <rostedt@goodmis.org>, "mathieu.desnoyers@efficios.com" <mathieu.desnoyers@efficios.com>, "mason@kernel.org" <mason@kernel.org>, "linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] tracing: fprobe: Skip coming modules in filter_match_callback()
Date: Tue, 15 Dec 2026 21:29:05 +0900
Message-ID: <undine-1797337745640778561-bc6bca8bdba31516@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <DM5PR20MB2134B8AEEE45985FB0CF8FB9D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134B8AEEE45985FB0CF8FB9D2512@DM5PR20MB2134.namprd20.prod.outlook.com>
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

On Sun, 13 Dec 2026 04:47:53 +0000
luna lite <nicolebarnes6102@outlook.com> wrote:

> filter_match_callback() calls try_module_get() on modules matched by
> __module_text_address(). try_module_get() only rejects MODULE_STATE_GOING,
> so it succeeds on a module in MODULE_STATE_COMING.
>
> If that module's init callback fails, do_init_module() transitions it to
> MODULE_STATE_GOING, runs synchronize_rcu() and module notifiers, and calls
> free_module() without checking module reference counts. register_fprobe()
> then calls register_fprobe_ips() and module_put() on freed module memory.
>
> Skip modules in MODULE_STATE_COMING with module_is_coming() before calling
> try_module_get().

Good catch! Let me pick this up for probes/fixes.

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

