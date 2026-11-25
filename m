Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795597731;
	b=lQGAEnkSs3KUgP1GEaeNY/8i5eZzUybLVw8+vTvzhfHLhSgc/GQcs/Ca5yE3TmGI1wk0
	 C3hmR2JUausLvmJScBXIFp1lE64U97Sn+rQpFT0nkzhqXvtc5StQmxz7OzQwUp8SLJSkJ
	 jqMrWf6kpQo7asdP8/X+Xpj559mDS2P+24wknMfwAuFALkzprNxjygNErqfa8O3qsBre1
	 fbQPwuhK8jTkj0MdKw62V+Yocbb8m7hHZvmFKnPUIlcXfoXBp1tLs25vicm/XAq6UEzr5
	 OBDQOKIkFfyYxGgssl9pzSnEKDGJ8yDlT5uJJDuErvz2RBlptFXuE8r3wAmDj/dZWHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795597731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KuvoUDCaIBt8E6V4M3XTLtfXIPJakzIdb85mkQY3hms=;
	b=k4/6iGSfc4G6OH1whUd0lSOfN90dbpBObjIyu9tMhzsfd4ft5NXfMzdQvIE3A3TGZEth
	 achBHNZBzzNnKeLinp7TNh8h2uHKnVc1m1ONTj3KvKMktY+KP8/8Y48n9yPw+0vxiKRGo
	 Le/GubBcP5ThM4Us+LzUZpsOct8iIiCfRyUXM+ajaMHFP4RKFuLTiPOYS7amz/aCbSr9W
	 aPZlp7PMw+CLgKFdvYMmzBOv4Ip8NlGZQQGu+Mh2uRP4SnsOKD81yW04C4M9z2TYbi8Br
	 HtTMqERvclRJJ62yVpKOVB1uLARuqBsjGj/bU8ei/Jl3oAFpWKaW/rBsybQdeX8kMkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B0B+QqJ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FE2606A338
	for <ecryptfs@vger.kernel.org>; Wed, 25 Nov 2026 09:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FE2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B0B+QqJ2
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so2042245241.1
        for <ecryptfs@vger.kernel.org>; Wed, 25 Nov 2026 01:08:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795597730; cv=none;
        d=google.com; s=arc-20260327;
        b=srxp54kzcPf4+jh62fF0BJLw3Hxd6JVwKLuJUJNIhmU79TnwyGBRxOa3xQ/X23OmVP
         D5HjvGtPFTMayifsCnTqxuexq1ddGd7V4WzIxgYlTEixbzQ9gjvmt3PZsEV9wzkXWSO0
         jwitLBaZLop3xxKywz9EihrbuWTyt07ZP/yJGHq4v2pPCFPRkJWd20gqzxPQnP5IfBww
         4t7eOBMcSEM6Z4WweWFEqf1sYCS3boBtv/FUJuQwBvYw25bYeJzH1riwklolXf7gU8pX
         vWU/QXziO5Ji9HUw43d6pK4tsBERvijufKJnB7+YKs57pDq0y46v69e0tEyFRNSvF1EA
         ff8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KuvoUDCaIBt8E6V4M3XTLtfXIPJakzIdb85mkQY3hms=;
        fh=C8Rk7hJaq7K/vxr64FRZpQXw/LoW0Wbu1cME4RMl92s=;
        b=qN75GuUQYkHK7xmVWMwk+1eBb2RqgKPSFiFMN3bTrkAVahLA5XTXRGo3iLhop8tAyu
         JsTDOnya1clWVUW5rRWuVr9jeaWjV9IXxJx6MJkHlFaTVQ2sZqGmfZj8qlXFu9516GVy
         wwc1ZIt9oSXGBXBeCgApmkOz7zWaJprbOJWHXj2P4YZOQHzzemvHo9b5WaDnNBeL++WP
         GGGQsOCw8djaARIH0Pa7wk5xlRFQZ/CCwtd8dG2l+W9DABpRG7m6in56X/cncZ7fJS/p
         GBG6HrSAjdw18NtPCTIUqykIP9UKjsi0RuyLWBxCb2NtR2nAty6vWag103v/qoZ2UNMd
         PZoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1795597730; x=1796202530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KuvoUDCaIBt8E6V4M3XTLtfXIPJakzIdb85mkQY3hms=;
        b=B0B+QqJ224yDfK8n6NfbGHOkKfTrTzZulKnsX+32ynH9lu1yFJAwYjpaPeecXr3m6v
         jo9YqNZC1giZOcSQl/j5Afhkpm50eqOuj7/Ywte3GehoVBsNYEvlM/Ea8WxiZ6/Wk5Iy
         xi6gB/82XPahdCYG/1caNHj8HV6Ktzp+ZB6dWNCsiimI7tyC6qiQ6TdQwDQ2U6I0AEwC
         JJjsunN3jqOh2SEPRpnulpZBHTNNf8hNRQ/bLepEzRZ1KSzjtpLFS39/OHs+b50nyIFT
         CmahUaJ8AcfQxnkXQnuuKdwamcfpQMaFDswEXwA0mlR3XiFFRprFiHFlxX4GF4TZ86AM
         4jLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795597730; x=1796202530;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KuvoUDCaIBt8E6V4M3XTLtfXIPJakzIdb85mkQY3hms=;
        b=itTUpsVLCvQwuTrVyvyCrb/AIhVr7+A5BHVt5L3AyxmeI9ZVM2w8qn16OBRyyYwLxN
         orZNVC/BXwgxUcc3haDaGN2FMi0h3vSWjX3Jv/Azp7f2hfj5ew6U3hj0OPP6IbSxDKCW
         FK3SBV4w/XRELq7KK5FFvZrOYJKiF08kOpH9FjEOsTFPfUuOVDsdQp+2pqLF82JBx+3o
         H2EFBen+OyDlmq6OzLKBCTgSM3wUv9rW+57nnx3KLS9u6agBFZm53V4xGJZ6K27ugtPb
         wCeTE9QaSysxJiyZBMztFXB3STeRu6NON9sdD680311qKxR/bwkv6WiCsNM5K0gpdgj5
         HEww==
