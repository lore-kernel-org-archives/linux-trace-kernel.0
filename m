Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759878;
	b=fu/BYqAJjx5iHGCpI7QVn/WuH6YqCuBImlqR9KwL0+KhDJK7qAmd8aRG4F6cqB2zFdB8
	 uUSc7aiFUYyWdgh63OVGe0tXDHWYvK7nUa2QNObkVmWrT+xPTC5xMSI+MLynzRq0VOBa5
	 DZt0kA6KxIoKYJVPo/u8pcxNi41m7XILo9SYDGokkWhaqHxg/l0Oxg+EidIsLFEyE7g+d
	 i/9oz/YwNfatPyObemu650HaCQCMp87X3pmdQidbcgkZQLbXJbWcRAevR80xpmKEOSXSt
	 kldxQ8bj5ir6ZWLsPESHf8AIYA8npvMYF9sNbApHa339I3x8n59AX3Cf5HJf0rS6bow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KKLNQgk6ZXuK8H/RHDxDZEFGVWulwPj1yF3tCN0CT+Q=;
	b=jA1wrraiYIfdwqzxHIzw/h3eQWscKGWgDCXZcbRB3L/3V8BUzlfIzlhOfmzgH3pBsnSh
	 8wE0tYfUnFy21OMiWhVVaySsn6uJj7HrkyjmR3GVIJWqb/C/u9i1ugxGixxDbMkXnjs86
	 7AMV+WhAvb4wKBZPFbF8yZ9GKwPAUscqEK2IenZp1XUtLBl1job0a1+JqjnHW/LIK7vsE
	 dBcr8oKKDP7jToqSpdGd7krpHdY0BY46kUHNHpNUynUYEQXTcAlhwE3o6UtKxZGAycK9E
	 wKXmzdYFBN2UcqiddXpPXgC3+xhO7xvDBfqLlPju5eI8I4dNFKXoeuwjfo2TR4B88mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIUKc6cO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDCB606A31F;
	Thu, 31 Dec 2026 23:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIUKc6cO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678C81F000C4;
	Thu, 31 Dec 2026 23:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798759878;
	bh=KKLNQgk6ZXuK8H/RHDxDZEFGVWulwPj1yF3tCN0CT+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VIUKc6cOY3DEJdhQ5OLnpxOe3wotwz4JOuPuYzVAFfIh5EWtTBYEBdJsGAQME251A
	 h3OyET3emI+3+jXDbah2WLz+GyzoFJHMJuA9xYZd5+aFCi4mhuV27upd7JRqvFVm6n
	 X6jtM2nUnkDiGqrlajdJiYqVg1ki0cydqgn5b61vtozWRGLupNUVNWDVguSi3PqacK
	 4tNIwv/rUpjyF9m21nW5O9HBnCsfyzYqlKF2xfRIlQ/Z/0w4mShh2kAYSjO8/scr2N
	 jaryWTjtZp6hDSEeev0U+85zLf3w6ke/S46y719YMjjBTZ+OfrsXaokCSViIdCXLVy
	 wZpBjH/EFNhUg==
From: Sasha Levin <sashal@kernel.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] ftrace: Free only the new functions when ->init() of a probe fails
Date: Thu, 31 Dec 2026 18:31:16 -0500
Message-ID: <20261231233116.996066-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <undine-1798695917271389888-b787c7919eb9105c@undined.local>
References: <20261229022653.1252141-1-sashal@kernel.org> <20261229022653.1252141-3-sashal@kernel.org> <undine-1798695917271389888-b787c7919eb9105c@undined.local>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 31, 2026 at 02:45:17PM +0900, Masami Hiramatsu wrote:
>This looks good to me. (BTW, why it has 2 Cc: stable #6.1.x ?)

The first one is for a prerequisite: it asks to pick db29e94eb113 ("tracing: Fix
double free of event probe data on registration failure") before this patch. The
second one is for the patch itself. That's the format in stable-kernel-rules.rst.

6.12 and older don't have db29e94eb113 yet, and without it this patch would free
the event data twice there.

Thanks for the reviews!

-- 
Thanks,
Sasha
