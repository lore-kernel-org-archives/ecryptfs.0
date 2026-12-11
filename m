Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008381;
	b=3AJ+8h01PIpFATkxFSblgb303mgz3ORFH7dvas3UGgyUzu+uRKrTe5sJQSBdAka+WYlH
	 gPlQU8rbefZ7IWOIK5tDcRRedGsk59U3PPVAS71GycL9oVrQqKttnLnfUzcZptmuq+eXj
	 1D+et1f+3wsMc/FKwZ33NXC2crtj2C3SH2MWKKPC4sFVIHELRYl1Ze4ev8Yk1SG4wEkwT
	 1ep0hsR1ZKUem7p6ocOnjMy1zyLz9bfgh+fBSDg26I6dQ2Np4HHtC2r22j1LGZ08jG7xA
	 KhgqTBOrB2dXDUZJvx4Rsgu/92O8xh0oAoBY8OsB0fjPloCLCq46cVT9ko1EnuGttiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008381;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=CKI9sMZc/svmJD3esRp3/fJUSNGWfic/2s18lRXImUA=;
	b=KGhcmFkjYM4l+m6FCKiIJXB2ZzAzK/zVDbNis1bdMyIjgJf48F+CFTI0R4WCqsC4SAoN
	 KBAo6y3yWP1Jdq6c4W0jbMbANPEerDOYvIsH6vHlzfQg8SqyuNzOqCr3r59hu+8WilFYG
	 57rZoSp/aJyT2UQZjgEN4btrXmAYD10P0faH3N2oZ5upAn5gyGF2A7kRD4t9eNlXQgq/v
	 rE61zg1GvXhugNJitVHWPmtqLEbmjfZMxUUNUsw4h/CPpiQusJh6SmJ3TtmbH5rRQCErQ
	 qFDkUMk8ZjGQOLL8Mn16c55caEQKpgFYlAwbKb//ZV0D1SfSQDM0E1S/SOpNY0sJ5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FidLcF01;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1524F606A31A;
	Fri, 11 Dec 2026 16:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FidLcF01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D101F01562;
	Fri, 11 Dec 2026 16:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008380;
	bh=CKI9sMZc/svmJD3esRp3/fJUSNGWfic/2s18lRXImUA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FidLcF01hWuAB1LZuV4/YkoEjukS10WbZR4Hc5nUhRVto1aaZSUKeE+k9PlQYuIC0
	 q3Z+19u4fE7LDaC6JbMjnvdgXZqdNlFZqjD3IbIkfDIvCS6ZWlYcTu6Zik+Hd2ALMZ
	 Sm18WeIgE6B9ry25XFCIp9qRFfu496YxwyzyFXLefo8vAcyhsXRe4XNp1Pbn1iRmJG
	 yS3Wr8qIobzYBouCtB1hkB/SugIJAaDb8Fg4oa+we9Vdqzs227LbdElyHzSpZo4aSt
	 FewORHTWgwNDgBR7Qa5nCiLBtuxuWih3HhyEAdPWTIAPd5LqyAP+sb0E9v57DHBLNI
	 YfMLF56Nw3FDg==
From: Christian Brauner <brauner@kernel.org>
To: Tyler Hicks <code@hicks.com>, Thorsten Blum <blum@kernel.org>, 
 Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: ecryptfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261201132556.11138-1-drifabdelmalekmohamedsaid@gmail.com>
References: <20261201132556.11138-1-drifabdelmalekmohamedsaid@gmail.com>
Subject: Re: [PATCH] ecryptfs: freeze protection fixes for ecryptfs
Message-Id: <20261211-sardinen-gaukeln-haufen-b02fd505023a@brauner>
Date: Fri, 11 Dec 2026 17:59:37 +0100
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

On Tue, 01 Dec 2026 14:25:56 +0100, Drif Abdelmalek Mohamed Said wrote:
> The VFS only takes freeze protection on the eCryptfs superblock.
> Operations like mkdir, rename and chmod can still change the lower
> filesystem while it is frozen. On ext4 this can trigger a warning in
> ext4_journal_check_start().
> 
> Add helpers to take and drop write access on the lower mount. Take it
> before locking the lower inodes and drop it after unlocking.
> 
> [...]

Applied to the vfs-7.5.ecryptfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.ecryptfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.ecryptfs

[1/1] ecryptfs: freeze protection fixes for ecryptfs
      https://git.kernel.org/vfs/vfs/c/ce535cf83a88