X-Forwarded-Encrypted: i=1; AL+hErHaVWW5MvjsDPNIpyNBvdQroyu2+2mjCgSjsoYt/+jkMZ1ufvX7gP3s2rXo+/3yOaQS/CEQGNIGrQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/x0/faV5Rt3lOV+0j5LycPvAuSDsatLMe6hMEr7twitETDxLkO
	V9R468HpA23k9SItZ85NRmky7pxJQQz4wX2dZAuTe3hQuPycmD8vaqFk17LSOmwm6UlRRoOJiBt
	dsJYB+2pieXdXS0RZNRVK1I54hKrrc31PGHrFwVD9BhU=
X-Gm-Gg: AZFdTZf7rZnnEe9aOQ9y89LIErYK18sQh+RQSV9DYPvsfG0cisuhxyLYQCZGMQpnOkG
	dWs0yWx0bwgZDlmK09aDhz6Guha6XoZKrSxtatuXiKef0J66nMzd4AP0hlLYY93TaLOy3cA9vAr
	Nq2hI3j/1dctqZ8UCtyLseYVp9JB6AFwXvU7mO0EY0N9DsnRgvISQIbAJxnJupZoXP3RWjOXe+j
	QGwqaB2AL+h5w35ZAnUz2oowZ17Yk4oYr9ofzmXYLlTB1NsL1cBdET0z0TxTL13rsZSTgqGJVsZ
	Y5/43SXIP3Sx4XP/uV/JtlCCuIWVbwPuKf8s3MST9o5jcypqqhUVG0G6Yo89Ldzic5bKDwRzapM
	lDCUAJgFJNS4w+2atdabQiDQJJjOHegUMFzlpFct04BQJ+4joJw6tzcxEHvobpXgFIYo=
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id
 ada2fe7eead31-7d73961ffdfmr7565233137.25.1795597729498; Wed, 25 Nov 2026
 01:08:49 -0800 (PST)
