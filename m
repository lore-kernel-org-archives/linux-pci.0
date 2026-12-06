Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574716;
	b=ixkjpJQ3hDtNYnWjwbvFdQrs86kNT/ML+fbhLoUhp8WnZKQLWv1UUKl8yLDFTLw3oNtp
	 tWcPLtrsrSAwrmohkc3Tfo848t7TnnmKTmli/q1jwJ3EbM/8LvPMC8XqkMnQmXrT4Wc3D
	 /JqiTM6KEMsZ87QFyazYvPbRaLXFCNvHXXRW4631+acraXLylS4YO4WEs1k1hwgI3zwpa
	 09lF+ku7+RTqwp3wWacGZyHGcwdmavpTfbSfSwtwGD9xhfbJLPdxttDBCgUsuogLcS/6h
	 lvyMLoNqZqpsYQigC58MIv6UIYXo0kKbdK0IFz4NEo1bQL8h0GNwXH4pUx+c2klovag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2xD6zN0y2MbPhDfogyU+7TKK+JovY4OKf2L+o9M8b+s=;
	b=TPXsqYaNGPqQ4qGrX9CMzjJotWbys2UhtgiFpIXrzR6cVtXyAkVs7fHCgN3Oud/xT2/3
	 Glf5bFKKA+QWaGhgj3GeB9rz8waPwdSB+Fd3w0uiDOKI20RdJ3uHpx4B2haUgCxN1LWP5
	 KwZg7KgnDmOPPG+squ3nL65DxdUc2WiC4DV7cUxXbUB99UV4lmr3vLV6c/X2WLGHOGXu+
	 /iMdw87/AyaXX/x2dIKGCsdgivghYnCEJ7Q4FOmnbTo7R0545SHH5XrtsLoVyonuPmluM
	 YOWOOOt5C4gDDsjUswfTn9kkmFTgKKfAbCcSJcWirhx/LHIu6vXYzt7booh/MOjvB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/8dCPaU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D311D606A32F
	for <linux-pci@vger.kernel.org>; Sun,  6 Dec 2026 16:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/8dCPaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C16D1F00A07;
	Sun,  6 Dec 2026 16:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574716;
	bh=2xD6zN0y2MbPhDfogyU+7TKK+JovY4OKf2L+o9M8b+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/8dCPaU5rSDVCK95WXf9cytZOWUfs2J5V50FjiA8q2DO7GCkzbyI97+LaYtHxlO2
	 Ggq7+afdfcPFFTI/iAYcd+t6OX6VdgCfjnoOrdpWfCCbtl3zknIaw735Ac4t4AdYai
	 Ef3PoH95OBbPDAF34MWPWl0FfQoEF9BglY8ZVS8DUWSxCgSJxxyGlJDzUgBhCeO5XD
	 5K+C4k76tHWFKYbqJRzuODIgHW5YnlkVqMuVXRHZIgkuL58f9F7RDN8XdAGJ8weUU9
	 lHST6LjvwGmDoUDSoR05B9itvtxjyPVd3kkfM+q5e0qA/SMqLyxuXFMx79v3qpRPkd
	 b2gxBeGJnKGrA==
Message-ID: <sashiko-outbox-252542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI/VGA: Serialize per-file resource counters and
 target publication
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261206161608.55780-1-zhaogongyi@bytedance.com>
References: <20261206161608.55780-1-zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:31:55 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> Concurrent unlocks on the same file can both pass the zero check and
> underflow a resource counter. On close, vga_arb_release() can then loop
> over the inflated count with interrupts disabled. Syzkaller reported an
> RCU stall in this loop:
>=20
>   __sanitizer_cov_trace_pc+0xc/0x70
>   vga_arb_release+0x1a2/0x330
>=20
> Use priv->lock to serialize counter updates, including the zero checks
> and decrements in unlock. Drop vga_user_lock after unlinking the file,
> since final release has exclusive access to its counters.
>=20
> Initialize the card slot and publish priv->target under the same lock
> so slot initialization cannot race with counter updates. Keep the old
> target if the card table is full. In unlock, read the target and find
> its slot in the same critical section as the counter update. Take a
> target snapshot under priv->lock for read, lock, trylock and decodes.
> Keep the VGA arbiter calls outside the per-file lock.
>=20
> Fixes: deb2d2ecd43d ("PCI/GPU: implement VGA arbitration on Linux")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206161608.5578=
0-1-zhaogongyi@bytedance.com?part=3D1
