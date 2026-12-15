Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797372154;
	b=jNxY6eJn/FqEuY4jFW3yumCzc3+Hb/cgUU3bl6EnQOulkzLsL8qQGveIfswvHPH1wH7P
	 /uCL5hxa4c3emeGikFn1W8/MfK9s5SU9eOfqFCy5ZMaoYzqQ42nQBygXIBN2pXqNjwKmd
	 C87O3Fgq4wtMvzTRoReMQLt7+MvPCqspFbeGMn8HjCWkKUe5EdzKrbbyR5OE9PYxtF2vt
	 CHQQQSPUD4t5JP8e8E4aOpELFuIAaOMi3tFHb3CvuvjdcGg3b6EjPDosRDF4xioxVDc/H
	 QYwKG/8x/R1aJFX3PWEAULiQC/jtkvEs+L0Ef2y3lhHUWG92/Vr9gx56p2OmgWvuEnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=08u5FIuBk9kTqllEUS42rfig+YoU2P2HqowXdJ6RwTY=;
	b=oSIEB3m8Eh9a5YGtrBFDXDBbd1Ey2jwEAtOgInKE9KBc8rXmBOFA1eRq5ldOcktzL/Ra
	 rnsroSwS0hHk+7ThRfn8fFsbhiQvZc8N5Mdm6o5j89ZsZ9Px5en6jJJwov1kUtUxpPXpD
	 rwSeSigzepjJQbH8J+QnP5GLkkclv0p+Opg0+LvPdA9RoYvKKqgpQxA+oncfEtqZLfI5C
	 FFuq6d6EoYZ0BC0nmLaN+NFONJOUwQ4+jEzj+Gvjznv2opIZ5IDjZ7vj+FJ9a1qiWXjqT
	 gyWEdyr5rokRiW2k2jHbB4MBtG2cGSjZDc3n5I6EvUmGUcZIktOcNLx1So4fYhcPssg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5rbe2L7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58337606A31D;
	Tue, 15 Dec 2026 22:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5rbe2L7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797372153;
	b=Hlx8IZ2GK292sowyLPlybKxjVcpbzKXQNYKE+c/Dt3AJUBHr2SaDLX4+yZEwFfwjqcnZ
	 hdFKsj6D7pnbS6UR8g+e3qrdRqq1ZZJY6H5bnQvHaLxXT90uIQimVevhSf1XNkPzLow5O
	 JlxKHMfgm9+L62SQ3voqC7az3f4dR/vIHXf+lG58KZaHvpIS/1noIn88CsFLCJdOLtAOM
	 XW8PjSV4jzJf6JBZxrWUSoUBXFDsYMzzbcJMq10o77ff1BNGCqh9K9jeMqIFpWc3KQ9/i
	 +5B8Q9vmH7Pxw/1tK5iPtYVdjsRku+TDBOzXfyNFQTgA3MkEvHoaSaNmRQHNi2lwsew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797372153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=08u5FIuBk9kTqllEUS42rfig+YoU2P2HqowXdJ6RwTY=;
	b=mmBFrBmsB008nQ+DmSuaHbMrVTpx7cnmKOIsqXmfrjPOOPi8xbxQlRLlzfvstu5RkSLg
	 wQO0TdK9Yq6fuS6pRvEJXUqcKg8tvJOw7Pc/9BFAfBW0VCGVXN2aqnPiMUaVaYQmrYim2
	 OwHwQ8VNfMLibqWCBANFoN5vAsXU9c1Cis2Wjjb4m/gFCkP/AUJ1awRzB/hyDlDSri1OV
	 S1+IxUxDq7f9gOFNKrEQjS/ghATAc10G8b8CXsy8dGIz4yPN48FXLyYVjJQLALcAi58Ag
	 v2Fqq3UbziZ+Yvrscu5BBlHgVM7SWLomNKPEG99UL0PpY7YDxo9aS/3xV44Qc4gRKng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 515171F00936;
	Tue, 15 Dec 2026 22:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372153;
	bh=08u5FIuBk9kTqllEUS42rfig+YoU2P2HqowXdJ6RwTY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=b5rbe2L7i6USbw7LnvWgFm3flZayi62zdafEdMr1lDiLptH+eADUfDOD/eSh6193p
	 McHgna9HfHY0T6xvrOzb7gqNh6uAA3vET3VZC4ZCbXmALMF9/mDMGEX0O1Lhh/+JRL
	 12eMYcQdGX6HUP+oXr+On0/lLkzuT5eI2EfdpjDCeY0wJQ1IaRr3kdb8a2fewp+K2E
	 Zlg7kJ/PUMxLb/vvjWbO0vUcthQ/VcF8dchyXWaWq0eo0E7dNbDoZuWe8XKaQhrxiS
	 2wyRs9rpfrjZf7MmzcLRavsicH2YpfGGPiupyJAiXs7gYkebTrSzaoBqS0oAq7DYZS
	 vTJ8a25F8rc9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B358054384;
	Tue, 15 Dec 2026 22:02:32 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 16:02:33 -0600