X-Mailing-List: ecryptfs@vger.kernel.org
List-Id: <ecryptfs.vger.kernel.org>
List-Post: <mailto:ecryptfs@vger.kernel.org>
List-Help: <mailto:ecryptfs+help@vger.kernel.org>
List-Subscribe: <mailto:ecryptfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ecryptfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ecryptfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124195430.105522-1-alex@amutable.com> <ykuz2hhjgnfhwnh7srst3ev4yqetv5jrs3vn5idwr5jfynszax@zrbrypi5phon>
In-Reply-To: <ykuz2hhjgnfhwnh7srst3ev4yqetv5jrs3vn5idwr5jfynszax@zrbrypi5phon>
From: Alexander Mikhalitsyn <alex@amutable.com>
Date: Wed, 25 Nov 2026 10:08:36 +0100
X-Gm-Features: Aa3M54qn6h9ODGjV2IafKC2EXuw5MUKOakyqBrbUxm2h5WabcIWL6MsV22rl6GI
Message-ID: <CAL65ydQaiFfQtEcFhDUA2HbrUnAUe86m9uGVoWneh7wpLZUZ0w@mail.gmail.com>
Subject: Re: [PATCH] ecryptfs: release inode on error path in ecryptfs_lookup_interpose
To: Jan Kara <jack@suse.cz>
Cc: code@tyhicks.com, brauner@kernel.org, ecryptfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Seth Forshee <sforshee@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:02=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Tue 24-11-26 20:54:29, Alexander Mikhalitsyn wrote:
> > Currently, when ecryptfs_i_size_read() fails we only do make_bad_inode(=
)
> > which only removes the inode from a hash. So it's not getting released
> > and on umount we get "VFS: Busy inodes after unmount of ecryptfs" (see =
below).
> >
> > Let's fix it by using iget_failed() when inode is I_NEW and iput() when=
 it's not.
> >
> > This was accidentally found while working on SB_I_PSEUDO fix.
> >
> > ------------[ cut here ]------------
> > VFS: Busy inodes after unmount of ecryptfs (ecryptfs)
> > WARNING: fs/super.c:731 at generic_shutdown_super+0x117/0x1a0, CPU#11: =
umount/402
> > Modules linked in:
> > CPU: 11 UID: 0 PID: 402 Comm: umount Not tainted 7.4.0-rc1-virtme #9 PR=
EEMPT(lazy)
> > Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.16.3-debi=
an-1.16.3-2 04/01/2014
> > RIP: 0010:generic_shutdown_super+0x125/0x1a0
> > Code: 5d 5d c3 cc cc cc cc e8 19 d0 f3 ff 48 8b bb 18 01 00 00 eb d7 48=
 8d 3d a9 93 d1 01 48 8b 43 50 48 8d b3 d8 03 00 00 48 8b 10 <67> 48 0f b9 =
