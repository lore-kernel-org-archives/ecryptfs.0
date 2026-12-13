Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=ZXsKcR/NrZnML2lnEUy2j5GpP1wdq5MC0pP4fziZHpIcrboivppQ6jgsP9K9oNKLFPR2
	 RFMbYYT8Mf4Mi/GcWdYLBO+lqx+pXsMBXr3MMXGEQ03IVWE8CxvM74gDHgT9wDKUblOEv
	 gfsXXGu33YvITcpP21BAokOlX6iYRIYxTbAgCiu6K6koC69ehHBC3YgT6XCPuGB3Rambb
	 9Qkj2UqU6yfachY8+hTth/ncZGtiYGFxcpKo5Oz4R8fx6rn7+u3Bv764Bx/pFwOi7srf4
	 peOaN3rfKh78sOV9DS2H28lXnhwIOkPpcEMadVi6+tg81Y40N6unDep64JNu5zsednQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=NkDTraOrPgGLTNNQMWGLjliQ8kUm4qzugptAJY2jPHigEUZM/+FZKVquQb+84OKz2yLd
	 Fmpyyo33jes2KiD+sbaTHkYMUgjnFlQN3GpKFZe2Smq2DDu/Rrm3mcbhrcaBJ0uU6XMGd
	 SfdzACTjjeikxPAGyXTkRDtK+n43q0CBslBkfvGSyNk5jhJyBvLdBeQNbB0dw/gMLeQyu
	 RVBg/5hoSGfg2mVsMO952vYzJa3ahOMUi7ktNOuo6QVyNMOkf1bBLtRRwMY3f6UzOcLDz
	 U6raENZrdBwswdUfwAk7mCTg8qt2JNvhpLy0hFRHRMLGgI6oejjlavBsnrGchS2D8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C83606A31A
	for <ecryptfs@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f04e3bf46dso18134125ad.2
        for <ecryptfs@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=D2dsGeHXvVL0YSBpuORepq58V+31i9US1vpUERFj/LZQ7TzJ+4yqGNRsSC7iesf97z
         dbrf5Df+WPzlmcIADWJWR1FcWLXK+S4oehot6n1NDYUWe7h8BcH2FidQ1z+zvQkXE6oD
         Cn/FsR85s5T0KEJCXc/UR9HYtuiyQE74+e9/CmAFZo2u2lL02w+NJg+J7oo7aIqsRglp
         YrgwfgMcTanBIWcQ/MIO7I55v/hW6+JW4PimvHk/CIW55Wa+j2ZjzuTF/qwDOqLcgUyv
         gGxy7+PAHBQNHPFRZMyWC3vTeyT+9zPX1i+ZWyuDUx2bMJmkQmteJoP18oaW2e4sowbQ
         j0nQ==
X-Forwarded-Encrypted: i=1; AL+hErFxVBfxAZ1BH7Hu9VysuHHFqanqcUjUyVs2cPXLeD6VCezPy4mvP1fmSZA+yFw6+ymj3JhxQTxatg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPdO+3tXaaJDabOjb5nzX96DTUpI051fpdssqpnWa0YytxgRom
	dNlBz/BTmu1Khc88xzh68PRWk4UZkUESylAxs4r2nyTnlNlf2tHRtd3B
X-Gm-Gg: AZFdTZc53fdtffOPwOKH1vDHfykzrOidJvSsczANyN6CFyK3J+lhYV0bfSUTChdApgl
	i7nA3S6RhxGUdmfcc7eCbyTOSToT+clXzG/X9s57tYuLByMk/Mkl1JOWAs19rcYFpx0VJitTdQz
	8Q2V1vEveL58nmZagkvNSgSOlfOsDQrN/ME1x9AVnblrN474m2nGOe7lLbock/AyfKK4ynhmBlr
	iIX1ax9v90LIQWXrTZibo/bZcJmvN63NfT3uqP63dmMuxuYesuMKfP40bwjhqT+cXzNIXCfgqZe
	2ZjcIJX5+llzspP+PzGixmqpVYtFwbiUah8NXYpNZxR9/Qo3WhRLwS3T4byRUH5ZKrkIX7S3r0x
	E6e9EYgP4VHVxHol5YU3SQh7Q5snwipyoBA3AC0f7KZ1sS7BNu1h5iVDAy1lVL6VL8qrCKBNR4s
	k5llilP61b54TS0FVkoa5uY+lBhqKjMU9qLwSDpQ7BOr/PIbbuCrdPT4UsMg28lg1HW6pFmOjLX
	aA11ZY9liw6aE5DBd11J6p5MErYknrCnTyWfmE76zHHA0Tk7uFaaNunT2CcytgdKzM8SY+t9Lp7
	kXRxz/icezXf+95eOsTX0XXONWY9Ja3Mq3gKU5uDO2aONxLoGGc=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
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

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
