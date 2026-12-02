Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181339;
	b=BOCksoRWlWCJkAGHOTq5VK1V18zTntN2CDdYkxP17tbs+7rjwKYhw4cymaCpwKIZiRlw
	 /2pQ9kDpABojTZUYgAMV8x6aPuUOyGkp+EMEHBIIM/xtUzhQEH0mXf8kJi4WXNZzu1C+2
	 8X1HjPzINbVYjygSjuwQg9JQt48vPnkGh4gz45nqSkk2JKAI2rUjCF9kyU1hD3iXF0Aij
	 hJxrdsU4IFHIVSDhKvQMWsfHhaGtu7WfhqqOxjXk/bjS+mUuIGFX7tIUcCQAxPpYpfqEd
	 LsrUqtW+jcnD3jAKgukzdLXxnUZyw6ThUkrY+bShIjtLcmGbQjkAcGLsmxKVkryHrdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	b=uT9rUPNO5BJwQ3LXu8KkdjjQBhSoYZRBAIVYZl1kotpBV8GMl16Z5P6XEU05+GgYk/uN
	 s83/sPXvgNm+Em6xDX/I+hg0yvJMKvKhrdZif4DH0+U1BwV91V6AsikuWiyhue41wyklw
	 R5nYLK4FXl+ehUGcIohCU2PzpwQcnK6GX3v8hjr4CyOtAaJWbhwwxCMGbWE+vvCob63Mx
	 zF9OINZvQgeoN9bQBb/RRSPn15W/4So92VUqyWURQWHeRPjWmbHnCedFQm9Ieu6Boy+Vw
	 eZUAMXPJJBfg2iMBpTQNmwb+hrp6AJQRYgxwc+PtoHXpe2eztdm7B2diaKOqNefqirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSh4IV9k;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0334F606A31A
	for <ecryptfs@vger.kernel.org>; Wed,  2 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0334F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSh4IV9k
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dee593f18so11920039f8f.3
        for <ecryptfs@vger.kernel.org>; Tue, 01 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=jSh4IV9kw1rQqLhnlXNK+HgI8y6TD7OwBREQqZGHhLF1W3/qH3Y7rqp5gsAyGwm5Qd
         FRJh6IHACbcFkx0XtLVWcOqvNhIuXGuHZ6eRqMm6HmcnFrL6Sjn9RjmSyXHjnhCYXWhQ
         oryWIJXJtNsb+SLff0DUnWZQw8Ozc+NcIr2i50GviYZ08hKbtaYAAmAeX9VPOua0bOui
         9D6Hjux+We0LrZwSDZi5pbbsYFbYwkwWwsfkK87opJnarGlFUcJ2mj54/IF+z+U6QAWL
         LvW8FTsu/2yz7w8Y8tEoU569gL8KD0QOM6rZ/uHL+OFkMuApmfD1tcYHYQS9e2H24oa/
         rmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=SCyJz9IcoQPy29KX9bLbZUNZTzfPgWnkjVjhntuzSTJZYE/I9+0xXhUTarnxScvDKk
         EhqZf7w7jOXNVKTQZbNbLP8gFscsqtRKmktuCAjIBZVmcd2o9DwWnyXVKq2BVtRkuYwB
         CptVq/V7mnl+DHDWDmDE7ZSrWhI/giNLI9JaeUsFFi6Och5FziLUzPXL1ioq54HOOOd4
         cTLOQ0yeb1jpenfe+4jh73gHY9fkRlbZhJgUl+Wd8OM3Ig89M5gfgV8xb5/67RuhcKz9
         2pWj3R1lvorvRl9yeSYpbA7VwQQ+xSoUxSGW7xatmLQ25CtcZ7TfBl7Z8Uf3QVwPsjv9
         aOhQ==
X-Forwarded-Encrypted: i=1; AL+hErHh7sduyHtW8U1FNf7WEdqTh3PBnWTHPS1ufgMd737kotsD+f4z+pKBbLVMQBn/VTJPdGeWTr5sJA==@vger.kernel.org
X-Gm-Message-State: APuU4Z89jXptiauR2FRrwiU8vQV5Fo3Af38TrB2GH+xDZhQD1uHBhQN3
	429dTaWGwwmXm8GYROkNUr44er7dGS4p9cTrgcVxijNArwY89usKwmHG
X-Gm-Gg: AZFdTZd68j17pLECQ9Xl+ny4w1PLOCaAmhYvku5fkxzcFOU3i3uNaBDUzBks5yYkU5/
	tlwcUXoC0rgerd15KEPV8irad+C0IZOvrcG3eZxNF4ChjXClimGmnEyCXIxlhv7zKi+AtSwROx7
	pRUY7Jltch6VUh9SIEPhh3mEn40vY+cxMRRq3sd4+5AJcLyYU4Oar1T5OKocunNYlzl20+6gunH
	m0MUmXPQz+vftkXR6X+ZTIAjKATX+GQ/1081h/sado5oPUTLCqaeckMe7nUS5zWB0tWsRiGZqo0
	BuSoji1LW+bp40EmKs5k+L5iDASmUER1TAyi7yY1E3vQhEg0iC77ra5mVTnGTVsjhdkV+eXKpAY
	bmXr4oz4WU5nC/eRsc9Fx47rS4uF6VU1gMuwhnJ5T8r/Wv1R9a2vdyVYqjB1Qgz9XGuhedv9cvr
	n2vi9GRQ4ArQE4+A8EQIYm3UpJmSzIr3qEGWlXdPZ0i/lKGJFObO3TFLytQripXqgljCtj4CJ5/
	MHR2iWCkDJLf7dQvD42jz8OSCBWr5eIi3HW44yn7LNJhztoh/vhyHzCZpoopHn3kUD8W0YdwXZ/
	7Hts3NzsAso/9h6VlRQIcnq92BoYwKJkRD3Y7A==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays

