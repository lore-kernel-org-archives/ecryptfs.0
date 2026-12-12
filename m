Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797109803;
	b=PaVoDE0w5DxOuUt8lWujnTwJyDgD5LaN44t72Al03B5RxJs+c2gJwAQsll7q8CAINj0q
	 PXTi7H0IaIIj4TJx7seagucPCUPX7uhCt0USw8S44+WTqTko5XxdM4D8+SFZhQ35i6g/Q
	 q7CSfUN3D7TuYuhuqUMyCn/w2T/QfDD1aqNGKg797YVKiL4LmI3vNUJ2XCb8CCMumGnPl
	 DHzQ1e5taniSPKUyRS2f3/vPrWHssGTb2Opdbu6/+42ilMV/lrFmVr4iNCzYab6eO8Xjs
	 aLV6Y22IdYONsgNdoPuJxlNoU4uf/pexevcGPUveU2roEW11SbYbObUZzhQ4golL4GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109803;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=UTr5iN6DeGqYNxrH0AMivJmZ1fflP/aGO+tmVtH1ueM=;
	b=XKaoXlGue6o2/VPhDwkpkWl5z2QsNiooCZ13fr5jpwKzbA/8YywDT0OwSVjvGDaJFaTm
	 oAioFMkalUgBlUxhX0i05TH3en7Z6/E7jDsChRZWvXyxl9YnvOLPun4eImErK7TXJhysV
	 iJbdZ3Auji1zYC5pMGHKHWn3JLPoJ/4LAc1WY4lleB6tasYtqH/kllVS5+MXSfNeaVn87
	 EhdIFSqfKlGpWh9P4/Bv66U/RR/8Ub9TDn557WfzijlT5OnUwRQXdBshu/5BiOs43MXL2
	 0a5x6Kw+YQbvb05YmI/dlB++Z4S4/MndxgLTtzkISygalkgHrVpj2gDOfBPCdO1HCkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=simplelogin.com;
	spf=pass smtp.mailfrom=simplelogin.com;
	dkim=pass header.d=simplelogin.com header.i=@simplelogin.com header.a=rsa-sha256 header.s=dkim header.b=YDb+wU67;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.166
