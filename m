Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698424;
	b=WHxVGT04pgJWzPlfKyeg08Qz+zemIBosb7CSwaRAoFKAaK809F18y5UzJc0jtHC+fkM9
	 uKtiuQqeDNEe1PKOvT/Uybe5qFRj1GOi7enCdwrT4TbpXvU3L5oPUxsqQi6YIoryAA4Kf
	 WddrRNUt3OGGdVRVXs6qvyZvXvgEclCVri/wJO96LyuLeTsQsnEiC4flbVu1uMhKNK0th
	 LP4tazCeZMBSpczaHX7CarL89TSku6Np9CdN+AQeZJN10by8oD6SGHpornauWaEAbENVL
	 TGQYxJ6XKiDPzuNiznl+ITBx6BlbKVMlFRyRiGYX+WfS59MozFBt2yVifQs3FyT/Ysw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
	b=xD3EH90o7U33xb3t9mL4CfaWf1FLLf2zyqMC1cAKU7ppAAwPHiqCgTpdY0LoBSVxT+cM
	 +3Ela12iAO3wpK02pmwk1wgHn9ERBn9OH666CO9hasSRJgG2Hqr+qIXrxmV8nfeJUwi5/
	 Vrh0oHrqOOWp25Q01UaZJ065e0lHodLfy0x+5XnFefPdpaNSKgwbP/QPK3xPlJcfAUA8T
	 NwRKpFGXtNRZNXYOvejYwDDilWFG28pjiZH/go6BW2V4nbAyucws2L0c0b08pYd2dlvWw
	 X03FZ3C8Nwb1yPceg88JM3Vd5jOxTyreoRv7asUWaGeO4ft/kXTcdtXIIWGOqZqYkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTQorBlQ;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEE1606A69A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEE1606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTQorBlQ
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1315656a12.3
        for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698423; x=1798303223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
        b=vTQorBlQIYsauo9UJCMX8Xyh2oxgGB7kAOoaw6Jrx54u0oH1sCcvqqc8A55nL4P9N0
         XTX9/FIj8sPYCYm/vzrmuK/kZzMCWePgJKkNVJRKI01zZqkikU0Qg2YNaQ3Xr3tdeuYm
         /d9V+WEkPTUnGfkjlwDRfJi4QY2c7qZwJvZZ6OTx8ZMcIXwrjO4pSmhvf3Zf151bIGxY
         cv2Wmj8xZZfpm7e2CLFrGTM30ODcihUZ6AZIFB9j//U5H7eCA44NEANbpbFgtSxsc6sH
         er7jRzEmIbwNIqwOomnAItVpTp34sVU76qZA+JpVObs8lVYIJhrlOE+EntG0uSoeTJAw
         95OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698423; x=1798303223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
        b=W+28euX8OomEmtWRw8wRwAMGgHaDsssZ7AaCJTpBkqZP4LM/7mmjbxLdycS8O6TW6y
         G4Cuhy0hnlWwwWnp22mUUkiB5lWENGzB+nJZVh2SPMB9Vi6qnPrImtiPVdWEQsTEOUxg
         uNFWXs/sSSNWlI0GCIPRZ93lOPXeIRx0AAjoJdOMBGybiAnCWVhmj+tRQc2lfSn9itPO
         rG25vSW6WYepjPuM9I/c7RjEmSzaBmkDxXb5sXY/2D6Zmav8x+hssgwtn309t0KmveE6
         xnbUgFhf66ypL7rkR0lNxzLuc/eb92TGjcBxlg0VuB29IWdlU+diZRmyIluaFe7b4xuX
         Hrig==
X-Forwarded-Encrypted: i=1; AL+hErGyoW42VWXnfSpm6im0X+infbFs/01qQGoMBZyx2tH7xgUr0hu6h1IxmViLlIPXwmUC4TTYgGv2UyHovsRm+UOE0xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgDb1ZMwRjLKYNVdaAb8rTMBvmEsu2aQ3MJiQHt2s+USXkedo9
	48gqvFmpI0PFVIg77b5VuZfpERvz8JowbHHu/E7vFYpIW5LZk6viyyo/
