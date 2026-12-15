Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294765;
	b=zchRSLtPg1hnib9+RrsSG1Iln758WySVYodIe60nL500Q2enVLF+5qyO6QVE3l5/15j5
	 8GgMySomib+euNLMgQn+My/KD+eBYBezhNpPPYnmwFpX9Vnu8djjBUnqm+sFNV6t3bWaL
	 2r2KuhBesTflC8uZ3r5KlImgavUnS5F2GwpwLrbzHv7vqP4e5GXQ62ZvlDZapQRR5+1MT
	 dc6th2evVaoW9SlGUjD+2Bi24ITtP7W+wr5cZj0sJ3YD4KfisUKPgHtoAVZfvVsU6SN6f
	 z3oQnaGRMq1yzB+2d1MQcBIe2ud0EXueTV/3zidTcGL3xNh5Nee0q5gNNZ8yz5zVuog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294765;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfG+9SofXrjthKPh3vzYZ+s9BMBQB42kSL1mjTAnl5E=;
	b=WDfRObEt9k7zKzQn9Jdrfl3HpSBaK/un3wArwWUjRlEIabyMjB7gZ07bI2FDk5fFYa3u
	 ron1FGGuwUL/kijLeJLF9HpYgZZKruqHEqm2D/RyAThfsp42P9pkCFVrdB7xuAO7mkgOw
	 TjlJ8uKDo+LWUGgiwFJcHGIxHv54eZK7c55MsgYtiffUDcFF+CGyo3oY5/go2Rsy5Wk76
	 1ugu2p9HkTxKuVqNUsbgAyTHkz4mH440CyOecJhJhk4tYPLiRb5eZ3vG1gLO9SM8Gjd0i
	 JxS8JfzATZ2P5SbGwlUn06Ij6fhe98MjmRjuZinE4+MIMtiPZdfj9ohcWS+Gzi7BFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LTYElCSL;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F0E606A31D;
	Tue, 15 Dec 2026 00:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LTYElCSL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797294753; bh=NfG+9SofXrjthKPh3vzYZ+s9BMBQB42kSL1mjTAnl5E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LTYElCSL9suo8pnJYv03AD/XMSuqCW4vgzu9lm6h+16RV+JH6Qny8CaepvFbv/VgK
	 w4cEFZNv0bQ0DeLep0wQJGQ1/gWaMq9vFa0QNIROBw0eeMs4HmGfBmeSEiWIs/zxYI
	 wMVkVfPBreRWlz0OOvxOvL98Hs+F6SglR8UkNa3o=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 81E22A52; Tue, 15 Dec 2026 08:32:30 +0800
X-QQ-mid: xmsmtpt1797294750tuyihvl2f
Message-ID: <tencent_4670C2D77D4C3A8DC54CBEA1091797478C05@qq.com>
X-QQ-XMAILINFO: OOO9dHjlsLs7zeeN+3REA//7EJNzurYtHrRdj03LT2w+XK888X+Vax1pJUjLMX
	 ZiLQxW3HHNmeQYu1gu6tbIti+2yWawRRqe+v/Lh+aIVu5hYAA4lFY8zHP40xN8MfAwnbByGIgLKr
	 32yzProFNJS1YR2xdK6MjSl9oFzunbmrQhlbnB2OLMj7Qku7vOYMa3HwYpsaBAi0mHHUQbH9V/OY
	 s8/Qr1hEWIhpoYyMOviL3vhwFSgJd9+M5lQoMW9XBvGh8z8OQ2DlPQtteC3PL2jKtFYTXDX9NnlY
	 ar+DId/6k+jIOd3tfLstPisHno/vENICW3k2NTMzNkW6jis2B2WalbhgkmUWKWI0/yckc/5aFVkf
	 cZeuH7C9mUMz/QWyBysIvaVL1BIu2XMC84ln1GtYPgNuQkadt2rRjJsu+0o8Tyk/ms0pZmL8yN4Q
	 plhvSG63yw11jlpL4NT9DSdeIRxy6aPenxYK/+2x1SQA1tg868WG9XUDEFe7JIQxXk4yqANnyjSe
	 pPxrXHfNeqTK/k4qJ1v2S/cjVDyap9mfshZ5qaPGgnZXJK0s0ezdafuiQDDD0xZPdC/rNRYBF7H9
	 jaE+uCE7IGb/UDYb+PWhv5me16frHTYR4nfRMDc8KGtTLJ4pzkOnUYPPtRKSTSAzOlu1z53Z5ZdT
	 cBuDsvuyVfz+8rUPthl9u0nYA9InU4wOMgl5KZMwxD0gl0OOJgfUI0J1jYvGy06PVHqw9GqqWem0
	 I/7eVzF7fYd1yjXZRQ5Iq0KT//q/jJosXHwQX4cEhOJTJeMnDQPxFrF5t2yj1ceVeA+Trd5x7Tq+
	 3xLrY+xneyOTBeLiRZde/DpuznOj6zzkvOjX/0o+WYaGv8QPmBKtfgLtx2AyO4hrF+KjSLUE/CkZ
	 fc3LPcoY+sv2HejiHuPgf2v+QZms3A/d/ckTVIWuA48y37zWNqBCuUpkASXxpt4G+aqo/Z/hx13I
	 krHlBCz/gF9xeaqlo2hwZ018OVFFQfHv+XTU1LzYhk7Yzebetk6rldR/jiJBqWBZ3LCFl+IgRoq/
	 110Zu8OZAEO8kXr17UE17dGSiJGXByTQi63ugYQPYfaPNHoLS2VW/aSQU/LfxgKxu8CW0h/iTAuo
	 Nve93/
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Shuai Liu <847807867@qq.com>
To: Tyler Hicks <code@tyhicks.com>
Cc: ecryptfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2e8c4ecc07730b29ae27@syzkaller.appspotmail.com,
	Roberto Sassu <roberto.sassu@polito.it>,
	diasyzhang@tencent.com,
	diasyzhangqing@gmail.com,
	Shuai Liu <847807867@qq.com>
