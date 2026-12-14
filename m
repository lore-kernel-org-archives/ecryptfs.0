Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237784;
	b=koTE/2IQsZHyxBXRWH6aJJVyVprjPPP9+s83EkYQCBXOcrg5beCaUuWYyLh1ykjbCzw6
	 DtlJtLF1hlU3LfCamnID40E4uvLHBf2ytXe80v/FHGxuX9T2cMU+Jg2D1LTgPqIcdC75z
	 udr8JggyAUXaGGgzR0cJXIJ1GPh3qxsI9mz9Hbhw3FgU7DIUh7j1aRi3AwCPx6O0lfj8S
	 g1EllFPBliqfQ3MHxP02OtygGHlWbI8XnlTRkrq4Z4ZWWYZ95wIkm0f2P8MDJDRvB+Kbr
	 K1QPOzIDGFSoxlAHK/SKwiJjm9NfoJE3YuUvoY4nFyrIFsU0gHquwH0qBBUC4oTICTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237784;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=vkEPOuTr5RUTP7jOuN/5MQAgo/a46DKiUuxwbkRFcv4=;
	b=fKXZRZEpq1otdA2i0j5unMNlzIPV52zxXIQTCgjehLF+zaN9mPB1jazTcABwGAVBadm6
	 Xh2YrvMGt6fAT0ZUI/sl6jbq+ax7T5FmriVi+X33e0baFd2J/VhJG8KwfMy14J7jJM9/0
	 Sc05m/wTNMc3mwTpBX7/QLM2zJDW5KP5HGAaN9kYE6cRcvT5+roPDufUDkgY96a7xGL/l
	 0/QgaVEenig5EmU48zbbizq0PM1mc3vBcgN7+DiEzni5DcQt9wuDzycaHIoLO+BQY5s41
	 /xLf69HCMibXzxsE5dPc7gE2T0t9ehagsDNwxelbQdnxarwNxNCXVqmaU/t6Q4k/Ekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGqGwCGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C6C606A31D;
	Mon, 14 Dec 2026 08:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGqGwCGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51221F00936;
	Mon, 14 Dec 2026 08:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237784;
	bh=vkEPOuTr5RUTP7jOuN/5MQAgo/a46DKiUuxwbkRFcv4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dGqGwCGPQGlc8ZjRjeM081TlWRWsoaYF0/LzFU056wgSWyQwuD39Krhh6s4ol19Aq
	 6M6g5ZqFsWf6A3+NFMu1ulKbRv3uuILrPnHZD+UvPp8CL/85zJSy31Ft7Oox7XpUQ8
	 dI85O8zTiQfPSYOhwW5oiHLFWFcnFFhnk9/Se3DKgVsz4KHNibB555eLMnwTnHvoAN
	 b8Qjp13+D4OoklihdFaoD1rAcIGCsXpfl9u5hWOn8N1CKs8lDyRLRcUyOCIdB+pMq6
	 UDNjCjSQHQkyTvZ30pAL0Oxg6xXm36NHMFwDMjJNxShhr91KJMhM7NKS6Zi1yMEClK
	 tUgms48xEDCgA==
From: Christian Brauner <brauner@kernel.org>
To: code@tyhicks.com, Alexander Mikhalitsyn <alex@amutable.com>
Cc: ecryptfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 =?utf-8?q?Frank_Hsiao_=E8=95=AD=E6=B3=95=E5=AE=A3?= <frankhsiao@qnap.com>, 
 Thorsten Blum <blum@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261124195315.105369-1-alex@amutable.com>
References: <20261124195315.105369-1-alex@amutable.com>
Subject: Re: [PATCH] ecryptfs: refuse pseudo filesystems as a source
Message-Id: <20261214-belustigen-jenseits-ansichten-a7c039ab0604@brauner>
Date: Mon, 14 Dec 2026 09:43:00 +0100
X-Mailing-List: ecryptfs@vger.kernel.org
List-Id: <ecryptfs.vger.kernel.org>
List-Post: <mailto:ecryptfs@vger.kernel.org>
List-Help: <mailto:ecryptfs+help@vger.kernel.org>
List-Subscribe: <mailto:ecryptfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ecryptfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ecryptfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Tue, 24 Nov 2026 20:53:14 +0100, Alexander Mikhalitsyn wrote:
> We shouldn't allow pseudo filesystems to be used as a data layer
> for ecryptfs the same way as we have forbidden this in many other
> places like loop, erofs, nvmet and acct [1].

Applied to the vfs-7.5.lookup branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.lookup branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.lookup

[1/1] ecryptfs: refuse pseudo filesystems as a source
      https://git.kernel.org/vfs/vfs/c/b995f0935b59