3a 4c 8d ab 40 05 00 00 4c 89 ef e8 17 6c b0 00 48 8b
> > RSP: 0018:ffffccc0406bbcf8 EFLAGS: 00010283
> > RAX: ffffffff87d54a20 RBX: ffff8a7bc2358800 RCX: 00000000000000b5
> > RDX: ffffffff873e7853 RSI: ffff8a7bc2358bd8 RDI: ffffffff87e52550
> > RBP: ffffccc0406bbd10 R08: ffff8a7bc235d408 R09: fffff12a00000000
> > R10: ffffccc0406bbcf0 R11: ffffffff87d209d8 R12: ffff8a7bc2358d48
> > R13: ffff8a7bc2388824 R14: 0000000000000000 R15: 0000000000000000
> > FS:  00007fd846e02840(0000) GS:ffff8a7c76af9000(0000) knlGS:00000000000=
00000
> > CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> > CR2: 00007fd84716e8e0 CR3: 00000000037d8000 CR4: 0000000000350eb0
> > Call Trace:
> >  <TASK>
> >  kill_anon_super+0x1c/0x80
> >  ecryptfs_kill_block_super+0x1a/0x50
> >  deactivate_locked_super+0x39/0xc0
> >  deactivate_super+0x47/0x60
> >  cleanup_mnt+0x3b/0x80
> >  __cleanup_mnt+0x16/0x20
> >  task_work_run+0x64/0x90
> >  exit_to_user_mode_loop+0x177/0x570
> >  do_syscall_64+0x352/0x410
> >  ? up_read+0x1f/0xe0
> >  ? schedule+0x27/0xb0
> >  ? schedule+0x27/0xb0
> >  ? schedule+0x27/0xb0
> >  ? trace_preempt_on+0x28/0x80
> >  ? schedule+0x38/0xb0
> >  ? preempt_count_sub+0x4d/0x70
> >  ? irqentry_exit+0x2e1/0x700
> >  ? exc_page_fault+0x8d/0x170
> >  ? do_syscall_64+0x33/0x410
> >  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> > RIP: 0033:0x7fd84705c1d7
> > Code: 0d 00 f7 d8 64 89 02 b8 ff ff ff ff c3 66 0f 1f 44 00 00 31 f6 e9=
 09 00 00 00 66 0f 1f 84 00 00 00 00 00 b8 a6 00 00 00 0f 05 <48> 3d 00 f0 =
ff ff 77 01 c3 48 8b 15 09 3c 0d 00 f7 d8 64 89 02 b8
> > RSP: 002b:00007ffd3839fae8 EFLAGS: 00000246 ORIG_RAX: 00000000000000a6
> > RAX: 0000000000000000 RBX: 000055b7f819dbf8 RCX: 00007fd84705c1d7
> > RDX: 0000000000000000 RSI: 0000000000000000 RDI: 000055b7f819df30
> > RBP: 0000000000000000 R08: 00007ffd3839e8d0 R09: 00000000ffffffff
> > R10: 0000000000000103 R11: 0000000000000246 R12: 00007fd8471ba26c
> > R13: 000055b7f819df30 R14: 0000000000000000 R15: 000055b7f819daf0
> >  </TASK>
> > ---[ end trace 0000000000000000 ]---
> >
> > Fixes: 3b06b3ebf441 ("eCryptfs: Fix new inode race condition")
> > Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>

Dear Jan,

>
> I can see this fix already in vfs.git as b793b0bfa631 ("ecryptfs: don't
> leak the inode when a lookup can't open the lower file").

Ugh, my bad. I've checked a next branch for ecryptfs and quickly
looked on the mailing list and didn't find it.

Sorry for the noise.

Kind regards,
Alex

>
>                                                                 Honza
>
> > ---
> >  fs/ecryptfs/inode.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/ecryptfs/inode.c b/fs/ecryptfs/inode.c
> > index 48e520960d66..3a966348a578 100644
> > --- a/fs/ecryptfs/inode.c
> > +++ b/fs/ecryptfs/inode.c
> > @@ -362,7 +362,10 @@ static struct dentry *ecryptfs_lookup_interpose(st=
ruct dentry *dentry,
> >       if (S_ISREG(inode->i_mode)) {
> >               rc =3D ecryptfs_i_size_read(dentry, inode);
> >               if (rc) {
> > -                     make_bad_inode(inode);
> > +                     if (inode_state_read_once(inode) & I_NEW)
> > +                             iget_failed(inode);
> > +                     else
> > +                             iput(inode);
> >                       return ERR_PTR(rc);
> >               }
> >       }
> > --
> > 2.47.3
> >
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
