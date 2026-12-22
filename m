Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797948579;
	b=CTVAewekP+iqANPVQ0Ox8Ti9E+F9IGn9ZLGCRUqNz+6eU9DE1GRcFiuiWfCGa9ZUuVFd
	 KTAdmgDObq4zm0JHdWNoO1/+hrZhg3pw7Y2ZPhOyKIbNfTTazFGUpYpVLLoth44A00orV
	 7POkqlcyGx0HF4HpFg7zTZYFELsqieWl1waRCMwfvQ57A75UHbNRDS2DBS/8Ls4B5sZmh
	 iBis9TV34/hIruKSS/Ljy6gAqReFYCSO3ZxF+mRrwXDZ9zAQRih+f0eSWhRFhLQh6nrw4
	 Rr9O3tBYXWBU0fxJmMPyt8SWUwn9AwFwgv6dxK8RhdX3WS0PGqhfXAVapJIuEXO/dJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:In-Reply-To:References:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
	b=yFzAf+YbWRVjoG60SkTNXN5KoUSP89knb8NHOjZSuD90HeUSkPuN60KWWta/tat93PmL
	 6B5Fe1O8rpH3cPqyvAtH+opoHyueuR+zMufzb3hm0Zyy8RVrXFQr/T1XvCIWIyzuz364/
	 BncoKGTVWdJxnX9WkKN2nCYPwXFqcTlqm/ANoQ9Nk86AUWI0qgOHO6n7TmDDcoWyR77N8
	 I53kdI+6hKy+bN1l7XbdQmxgXQX7YjpHi/uRLb+X54uXjoUvJAPhouilUSWbkrWhjTJjH
	 TQJKuptEzL9eOIP6F1zZsAVDdzh+tqVNw/C6eOp4jzGeLj6Ygh3fzetUrfS8nIyYQXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8iNbByW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71C5606A33C
	for <ecryptfs@vger.kernel.org>; Tue, 22 Dec 2026 14:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D71C5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8iNbByW
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681fc996204so809817d50.0
        for <ecryptfs@vger.kernel.org>; Tue, 22 Dec 2026 06:09:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797948578; cv=none;
        d=google.com; s=arc-20260327;
        b=PZYQocYv+ZCWnTwI9SY4yCDnYHBQqII9BpPMQHMPEvOJD25kPbgIWI4Kgq63fbL94Q
         6xdzIEEsTcQCp/7B9NkCag1o9f6vdFGEvq0RSqqRGaIzdQTslAIPS9JBt+fC56vpoA8O
         WbCU2BT1iMsfhDOYzzJ/9+8FzPy27uDw5LkXogNRXTyucUe+SISNB+q4b5WuzQoerrIj
         WUKGTgI54F2Bb1uP+lsJdEz0Sx22qQCowzsD2EYf3vrK2nHlS6iSidEG5u5AKZ9DWoQ6
         xEU3YX1l9EJe8mo8QurPUcdXy96VE1cZVX+rUoDgFqilWn36NjmUmKPbzY+rHLIV1ZET
         EXZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
        fh=VZIsjlek2ZNvd+GjJ4kIPtBls8/G+zGcXejeEwKpGYk=;
        b=JQXjhKI8YTLUkeS4hstXWrEybjGWPfWAZzhgTR2FmWoPkJj3IcMtmbwoftx3YZ6Sgp
         nt4cYMqlTOmB6ZcgUd5de+QTSRp5Im6BWAMaxmQ+XKOkObtcXS+l8iBTduO1i4Hd5CrP
         B6QEafWcFeXqujYI9+vi/TXbXdvAXyH6I6/eIX5v3A5o2083pRgvsVkmYe6sYz6koFCz
         64xVfCJYNCnfPvf08Ju4ux/e41A4yaccQ01mNsDO3h++64P8a7kyirvjf6QjQetbnKwS
         acCA5UCPYuYaw40vh9PKP2iGXTsYRZLF8hTFJez7uxi9729EaJEwbOIf7KplPjE/TGS0
         ifLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948578; x=1798553378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
        b=z8iNbByWqwjCkcArFdvwAK6eSD3EcV//kFjPMHGT3lbVM88IPmbCp+EMJLOvIVF8fi
         biUpWxfJBgE5Z/6++UQ55QolMB1uWzw9vk9xPl9CFvo29cBCt7yfQRKIcgciiEcX7skD
         nP3o599xrVcIuvTLQ6fU0y+PvsobF1PxCESRFFX7Fz00IYupRKn6Ctgy45QLIUmDPhMW
         luqaeQMSKWz7IkJpmvLUv+Pmo23zGl/5AAzMvEvwcfpx43JQqxpRa2U7keVCUY7g47NZ
         nB/GcrcMS6YQ5Tu0pfla2qi90omM92yQS/MqVeSipMiM/FQ1aS/yTwwJJNeQhLICXhLp
         Gw3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948578; x=1798553378;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oKSEWZaQhdPujkycH52yOhVapcRSybMyd8MrpuZxJSU=;
        b=acmr4LEL+D1nTh+jYetVqkfUIJxj9imIUXrZsQy76B7kD3SnKOcXnwNIfIPrDSIVJP
         C4p1p7zTsVHBh/3FP7MAAc1ctWu0mE7SBsD1DOGrWZ8tbak+vx5SOTqK5ZB/IwR98skj
         4rrd253av1NZtzU1OaNLM3F8Ny0Nf/NSNt5ot13LrkCQws+EdAnRV10Ty0HmAXu7FFVb
         Y1IiE4tkbA8GX+D5TTUsNXw9zFgJbU0CQbRUOdc+iJ66mEaZ3jxVdvkw5Id5NX2daBEE
         8daL+23bdMoaBrIW2GBU/E/ez0d7DnOOvBAnm7JP0wgPG+Jatzw+Qqo0rqzmD4s3L7bD
         fwxQ==
