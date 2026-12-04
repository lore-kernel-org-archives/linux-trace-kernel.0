Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353513;
	b=hcQZFvuVs7VHVNbk+fgjBnGfNrSavulAcX+zpi/xmuugKewn5OA/6K1lxrdDmnb3MsOq
	 L9KvQ0w3hmoF5cdEI2nRyv76xiOdJCZYFlkTAyL65GwrSJ1bK3zYsYVmurcxpr/gC/7RJ
	 jjqGXGEjQBHrLIJ6WJgPg5wzvRCBOhqXbF/8eZFzxU9Vhakw3OPIYQCLYXOGl2tnsGdTl
	 bIa8C1US+vJCsiMBz41zn42d6ZKlWxaunEAvRg3Eyp2wO8EO799k0UHPP5Um/dn+J95i4
	 WSGiRArxZSGsPsLVR1wCJc8wotgIOss58VzaI/EICxssW8JQo+1r4zqK/aIyNydVwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=huy28erq1USLi5g45Ac50Rdp1vxe0LumbO2QBlcvEc8=;
	b=ML/+4u2tCsn0DK4rPAqu5uKVbNTUDq9RkqNHxCBKsugAIUC0Hgi0uH5Td9R+W2sYI1uQ
	 7LYosD2yJMFyipFH+gGdgnLvID+jHZXkn+GdiqT/LORbRLc5h61m6f59v1uAfPgN0Gu88
	 HnzRvJ+gwgd+7SHGD6GyJxmqvqNe1SqUWUcgsK7GdaPf0SjrSeRValjz0Gbq5uPzcdoe5
	 NVKqUJcIr+mFpP/kKTEItNNvox1agOZJ2CXrSfmJuALpJyshSCCFx8TRmFYPgl/ZiQbQz
	 Lont9KUBaTsNGN4sd/rzLLcpM9azSPCFjH6flVAGchbwqTLaMiNSnezxDt71taJozjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RTXT/TgM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBB0606A322;
	Fri,  4 Dec 2026 03:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RTXT/TgM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DCD1F000C2;
	Fri,  4 Dec 2026 03:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796353513;
	bh=huy28erq1USLi5g45Ac50Rdp1vxe0LumbO2QBlcvEc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RTXT/TgM+r9Km2Ja0atzTciZw8dK5INY3ZfPXO3JJMIzU+uCMTbhFBprQsCQYAVMW
	 6wrWHF1mmH3LxQ6AW9294GOMmAi12n6hzlVLGEaXfS8y4cL/ox234Mi+++fEAAw/uO
	 tqJV8O45TDeFh8YXdN6n2bJ5uYvRgcsZjA4xOfRtBjPxH5aO+drmR/k5pLdDQlCXv7
	 sFVsMtYB3vxSAJqG1XVG6VXsQbhV0avJQrktjMPRt/kRZa1/T8ivC/ksLNAaoo8lkw
	 To3yDIj6FXSSl5JVHl0zzmUxUbnBEJU++ucuGZMXg2OFiyIMj7GZMJvQ6RGBsR0MRy
	 WygY5IHzcMZYw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: rostedt@goodmis.org
Cc: Shuah Khan <shuah@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v4 15/15] selftests/ftrace: Add event filter syntax check test case
Date: Fri, 04 Dec 2026 12:05:10 +0900
Message-ID: <undine-1796353510613750674-216066fd301df36f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261125204717.260e01cf@robin>
References: <179323784538.740114.15323117974242744566.stgit@devnote2> <179323798449.740114.5416715723328926616.stgit@devnote2> <20261125204717.260e01cf@robin>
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

On Wed, 25 Nov 2026 20:47:17 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> On Thu, 29 Oct 2026 10:39:44 +0900
> "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> 
> > From: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> > 
> > Add a new ftracetest test case (filter-syntax-check.tc) to verify valid
> > event filter expressions, error_log caret reporting for malformed filter
> > expressions (empty filters, missing fields, unbalanced parentheses and
> > quotes, dangling logical operators, invalid fields/values/cpulists),
> > newline truncation on multi-line filter input, and error returns on
> > invalid subsystem filters.
> > 
> 
> I added this and it fails on a kernel with this series, so I'm removing it.

Yeah, this does not work on older kernels. Let me fix it with new multiple
caret feature.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

