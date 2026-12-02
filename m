Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181373;
	b=Eidp6nbPhMuWPCBSjZQJqFHDZblVjHEpALgXmtqQevC1cQZMhgMHRSvl2vh1dnVRUOc0
	 4M1DexDXHgYSra9tGuMTOGwloVi7G92T4hmtA6F8xEfcAdFmJPx1GxvhFmSlZGiSw5Qh5
	 PN9A7jI7zyiSjzMXWPm3iHsVuWn7kwiKE9deAVpzJxrtZpWXp6eCBCIW+iKwXepIVHOMe
	 dcHtERfVmLuCb287WB2PAXvbR41zqU5TXcUsAD1SeI4LaBuJThQZuRN8qcj/rvMngwYE6
	 5zYRYULkMfwzAz2yUT7x4SaF5uxR4t5UWIon3X317/UBh2YrFWKDt6j6IFSE0sPuz1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RKp72JYP/KGhP4r+TY/cIuke+H+utMx3MTySclo06NU=;
	b=2k6PxD17Ehp9fhSdNWEwqiuvBZprGoZXVzbEgHX6C+TxdXlXrXK8o5T4BezSUPJR1pJZ
	 1qYoOD2SeU5cabBJoojV0wxt5tW1FtN0pUn3zDk75hbuosDLhKCC4AiuZ8W1FB+IaKrCE
	 DP4rBXKZYmV/F5PdNFRzIW155eY/3uT+wugWiu+zS9zjkO484npkVWAWtsdGfgl9Ct0IL
	 XDnJV26BShSPYhT7D3aGxzFy+T+aLBERgsh2D6aO2wDyqxbGmbJNHNN9ewTqPzLFZF+c+
	 jZLcso1EtQyrqMcjeXVtJkiGG/sofeoI6reSALEU+uuelOJJ2/fZNbnVHtQgpQIS7GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSpKZgJ5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16982606A698
	for <ecryptfs@vger.kernel.org>; Wed,  2 Dec 2026 03:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16982606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSpKZgJ5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so11057073f8f.2
        for <ecryptfs@vger.kernel.org>; Tue, 01 Dec 2026 19:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181371; x=1796786171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RKp72JYP/KGhP4r+TY/cIuke+H+utMx3MTySclo06NU=;
        b=RSpKZgJ5uWRQsWVBgJG4IblPHgeJQhsdL9TQCAuksa1QtcnMa2O4be7MKCcTVzCRvk
         njWE/u111O7Rm3xdQrsB+4ozIWakoaoVTm/58yTvVRINZPi8ELpWwiKorGrWFzAieR/V
         wTX20kMDd+HB2n6BGuBYrNC/dp4Hd+6Ry5mmUn5yLu7xFYGT4XdY6a68B+v7yqN1KZFV
         06ePIyDM3CO+X5FISZEiu2bg5h1tuRbF0V8HWOyexyjhyUhhik+H5XShtvfGtBt7H2T7
         5dI6M2NW+8dCBAf0lZQayayG9rTZZD2B3igQdN4Kh5IsSOPnqsA7CV+TFdWGP0Q26mmY
         vbjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181371; x=1796786171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RKp72JYP/KGhP4r+TY/cIuke+H+utMx3MTySclo06NU=;
        b=KRQMRqpaCXLE7zzUZa1aMjFKJostvoqDBX+U6SQc8Ozowwpke9uOB5MIA8BFVqU/9T
         69wcR0Xt4E01r2Y7owmg11DDDA+dXm/kGptCWMaXfhTOpugdzf3Aza+WS8FV440a16/h
         p2TfrZHNkR7c2zpJIkdSDpUYMnz0FQ0FO+X8yxT36ANRIv0KLjrrj9YlHlzPRaQk8CPW
         Y8IBLh4HVSnFiZtCwG6681ZHZyOtXLf1fTV25ZZ7xyiEEl71+Kn7fLR4nUl/yKebSZcB
         iyXCuqh7UU52PYtn9z4+WZZrCjfUVhg7oZRUKQ1oAml0Z4dhUPoFeJRyWSD/WiY1CpNh
         WtYg==