X-Gm-Gg: AZFdTZce36bltSqDvgNckj8EPqPyUVSrlCsPZDcFwVCEloFjPxTUf6VHmn5LPe98IUW
	kuoN2hjoy/zp/f0dijQipWcpjtPYUTv4LAeGj5zXnIPR8KsCtlZI7ALCodvRnuSlj4LK4VBpjjS
	sQJ/HaE4++zvDHcCpmqEKAoHqWBbUY2CEybYFx2Ehr7w+zza9rPunG5Sob4LpHuLKVPMs8ctGTr
	LdlZHHjWQev6W6OzA95quy/g3Cvo0Sj7eNl+0ScleVa/M0WSHSkoNOWI6RuyCZ3tGqwZSOpNOit
	FRVC7YrMeHgRN3Tj+S4SPO3BXoU1soUEuhrbGR7SoK3OqSeNvtDNTHBOKjYV/wk10dUEQPVCd09
	4NdUcQw1vpMSUptsgpFNFK/ftty83Sdrs3lnmz/rERzBOHe/5O+UcK326jKVQK+uCBLtXew4Gjs
	yqxZxdBjfVz1LE9H4jWu+MGElQkWu7veYuDTnKb/g7vPaudi0q338WG0BXnMwO6IdDnEtl8zylT
	Kz3BAqpne0DlnW2v+nyaFLqXv3xzfu3dprFq9nJIGSgYueO56adZGehe42SFR7CYcZeSdYM/rpz
	DQ/TQ/tllKdJr1UJQ4hrdrLsWv+97QPv1uMekYsth8adQg5UC4MvI4iaWFAyPFcH9WPZCJExc0Y
	=
X-Received: by 2002:a05:6372:45b3:b0:425:18ab:c430 with SMTP id adf61e73a8af0-42cb3a8eea0mr1895371637.10.1797698422899;
        Sat, 19 Dec 2026 08:40:22 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:22 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] afs: check afs_sleep_and_retry() return value in afs_select_fileserver()
Date: Sun, 20 Dec 2026 00:40:12 +0800
Message-ID: <2f43cad2a65d89993ec77a85c8a221fb4476735f.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697006.git.zong.carry@gmail.com>
References: <cover.1797697006.git.zong.carry@gmail.com>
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

afs_sleep_and_retry() records -ERESTARTSYS and returns false when an
interruptible retry sleep is cut short by a signal.  One caller in
afs_select_fileserver() checks the return value and jumps to failed:,
but the other two callers (the RO-volume update retry after
afs_update_volume_state() returns 1, and the no_more_servers
AFS_OPERATION_VBUSY retry) discard the return value and jump straight
to restart_from_beginning:.

Although rxrpc normally rejects the subsequent call with -ERESTARTSYS
once a signal is pending, discarding the return value causes the
rotation loop to tear down server state, start another iteration, and
occasionally emit an extra RPC on the wire before aborting.

Check the return value of afs_sleep_and_retry() at both sites and jump
to failed: when it returns false, matching the existing third call
site.

Verified on v7.4-rc5+ (d14d00a5fea1, with CONFIG_AF_RXRPC_IPV6=y) by
sending SIGKILL during a VBUSY retry sleep; compile-tested on afs-fixes
(d748d741920f) with KASAN and -Werror.

Fixes: 495f2ae9e355 ("afs: Fix fileserver rotation")
Fixes: 453924de6212 ("afs: Overhaul invalidation handling to better support RO volumes")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/rotate.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/afs/rotate.c b/fs/afs/rotate.c
index 32c8fd1568c5..012ab5fdf81b 100644
--- a/fs/afs/rotate.c
+++ b/fs/afs/rotate.c
@@ -197,7 +197,8 @@ bool afs_select_fileserver(struct afs_operation *op)
 		error = afs_update_volume_state(op);
 		if (error != 0) {
 			if (error == 1) {
-				afs_sleep_and_retry(op);
+				if (!afs_sleep_and_retry(op))
+					goto failed;
 				goto restart_from_beginning;
 			}
 			afs_op_set_error(op, error);
@@ -685,7 +686,8 @@ bool afs_select_fileserver(struct afs_operation *op)
 	 */
 	trace_afs_rotate(op, afs_rotate_trace_no_more_servers, 0);
 	if (op->flags & AFS_OPERATION_VBUSY) {
-		afs_sleep_and_retry(op);
+		if (!afs_sleep_and_retry(op))
+			goto failed;
 		op->flags &= ~AFS_OPERATION_VBUSY;
 		goto restart_from_beginning;
 	}
-- 
2.49.0

