Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796794;
	b=eWE9GQjfSVaBtXG7oaYlTm8rEschCRMvhOhr5Ouff63OwFWiOuPZv2r/otogPM4tze3Z
	 NFfyXND/lSIHOQxWaOBMZYcWRZCqLd6L5NfrXBB5HmOxBKZPk2zcXxnMlJMPESzO3QId3
	 +XnN5+s+4ltci10kihoiZsMXx/xwTKsJ7N8iTBnoGAhmLWvwwEiCSU811UrujdfoLaeWN
	 LrwP0QcFpGcHxEcoVYB2Tl7qI7oQR/oBwJRAfYPoT/H5tt7WVBjzcEVtjYS03015PiLYX
	 FGu5wAYY+L4NmVusGihu00HtHPWWXbIAYlY/zMBoSkcpyXac88zLUxehf37lEZ3wztQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X/o4rcXRT5ZprKz4KMPWuKOkWqCHosiR6x3m6dWEs5w=;
	b=ITAMSQL4Ve9qJYgb+S5znbWl5DrBTH79T1tyuKIgdBDYBeTsyLNvYSWtWm5eV1zgu+xN
	 MGbeBEOS5ROlpYiBqiZjPNMrXPMpgGEcZxkR4tqeLkrdNIGmDqru9EqM6WZsKZEf/U0Sc
	 2e5qDt+VLvj8Jo1yIF2HYmjLIyAL7ucL831kM9H49wED/aDGJXoMbCxWohrE5u2bUOLCs
	 2VK63rsstXk7oNspXmCHaI539nzBWFydqwjKidE4sngJpGnVnI36/akQoTGxLqoN/+NOx
	 QILPZ+APgAjOunlt003r3XRpnSq+y2jmJWuQVU7oW+XkCFZgT01XIKAhkcRu9oCH5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p1NTVCMK;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6F0606A336
	for <ecryptfs@vger.kernel.org>; Wed,  9 Dec 2026 06:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p1NTVCMK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=X/
	o4rcXRT5ZprKz4KMPWuKOkWqCHosiR6x3m6dWEs5w=; b=p1NTVCMKcZQaXbmBsL
	mjiGhKnWcp4cjgS8Snf1DKQKuKf5nvZPNgh7xWdNi/6UKtoUxgBcPZ7uSsyciIjz
	tT5P3QLUENXgDUlBX5eg5Rcij8nRksC6XaRh4Sjrm/21HdkyEEb1ARYTfmSDfkXW
	YZot7zJmHxi5STPPTynBFxkWA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAnFh1w8RhrQk2WKA--.42223S2;
	Wed, 09 Dec 2026 14:13:04 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: code@tyhicks.com
Cc: eilaimemedsnaimel@gmail.com,
	ecryptfs@vger.kernel.org
Subject: [PATCH] ecryptfs: reject oversized private-key token lengths
Date: Wed,  9 Dec 2026 06:13:03 +0000
Message-Id: <20261209061303.3590525-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:PSgvCgAnFh1w8RhrQk2WKA--.42223S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4ktFyxKr1DtFW8JF15CFg_yoW8Wr15pr
	98t34rGw4rtr4fKa1DKw1xG34qv3yxGrn3G34xJw429a9Fkr18tw1S9FyY9F4xGrs3G34Y
	qr4kXa4rW34DGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uomh7UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RB5h2sY8XA06QAA3w

The private-key auth-token path accepts encrypted_key_size from the key
payload. write_tag_1_packet() copies that length into the fixed-size
ecryptfs_key_record.enc_key buffer without checking it against the buffer
size, causing an out-of-bounds write for an oversized token.

Reject a private-key token whose encrypted-key length exceeds
ECRYPTFS_MAX_ENCRYPTED_KEY_BYTES before it can reach the tag-1 writer.

Fixes: dddfa461fc89 ("[PATCH] eCryptfs: Public key; packet management")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested on b83b037f934e: the unpatched kernel reproduced a 4096-byte KASAN
write with KASAN and FORTIFY_SOURCE enabled. The fixed kernel rejected the
token with EINVAL before file creation; the 16-byte control completed.
No KASAN report, Oops, or panic occurred in the fixed runs.
Reproducer: available privately to maintainers.
Patch Gist: https://gist.github.com/shaos26/4234ccd3f873829d6decff62c0f5fba5

Thanks,
Shawn

 fs/ecryptfs/keystore.c |    6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ecryptfs/keystore.c b/fs/ecryptfs/keystore.c
index 51651314b..f0a707a86 100644
--- a/fs/ecryptfs/keystore.c
+++ b/fs/ecryptfs/keystore.c
@@ -477,6 +477,12 @@ ecryptfs_verify_auth_tok_from_key(struct key *auth_tok_key,
 		rc = -EINVAL;
 		goto out;
 	}
+	if ((*auth_tok)->token_type == ECRYPTFS_PRIVATE_KEY &&
+	    (*auth_tok)->session_key.encrypted_key_size >
+			ECRYPTFS_MAX_ENCRYPTED_KEY_BYTES) {
+		rc = -EINVAL;
+		goto out;
+	}
 out:
 	return rc;
 }

-- 
2.34.1