Subject: [PATCH v2] ecryptfs: validate auth token payload length before use
Date: Tue, 15 Dec 2026 08:32:28 +0800
X-OQ-MSGID: <20261215003228.4095117-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6aec66fb.059f5055.2712e4.0000.GAE@google.com>
References: <6aec66fb.059f5055.2712e4.0000.GAE@google.com>
X-Mailing-List: ecryptfs@vger.kernel.org
List-Id: <ecryptfs.vger.kernel.org>
List-Post: <mailto:ecryptfs@vger.kernel.org>
List-Help: <mailto:ecryptfs+help@vger.kernel.org>
List-Subscribe: <mailto:ecryptfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ecryptfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ecryptfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Qing Zhang <diasyzhang@tencent.com>

eCryptfs treats user and encrypted key payloads as struct
ecryptfs_auth_tok without checking their length. Short payloads with
valid version and token type fields can pass verification and cause
out-of-bounds reads during file or filename encryption.

Reject undersized payloads in both payload accessors with -EINVAL
before any authentication token fields are accessed.

Fixes: 237fead61998 ("[PATCH] ecryptfs: fs/Makefile and fs/Kconfig")
Fixes: 1252cc3b232e ("eCryptfs: added support for the encrypted key type")
Reported-by: syzbot+2e8c4ecc07730b29ae27@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=2e8c4ecc07730b29ae27
Link: https://lore.kernel.org/all/20261105180403.675338-1-diasyzhangqing@gmail.com/T/
Signed-off-by: Qing Zhang <diasyzhang@tencent.com>
Signed-off-by: Shuai Liu <847807867@qq.com>
---
Changes in v2:
- Resend unchanged after 6 weeks with no response to v1.

 fs/ecryptfs/ecryptfs_kernel.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ecryptfs/ecryptfs_kernel.h b/fs/ecryptfs/ecryptfs_kernel.h
index 58165928ed1e..4315c18ba1cd 100644
--- a/fs/ecryptfs/ecryptfs_kernel.h
+++ b/fs/ecryptfs/ecryptfs_kernel.h
@@ -88,6 +88,9 @@ ecryptfs_get_encrypted_key_payload_data(struct key *key)
 	if (!payload)
 		return ERR_PTR(-EKEYREVOKED);
 
+	if (payload->payload_datalen < sizeof(struct ecryptfs_auth_tok))
+		return ERR_PTR(-EINVAL);
+
 	return (struct ecryptfs_auth_tok *)payload->payload_data;
 }
 
@@ -124,6 +127,9 @@ ecryptfs_get_key_payload_data(struct key *key)
 	if (!ukp)
 		return ERR_PTR(-EKEYREVOKED);
 
+	if (ukp->datalen < sizeof(struct ecryptfs_auth_tok))
+		return ERR_PTR(-EINVAL);
+
 	return (struct ecryptfs_auth_tok *)ukp->data;
 }
 
-- 
2.43.0