X-Gm-Message-State: AB4q+uGEIlF+50anUEZrIfMTN8V0chv/8cY2dGP2+oey6WuPYowW1GkO
	e4Nr1lz+1H4E9Wf8/Qte1TSG49cLLWS90I0OMG/EBWs10wIaeEd24pFrxZa9YIQj4rgAKwJBs3D
	4/08qsSzInRvtZXA69HkYW7ZopKYLxoA=
X-Gm-Gg: AZFdTZf+YTbtnVzBJ1KutiH2GsczeLTe8uenRh6bV6JZbktcwVDPs6+pOBbfgeJXJ8n
	CYkkRCaMOwT0BCQrhIgJYsUuwtBz+G0yzC7sKPmhtI6Um5eCYcVtY9ok3rQBf1C64X8W4TJSM7y
	+KchThGGAPSHgQ6oyE980bbuFHm6AFvsvnqHHr2sqeIGx8pjuF+c6VSV3zN1uNRnH2etKlkfEPk
	fANPWMcY2AAOGWgX4QYvsYfovJki1uQrIkqA6cZCH2sZ6MSJS5q1p6XyxreCVaSCMuiSDzoeU1H
	fI95GwqambNB6cRMziOs6faROrjbyAKP71uJn7LVrRT+5nVRL3rjrGgA0jz6I0Z+Hfgpg4j5uCH
	rR7IUw3hg9zyVWwJ/cCE5K8QKBK1BpXpXdVANH1no7OAHPkTiO9D+Nge8YWjR47oGPyPeelvJBB
	PUbw==
X-Received: by 2002:a05:690e:b88:b0:680:c934:283b with SMTP id
 956f58d0204a3-6820eb7d6d5mr873679d50.92.1797948577826; Tue, 22 Dec 2026
 06:09:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 22 Dec 2026 06:09:36 -0800