Received: from mail-200166.simplelogin.co (mail-200166.simplelogin.co [176.119.200.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D87606A31A
	for <ecryptfs@vger.kernel.org>; Sat, 12 Dec 2026 21:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=simplelogin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=simplelogin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=simplelogin.com header.i=@simplelogin.com header.a=rsa-sha256 header.s=dkim header.b=YDb+wU67
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797109795;
	cv=none; b=pfgJX7zEOIfv3QJC9TVsBAU2k11HbaCHTe3ElrtZNXeeMC6vvdPXnIAhkRswabHqzSbNOXGVx+5Zce4NMp7V9eUZEUKCWOE2ncjDyQLZPGGp9QU4RL4qqXYh2h4Yoh1RrL8zrCrJ3RVR6tBc3eE/2Q1g1MquYfWBO2/INvPflUKjNWReOgLVQvm4KS34Sc5vWOnG668e7WNZud4ACLU6PrmJgqOQ2RWY9NEpZTBvt8HIrb8jrVQ90PY0AlOI1e+z0csJYR5PaGfA2dSGMltE9vcBBggr+n3GVFa0BPDvbvtGZdkhQ7dIDwE5IzqWfs6cnVuvJbzS0ncjWm4hwTdLHA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797109795; c=relaxed/simple;
	bh=lZppf6XDPpvocUVUmQo7iS0UXVQkdmHW7w4B1lx6l5Q=;
	h=Date:Subject:From:To; b=OqlzVZWBGlAeCatlnQvmSQo94CoIt5ZpiCtfwA4zp4JPhkiZo9IiHkKAEBbPUYJ985dNoO8wQ3B4yLSwhLMk/MGuxp/TwH5o6o4ZC6dpPp4v39QKrKZ8SLfOEkD8UVaeAsyZbEajtD84kKJtSkIwHFkPs+3VGONXr01uRb+1LUHDzqXMqw8gFw8TFMJei2/TLs/pggmxTNWmm7U/iarSfDIeBjzKu/zk+4bK9t1W71QSTXTSatGBkvZ8n2hHfZsjX/0xl5EBC9MlJJCcFGRAs/dLuSIR9qXgf4QhrGdpHfeHqw4uJsvq15IkgFhcN8h/hcUkOWrlR6tmljVHTOrE0g==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=simplelogin.com;
	s=dkim; t=1797109795;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UTr5iN6DeGqYNxrH0AMivJmZ1fflP/aGO+tmVtH1ueM=;
	b=YDb+wU67gs9ruoXrQK3K2mvkwv/cEnVKe0eTTI6uIeqPrJHDffqQsw+qUMz+SREP4qsZJ5
	ji+w4bPr37BC17h5FjrZ7eQJJ4VTzgbuFR8HPXJLesaOZmWBZfGbo+VgKluVdiVvhGraL/
	HYkVxBht++aO67Fx0kLsIKD/HH4nrtU=
Date: Sat, 12 Dec 2026 21:09:48 +0000
Subject: Re: ecryptfs: stale POSIX ACL returned after set_acl (cached ACL
 never invalidated)
X-Mailing-List: ecryptfs@vger.kernel.org
List-Id: <ecryptfs.vger.kernel.org>
List-Post: <mailto:ecryptfs@vger.kernel.org>
List-Help: <mailto:ecryptfs+help@vger.kernel.org>
List-Subscribe: <mailto:ecryptfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ecryptfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ecryptfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: kernel-lists.cross193@simplelogin.com
To: ecryptfs@vger.kernel.org
Message-ID: <179710979512.8.14830287654928996563.1856489232@simplelogin.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1856489232
X-SimpleLogin-Want-Signing: yes

Hello,

ecryptfs returns a stale POSIX ACL after the ACL is changed through the
ecryptfs mount. The new ACL is enforced, but getxattr/getfacl keeps
returning the ACL that was first read. Seen on Ubuntu 6.8.0-155-generic;
the code in question is the same in v6.8 and in current mainline.

Reproduce (as the owner, in a directory on an ecryptfs mount, with a
second uid U):

  mkdir d
  getfacl d                  # first read; no entry for U
  setfacl -m u:U:rwx d       # exit 0
  getfacl d                  # still shows no entry for U
  # as U: creating a file in d succeeds, so the new ACL is in force

chmod, repeating the command and vm.drop_caches=3D2 do not refresh the
listing. The same steps on the lower ext4 filesystem behave correctly.

Cause, from reading the source: ecryptfs_get_acl() goes through
vfs_get_acl() on the lower dentry, and __get_acl() in fs/posix_acl.c
caches the result in the ecryptfs inode's i_acl / i_default_acl.
ecryptfs_set_acl() then does

  rc =3D vfs_set_acl(&nop_mnt_idmap, lower_dentry,
                   posix_acl_xattr_name(type), acl);
  if (!rc)
          fsstack_copy_attr_all(d_inode(dentry), lower_inode);

and never calls forget_cached_acl() or set_cached_acl() on the ecryptfs
inode, so the first-read ACL is returned from the cache from then on.
overlayfs avoids the same problem by setting
inode->i_acl =3D inode->i_default_acl =3D ACL_DONT_CACHE in ovl_fill_inode(=
).

Practical effect: setfacl(1) reads the current ACL, applies the change,
and skips the setxattr when the result equals what it read. With a stale
read, a request that happens to match the stale ACL is silently dropped
(exit 0, no setxattr in strace), both for granting and for removing
access, and entries not named in the command are rewritten from the
stale copy. So a later "remove access for U" can be a no-op while U
still has access.

Suggested fix: either mark ecryptfs inodes ACL_DONT_CACHE at inode
setup, as overlayfs does, or call forget_cached_acl(d_inode(dentry),
type) in ecryptfs_set_acl() after a successful vfs_set_acl(). I can test
a patch.

Thanks,
Mike Sizemore


