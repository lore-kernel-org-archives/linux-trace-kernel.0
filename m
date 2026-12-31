Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749008;
	b=nbsZ3/rhLfTfsQtmQQW6ZZUmpm+EyeyWSm6MHFGPWH434Reg4DoKYlO3X2OVRFW5Rsci
	 sfsEmrs1s23ThIukTwg+BUNHeRPMMMTXnjVhakt095ukGHyWCMzrEYkla1WfjybQ8dfYL
	 1Gl2ujvivce7B4UXOwQh0XhapQXPj73mPBdusQRFWpRA+YUhZh5jvh4OBj5yMNXtmvQxc
	 rHeIngR5DPDdICi3bbatw7fE7Dyn1rcEl+CySfgprr9ghkw+FTBrmdi7fPcO8ysddyJst
	 ot3zJ6Le0358llrrO8z3loorYIZ1PtPlDWp/iZGh1NgT3jLnVxOjdds1xdxqxcvZd4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
	b=a+IC3GUIJQAyz2xOMFFobg27xigtA9Rfl0SWrhnrJ9ndHXdaGWOjmnMZD6dkvo2YTyyG
	 EtG9By2awhPqwrljVFC4tL08fJ1icWytPu2doKbsgZpG/Rc0VZL8WZEc2WJ5HTreFGJEt
	 26LgBFn8qfhC3Aqvz5LQEoRkPhZTUSQPHBpYVJN5nLMrvJ9e3xCtXMh3PKiJVobXzIBPd
	 PcvgRpPUuy1LqQJdIs2dV7JocwDBIUZOI+S596WF21r5WLHsuQtfPjEycH8nnEKxw3xT2
	 1NyKjMbV1bfPP6hMFA7zfRUiIf/1s3Yc7Imz7tpDvMs9s36xOuN4MDvqTBkJpZdc2SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2L08kqT;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04829606A684
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04829606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2L08kqT
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so14015451eec.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749007; x=1799353807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
        b=C2L08kqTsKdWgJJL/os9kc9us49wkmoP8O3SdtduGioeeQWWJBmijU2amiNfcXuRgZ
         1PS5JH9KAGd+iy9GYm3upTPijlc3iMRHrZLwxuE7IDDQp3f2E/G28ySHiek27edPWTb/
         q5N1dFLcO/g1X+DSwLe27XrOIhhujo49bTWO0DuGzKzOF0L/2n3GtCU4SsdaAo3t/n8Z
         KDzLlBFb2KD6ev/e+gDSa9FxpXBRVeYQ9cMEbD0Oqtyq9dFZvqS/VlLTQ2988TGp+pjG
         o0oUDS41WAMPQLEgJrSyxuV/CV5Xpdqe41IHUamwjbb23xOcmmZlZ8CKGJnvN5ojfZ++
         6TPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749007; x=1799353807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkAMwvNaddubRNmn46u0ZyPgqSdt16S2aPFegvJLICU=;
        b=fvB+qRCyx+VAo4DS9x0az8J7P5mGuQK77ghQVm5lFBiwR4Ve8CIQbLt4PMySaEjIf/
         +hGptcLh7BtfrSUvF89b7rU0PSrBEquHuQttEKRFp3mUN57Gih+Cs8Afln0ImSQRUKFk
         OlU0JI46z6lN9354c/BfoduG85ozAcbjwLXr3TbfoMhLvRbVeWGfsqinqV1zt/eALcHq
         c/9b2uAPVUEXicG0155KAOtCWQ3kIYLBZwxf6KPL5QSYzHNyUQZWQ0hkzqEInYVPtaqC
         pgpc7Wz0Aw2OcNqRCTgOee9T4t7LSItvcWCkkJlQgY+4ECO5tbYboRVZIIaj0moPywyG
         XW1g==
X-Forwarded-Encrypted: i=1; AL+hErH2aq37zJNNjyDKs+5Y/qmSvGkPl7twCVwGSpkrTjr75tm4omZ2rLejth7IdDqHeNx8CD7IAut3kjQ/XAYlgcnGb5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHu3FXKChJAyjXHyt/Pk2V7Rsm8Cm74UQlp68qvAniSrFmWu+xy
	VfSbucBQKn/HfzhqGt437KWGzn5F3jKLzwhbjPfZfAXvUGpbs5Tejd2E
X-Gm-Gg: AZFdTZc5qSKRWtgsIm9ukSsUWfcpzbmeY85UJvNII/AZpn/gLaEbTEfW+zq3m8phrI8
	Tyic6uzZV/0qiwogpgi21Cw19Sprok75++AP2meiuVhDvhey8lweHYEN/xuIvSLvp2gqaKHMu6+
	fEjkxIxGfPbk4AfWaIi/yUGdlkMlHvmH9MJwr8SFlkKhzk0ki0mUHdPcLvkn+8x9PjH+jDchwZe
	uScvpplyRcqJnz6MJ1zkmpguxHfpVxP26f5hbWPMAA47+sFODZFGhlAx1xNUdxvEvCoT2PD8DJo
	OoaoPdRa/srvBcbJcRdGG55YHghjQem5z3xFDofuZPu2v7KAypPSsMwkF30ZmtKDX6GRZ6EEgtR
	2JsWkUb55Flqh7DktKXs+S/5tRvAJtZY4RTh5uy6eXnS2xEemazJIrQDav3dFDYaFqaBkqOze7k
	j7fi/SV+UK+At+yIte72ftmj3z7MtYEyPPGfzUs+PlQzNhNnn/6WUMY9GoOUkweU0q0pXVu9zeH
	JuWGnEEOa3FWYJ89hHIdGmO1swJwJySDVIa8QUI+uNx2W7j0KFuOYeRV64z0NDVvZeZqTDqugoa
	1xPXQk1dcKyUAnCgpQb9sq7CX1rsg2TtdiY=
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr47493174eec.11.1798749007028;
        Thu, 31 Dec 2026 12:30:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm72740811eec.20.2026.12.31.12.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:06 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tracing/osnoise: use xchg for timerlat kthread release
Date: Fri,  1 Jan 2027 04:30:02 +0800
Message-ID: <20261231203002.3226915-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

stop_kthread() clears per_cpu_osnoise_var.kthread with xchg_relaxed()
and does not hold interface_lock, while timerlat_fd_release() still uses
a non-atomic check-and-clear under interface_lock. If stop_kthread()
runs while release is between its check and put_task_struct(), both paths
drop the task_struct reference and release also overwrites the NULL
written by stop_kthread(), leading to a refcount underflow.

Use xchg_relaxed(&osn_var->kthread, NULL) in timerlat_fd_release() so
only one path takes ownership of the task reference.

Fixes: b484a02c9ced ("tracing/timerlat: Drop interface_lock in stop_kthread()")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 kernel/trace/trace_osnoise.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_osnoise.c b/kernel/trace/trace_osnoise.c
index fbba422..51ad5b8 100644
--- a/kernel/trace/trace_osnoise.c
+++ b/kernel/trace/trace_osnoise.c
@@ -2633,10 +2633,15 @@ static int timerlat_fd_release(struct inode *inode, struct file *file)
 
 	/*
 	 * We are leaving, not being stopped... see stop_kthread();
+	 * Stop_kthread() clears kthread with xchg_relaxed() and does not
+	 * hold interface_lock, so take ownership atomically here as well.
 	 */
-	if (osn_var->kthread) {
-		put_task_struct(osn_var->kthread);
-		osn_var->kthread = NULL;
+	{
+		struct task_struct *kthread;
+
+		kthread = xchg_relaxed(&osn_var->kthread, NULL);
+		if (kthread)
+			put_task_struct(kthread);
 	}
 
 	mutex_unlock(&interface_lock);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