X-Forwarded-Encrypted: i=1; AL+hErH+WSGvK/X2riQfoKKahVBvpAByiEm/28c5rLn4k02x4wnLWVBrOWhqbU6IGs6AmdJLHZB0S1WUTw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZMe/v+yQIfuFoBm7Qiy3m6z482E84cjbzUjfQU9jaMCkkpTMT
	Gs2/RloioS3IYT/anwAsAfSGy/9T3r/oLV3C9sA/WvAq3Ky2ViFJMQgB
X-Gm-Gg: AZFdTZfuLUnZhAHMTTA4kD50sXDPRn3M6yhie6wSRRy0YoQznIVzMfA3/VFXhT/QVY9
	+scqk92tmuw3U8doASpeT3BBWC7WEQbh7WH3H9UCqqWc/BmntRRl6sglr9NAlc07L/Q+AiewE0j
	XWLzrBFqEGwAg4t6fpkYt6dHMEDpoKG0R1tyrMEFOXh6Q47EzThOq6LxVl8KhnOfDULOdHU/ziQ
	UiIibIj/XR+t0GPYCgKVtTsWKdm++vh3JyeiijPNeamdmabY/ZFcexsUD00sST/KQEZgmfPTFT1
	fnxkIqYlZVUFMC8eocmREynsxG1wbDLTSIFwDGZoJETs8EAcA9RXH1LtvoecpBYQh7UZOig5oeP
	Z3tCixDeOTSUOIrfGNSMUtniqpMWL9vuOR9igKuXIAbOTIjYuRLN12RrJgSK6bV6dnvMjOC3EZ0
	rw0P+MAljn688Ze/O2mhNqcFThLKGiULKkCzNSrMSW1qUmc13vnppb06I0TKPCWW0p6knONh/2e
	YM/NCA3pGd/j8rSYxWib3IaCYeKOhVOAjyCQHR1GWPrjJ7imxxgf6gPuSC3vheiwLuk1GsSwMv2
	jwhJUqFm+6mYO2PafvG+NJ6zPV2NvVA3xBgo4g==
X-Received: by 2002:a05:6000:4812:b0:4a7:9630:7b32 with SMTP id ffacd0b85a97d-4abb5518569mr71762711f8f.46.1796181371461;
        Tue, 01 Dec 2026 19:16:11 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:11 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Tyler Hicks <code@tyhicks.com>,
	ecryptfs@vger.kernel.org
Subject: [RFC PATCH v2 12/22] ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
Date: Wed,  2 Dec 2026 03:15:15 +0000
Message-ID: <20261202031533.1665444-13-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot initialise the static ecryptfs_cache_infos[]
table.

Drop the PAGE_SIZE sizes of the ecryptfs_headers and
ecryptfs_xattr_cache entries, and treat a size of 0 as PAGE_SIZE in
ecryptfs_init_kmem_caches(), where the value is known at run time.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ecryptfs/main.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/fs/ecryptfs/main.c b/fs/ecryptfs/main.c
index 5f37cddb956f..bce3250047e3 100644
--- a/fs/ecryptfs/main.c
+++ b/fs/ecryptfs/main.c
@@ -655,7 +655,7 @@ inode_info_init_once(void *vptr)
 static struct ecryptfs_cache_info {
 	struct kmem_cache **cache;
 	const char *name;
-	size_t size;
+	size_t size;	/* 0 means PAGE_SIZE */
 	slab_flags_t flags;
 	void (*ctor)(void *obj);
 } ecryptfs_cache_infos[] = {
@@ -684,12 +684,10 @@ static struct ecryptfs_cache_info {
 	{
 		.cache = &ecryptfs_header_cache,
 		.name = "ecryptfs_headers",
-		.size = PAGE_SIZE,
 	},
 	{
 		.cache = &ecryptfs_xattr_cache,
 		.name = "ecryptfs_xattr_cache",
-		.size = PAGE_SIZE,
 	},
 	{
 		.cache = &ecryptfs_key_record_cache,
@@ -744,7 +742,7 @@ static int ecryptfs_init_kmem_caches(void)
 		struct ecryptfs_cache_info *info;
 
 		info = &ecryptfs_cache_infos[i];
-		*(info->cache) = kmem_cache_create(info->name, info->size, 0,
+		*(info->cache) = kmem_cache_create(info->name, info->size ?: PAGE_SIZE, 0,
 				SLAB_HWCACHE_ALIGN | info->flags, info->ctor);
 		if (!*(info->cache)) {
 			ecryptfs_free_kmem_caches();