In-Reply-To: <CAOCJsgwxy9tYUuaP1jjjo=BfiqG-iGfTgL=E3530Oz01MX6jcA@mail.gmail.com>
References: <CAOCJsgwxy9tYUuaP1jjjo=BfiqG-iGfTgL=E3530Oz01MX6jcA@mail.gmail.com>
X-Mailing-List: ecryptfs@vger.kernel.org
List-Id: <ecryptfs.vger.kernel.org>
List-Post: <mailto:ecryptfs@vger.kernel.org>
List-Help: <mailto:ecryptfs+help@vger.kernel.org>
List-Subscribe: <mailto:ecryptfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ecryptfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ecryptfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jyothi Bommisetty <jyothi.b09052007@gmail.com>
Date: Tue, 22 Dec 2026 06:09:36 -0800
X-Gm-Features: Aa3M54qunHCzNzxj9AqYedRXO7tz4ZfIcl5QjgM5aHDMApfUda1I62ekH0cj5I8
Message-ID: <CAOCJsgz0-9_PdCm1Fp4n_gJ-_zgvL2f62vxoiZbHfCnkA9vqmg@mail.gmail.com>
Subject: Re: [PATCH] ecryptfs: fix use-after-free in mount cleanup
To: code@tyhicks.com
Cc: ecryptfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+baa24e4b7e349e388442@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tyler,

Just a gentle follow-up on my patch addressing the use-after-free in
the eCryptfs mount cleanup path.

The proposed fix handles the ownership transfer of the filesystem=E2=80=99s
private data after sget_fc() succeeds. I validated the patch locally
using QEMU, KASAN, and fault injection, including the affected
super_setup_bdi() failure path.

I would appreciate any feedback when you have time to review it.
Please let me know if any changes or additional testing are needed.

Thank you for your time and consideration.

Best regards,

Jyothi Bommisetty

On Fri, 20 Nov 2026 10:47:38 +0530, Jyothi Bommisetty
<jyothi.b09052007@gmail.com> wrote:
> When sget_fc() succeeds, it transfers ownership of fc->s_fs_info
> to the superblock and clears the filesystem context pointer.
>
> However, ecryptfs_get_tree() retains a local pointer to the same
> ecryptfs_sb_info. If super_setup_bdi() fails, deactivate_locked_super()
> can destroy the superblock and free this private data.
>
> The subsequent error cleanup then accesses the stale local pointer,
> resulting in a use-after-free.
>
> Clear the local sbi pointer immediately after sget_fc() succeeds,
> so the error cleanup does not access memory owned and freed by
> the superblock. Also remove the redundant call to
> ecryptfs_set_superblock_private(), since sget_fc() already assigns
> the superblock's private data.
>
> Fixes: 2ccde7c631f9 ("Clean ecryptfs ->get_sb() up")
> Reported-by: syzbot+baa24e4b7e349e388442@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dbaa24e4b7e349e388442
> Signed-off-by: Jyothi Bommisetty <jyothi.b09052007@gmail.com>
> ---
> fs/ecryptfs/main.c | 8 +++-----
> 1 file changed, 3 insertions(+), 5 deletions(-)
>
> diff --git a/fs/ecryptfs/main.c b/fs/ecryptfs/main.c
> index 5f37cddb9..bfc125462 100644
> --- a/fs/ecryptfs/main.c
> +++ b/fs/ecryptfs/main.c
> @@ -468,14 +468,12 @@ static int ecryptfs_get_tree(struct fs_context *fc)
> goto out;
> }
>
> + /* sget_fc() transfers ownership of sbi to the superblock */
> + sbi =3D NULL;
> +
> rc =3D super_setup_bdi(s);
> if (rc)
> goto out1;
> -
> - ecryptfs_set_superblock_private(s, sbi);
> -
> - /* ->kill_sb() will take care of sbi after that point */
> - sbi =3D NULL;
> s->s_op =3D &ecryptfs_sops;
> s->s_xattr =3D ecryptfs_xattr_handlers;
> set_default_d_op(s, &ecryptfs_dops);
> --
> 2.56.0