Subject: [PATCH] ecryptfs: free the key tfm when key cipher setup fails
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
Message-Id: <20261215-kbug-l3443-v1-1-d9920b737eef@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPi4IWsC/yXMSw5AMBRA0a00b6yJfny3IgY+Dw8paRGJ2Ltie
 Ab3XuDQEjrI2QUWD3K0GA8RMGiGyvTIqfUGGcpYSBHxqd57PiutFQ9Vl4lYp1WiFfhgtdjR+c2
 K8rfb6xGb7T3AfT99LOHsbgAAAA==
X-Change-ID: 20261215-kbug-l3443-03f91648a743
To: Tyler Hicks <code@tyhicks.com>
Cc: Michael Halcrow <mhalcrow@us.ibm.com>, Andrew Morton <akpm@osdl.org>, 
 ecryptfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797372152; l=1574;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=vVOwM3YTZD7UCtJF8K5ybzl6rT4OXx4Rxs2b0BYWkxs=;
 b=tOmBRRBAHViFlLwKYKZDw3RVWYo6c3p2t0FXwFsOg+HARHW7DnFihK4gR1w6hWL6rouyenFFw
 sfjWuc3w1DaAfGsVVuCEx3VQNaZsme6IsrEe4Uz6BaSmWAelLQiW5Nw
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

ecryptfs_process_key_cipher() returns with the skcipher still
allocated when crypto_skcipher_setkey() fails, for example on a mount
with an ecryptfs_key_bytes value the cipher rejects. The error path in
ecryptfs_add_new_key_tfm() frees only the ecryptfs_key_tfm container,
so each such failed mount leaks the tfm. Free it there.

Found by a static analysis tool.

Fixes: f4aad16adfb8 ("eCryptfs: add key list structure; search keyring")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/ecryptfs/crypto.o; no
  new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/ecryptfs/crypto.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ecryptfs/crypto.c b/fs/ecryptfs/crypto.c
index e67119b6029c..0aab5ef6a5fe 100644
--- a/fs/ecryptfs/crypto.c
+++ b/fs/ecryptfs/crypto.c
@@ -1520,6 +1520,7 @@ ecryptfs_add_new_key_tfm(struct ecryptfs_key_tfm **key_tfm, char *cipher_name,
 		printk(KERN_ERR "Error attempting to initialize key TFM "
 		       "cipher with name = [%s]; rc = [%d]\n",
 		       tmp_tfm->cipher_name, rc);
+		crypto_free_skcipher(tmp_tfm->key_tfm);
 		kmem_cache_free(ecryptfs_key_tfm_cache, tmp_tfm);
 		if (key_tfm)
 			(*key_tfm) = NULL;

---
base-commit: 8f6626bd6594a78f454d02b27b74a580c890cab9
change-id: 20261215-kbug-l3443-03f91648a743

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


