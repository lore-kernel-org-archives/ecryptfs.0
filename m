Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795550023;
	b=Nd0mPu+rdjctaR7N2zpRlrzfcsuy4CqSwH5lcJ8DVdncsuQTdSE88bWKhYdGOUcE9R05
	 GVKrqwr5RQzF5uFNuh1/GK9ofSu8B1QCjbWZA3Qi7Q+UwYe7CRunWiItVyk1eBcVRIAwE
	 mqxrAo8ypV9Uvo17jE7CrtRuQITHeAP28ix+CgQqIyDkZINvciuAIg1plFl2hVdkixmc4
	 /3rY6nRzerHdRc6g88fI/Z93SJ1uObdDv8GTFGN8HQuP8WBip7SK7BCGd09UHKe2wu4xp
	 8vKLvdFOY20ucMBBfjSXH4KYg9Kja7+6uhEV+QCJ5PKI+8IEZhf3tIn2uI+Hg5EMs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795550023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6HADbYKdu2xT306wyzwyhObff3FiZPnfdL83SuaIOyY=;
	b=N7aiXJnUvfXATaQWazl8PUjPIeqGdHz/eKxoF5XBIrCUcvdOw87yi82PBhue+EJFanYD
	 JY+WJfB7fgKkjZxABDVipWOsZMxq4IiziF36Jg8wNq28/5M4HO+kQXs7zHloAuFVQz3eq
	 R9V2NXt1NCHha2aGfMNbJ2PHHMLbCFdPLP8r2mIguF9vmPK3rX1e6DCPu6xn/0DrJnHzK
	 2eZdJ76IZnbQSTn2flqgVAgMgQbKYvCFObAVxUiHQ6iKkYWhknaGMhw6lydK7JD2XAUyj
	 m0Wiif5TN+7DVq9WKFeJIwV8FZx43xUnUNFiC8la8/ar6ovM0+E7kCDgIUYt0nl98xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t1QEptge;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40599606A323
	for <ecryptfs@vger.kernel.org>; Tue, 24 Nov 2026 19:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40599606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=t1QEptge
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so4063568f8f.1
        for <ecryptfs@vger.kernel.org>; Tue, 24 Nov 2026 11:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1795550020; x=1796154820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6HADbYKdu2xT306wyzwyhObff3FiZPnfdL83SuaIOyY=;
        b=t1QEptgeWUV5vvPcoMi7KuXUdZ3iJM3BsXI9pLiiSIn1uVRxP+askR9LrNU3F05bRa
         5VmEoZRfanUqd5B6ZZVI/t4lsIFvN+IKyp1qwKuNDQjBkum66ZeOVtKphbs/BzyME6qi
         1TSdHgj6KVKkCTA85aUWDEzEz3XdQCRkYpctqABhSd2Cu+s1bX/pBH0OwRHPKI9jCXf7
         eEHsWy1ullx1k0tQlQZPYNF+DzkwGy2hKp9zRQfgRQTGLt0sf9Lwxgv69HHgA3M4Ez28
         f9ftGdA/9gQSAqU1a2HVbt9CZEs8tx7EzJMWc+5+jwNav0xnBNl8+lgqFNp1/VyV9dt1
         /Fww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795550020; x=1796154820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6HADbYKdu2xT306wyzwyhObff3FiZPnfdL83SuaIOyY=;
        b=XUasxlrZWuP83AKjJMhqz3yV3YhtnjbgWpBJpeyaFJqBCvgS9GXeHDdUR7XhDwTpDF
         7jwkieVPP0s3RRiuBSu81Mv8K6eiNlwFrhL3I3jyHFGQxtkIVCwDTYqO2rqCey7vkCcb
         1HGuiUwHkRfMG1CTyTnQ7pK2u0x3lO2MJWYWBV0dULdBCu98lume/4nu0qQsP4e/CmZO
         GXtTH98Fqi/s169qWC+e9VEAg83mfY/pN7xEX5u7ISRyIygdgLCQIT6MMlH8J8bbsuG/
         BO7rlpn6bWx6Jb4ATl6P9KgFHs0ATYrkUNRVvqO46ngBYnFac7yTpFYTd7dlSgsN9E5y
         N6Jg==
