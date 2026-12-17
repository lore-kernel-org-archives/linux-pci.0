Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546210;
	b=kaF1/ekSE6PzWA9FMee0XktyysePHxyDD82tz/4y1AxN5vpyhygi+AGUAevPc8NqBADb
	 Yw2ZpPEkD/gzMVGRaEyKkh9YQw76DPucpdCeyakLgRc/DgjZiBGgZROWnbdKOX+f795dQ
	 SBZE5/EKfLCCN8KUsp023Tx1z3KW5CU5fTFOXbGgpfrERxnmoDPCCFUhnXplaagYno2g2
	 IaGsLm7lLWJfPYCQXOkAL5eSgxarToYX+QuCDGg0EaAR1UEg9rFnFKvFkEd33YZgMFMiJ
	 LnfHVFyY48V3aR5zVolUN12G+dWqLXrjAvxvGcsqSR9FJhW3GTL7sVVoLiY4uSAhFTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0ZZJL0QcgD/4WCvieN+Y1m0vGNABIydE63TI3NhxBYk=;
	b=aCW9WvNEG6o2Er8W/ls/X0lGteaMncRhTCmhZSMIT2xZLf39Tr7CZXwlru+21UgarW9a
	 dCfkjWQQzTruf0Sw/sLEfjct63jZ7f9xcH8zFc1WdO8BPjXVS+vT51mvfpz0XkVeljS9r
	 EhogtRzBimDGk62dgBOLo9D8fKWVVLYf1pCQmUJ9fFuiIKP2QdMcC8NoWWVg4kiIc6/A1
	 RP/BVM5LwxO7Jes4xs3ziCL1l2WP/6KSXRYb97eOa5bt1HVxWKPzkY/Gzhb58q5LJdO8g
	 jONGrgs6hJu2cQa0WLPHLX2sIn/wFdE+7jSr/86gA4LIwyAkDDkCjyDE7dP04qDkavA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beriDA6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F79606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 22:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beriDA6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226331F000D9;
	Thu, 17 Dec 2026 22:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546210;
	bh=0ZZJL0QcgD/4WCvieN+Y1m0vGNABIydE63TI3NhxBYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=beriDA6KImcDja+zqa4dueYS+0FAP2iv0JP4laf7jhcb04ie2sUlIwHFVyBh/YrRm
	 2RTzx7DBFpuaG9SNd8uH5ZJiKYZaCQfmGFN4wVfFY+tqwp5jAojGdryujkqZR4YL11
	 HHr1wBrVOMIAptkbF9BKw2gYpJk7fuzjLyyvxwztlesQSta8pc0SuqEB2e0DyatUZy
	 TUvqEX2yD/dlalsfBPlDyKpYKN4M4Ej3cZl3xNq+Z8yBhX2Lr2ItaKQY09ShbG+AXG
	 VM1YPW0SUfizYOAxdLZNMygdz4tYHDMTZqSxxsfnNk/t9U/zTEVH/wPhV+PQECrSqf
	 MkmjxB2YXVtiA==
Message-ID: <sashiko-outbox-276322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: Keep first-pass assignments when only optional
 resources fail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217221320.2220719-1-rathodpriyank@google.com>
References: <20261217221320.2220719-1-rathodpriyank@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:23:29 +0000

> In __assign_resources_sorted(), the early-exit check when only optional
> resources fail in pass 1 is gated on list_empty(realloc_head).  Because
> optional resources (SR-IOV VF BARs, disabled Expansion ROMs, and bridge
> windows with add_size) populate realloc_head, an optional failure falls
> through to release assigned resources and repack them in LIFO order via
> reassign_resources_sorted(), fragmenting tight windows and causing
> unrelated VF BAR assignments to fail with -ENOMEM.
>=20
> - Track whether pass 1 applied realloc_head and restore unassigned
>   save_head entries before inspecting failures so purely optional bridge
>   windows return to size 0 for pci_resource_is_optional().
> - Take the early-exit path whenever pass 1 applied realloc_head and no
>   required resource failed, removing only this bus's entries from
>   realloc_head.
> - When falling through after pass 1 applied realloc_head, compute
>   fail_type from required failures only and drop unaffected unassigned
>   optional resources from realloc_head.
>=20
> Fixes: 2499f5348431 ("PCI: Rework optional resource handling")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217221320.2220=
719-1-rathodpriyank@google.com?part=3D1