X-Forwarded-Encrypted: i=1; AL+hErHxEAkyMIjrANw7wxnB4/4Ih+fNVmkp0NlVZmTzcRhAL5KlBb+ggKJIw07qJtMVhP0WD/E0bg5vYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QLmfh9E1atEtqVOrfJw526fK5YL4JsrqB3ArAlGIs0lOFEWMT
	x6E48nhcjVss8zOQlaMh9w7HE82ihGNeXx1/WsTFlb3f8FxsH3vSxA7kohBvUQpib66oTFz8Yo3
	92TvhH4w/
X-Gm-Gg: AZFdTZe1uU3KLbJmUIvbd76ynWzV/qspmi6zca5ooHBtwlkz5cdu1ueCnpCum7xya8C
	zGEj+gG/10/HEKYwN7OuvlI63NqRKm17PFcNcw5Hbrm4N9hQYDrEiiHYsjCDg6Z8ZqgnIuYQw3C
	l6XUeSpJwiIvJ1iIr/ODOvMWF3PA0+xKkZPaEp/4z7Dv3/iFdV5b/X3zOhxRULc4miQbupZ8vSF
	Y3oeDQNkBFbbKogLJYr4tD3kDazVM+jBNSRZuDRaIg7NNkYUEhsIdZJKOq/Zc68pPzRMQKIohng
	LAe+3wH5gwMWm8bWywedcOqzDgCO3jTFUSDjB5XYAXjQXKQ1Yqis1c4yE3TLNUO7vEvxfx6TmT2
	5hQStZFaGiEXFnA9Pu/AXcREtHeEYKowqMx6VrGRmH14qnQu4KXjsZwVq+giwAj3V2ocbqhGG6K
	4q5Smu3LEQLIR9S86cBAL7CvqeXqFWTQr98Rh3BLSpBFkjlJHaOP5IL6EDqzS5UW4Mlj8det8+8
	o8i400uzgpQtFO8YXMyIQ96lNVlWT9M8bnnjuDUSLrLsKbK+MKMzowe9N77yNelFiamut1j6T57
	/Pb0l2PcElxikH15bOFAf2pFn38+xVwCgiE+rTMPhw9aBRj31rxPaYbc2Ej6/XgrBpzR/VNowMe
	KtT8AiDa40KOW3LRez6JOWNgZ8HXFA7reABRx
X-Received: by 2002:a5d:64c8:0:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4abaa976b7fmr28138906f8f.5.1795550020484;
        Tue, 24 Nov 2026 11:53:40 -0800 (PST)
Received: from alex-t14g7.lan (p200300cf572c2800fb4fa6aa0455ce36.dip0.t-ipconnect.de. [2003:cf:572c:2800:fb4f:a6aa:455:ce36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61f558sm30245471f8f.58.2026.11.24.11.53.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 24 Nov 2026 11:53:39 -0800 (PST)
From: Alexander Mikhalitsyn <alex@amutable.com>
To: code@tyhicks.com
Cc: brauner@kernel.org,
	ecryptfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Alexander Mikhalitsyn <alex@amutable.com>,
	=?UTF-8?q?Frank=20Hsiao=20=E8=95=AD=E6=B3=95=E5=AE=A3?= <frankhsiao@qnap.com>,
	Thorsten Blum <blum@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ecryptfs: refuse pseudo filesystems as a source
Date: Tue, 24 Nov 2026 20:53:14 +0100
Message-ID: <20261124195315.105369-1-alex@amutable.com>
X-Mailer: git-send-email 2.47.3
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

We shouldn't allow pseudo filesystems to be used as a data layer
for ecryptfs the same way as we have forbidden this in many other
places like loop, erofs, nvmet and acct [1].

Link: https://lore.kernel.org/all/20261114-work-loop-pseudo-v2-0-98639a2286fb@kernel.org/ [1]
Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
---
 fs/ecryptfs/main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ecryptfs/main.c b/fs/ecryptfs/main.c
index 5f37cddb956f..471d4aff0e7d 100644
--- a/fs/ecryptfs/main.c
+++ b/fs/ecryptfs/main.c
@@ -500,6 +500,12 @@ static int ecryptfs_get_tree(struct fs_context *fc)
 		goto out_free;
 	}
 
+	if (d_real_inode(path.dentry)->i_sb->s_iflags & SB_I_PSEUDO) {
+		rc = -EINVAL;
+		printk(KERN_ERR "Mounting on pseudo filesystems disallowed\n");
+		goto out_free;
+	}
+
 	if (ctx->check_ruid &&
 	    !uid_eq(d_inode(path.dentry)->i_uid, current_uid())) {
 		rc = -EPERM;
-- 
2.47.3

