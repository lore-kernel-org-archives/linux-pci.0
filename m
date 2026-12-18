Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567003;
	b=zUDiUk4Z1duQ69uNu1afoOzeZQrTCCzMRxLab6ghj4D/QHivv/lVlL9fGjX4S6C/bIKm
	 LOFQ+uAo5HSmfvarW5NyRsZJZpxPeWQ8hb45jlOvgpvBiYt/vL2248LJOgL8PYB1ZlIDZ
	 h/rdpC4hl3GT16EcNya3dCPGf71nntCiYSZcAjTEGjptgmjhZkkBJsAKrJ2BztqidfgAf
	 6LzvLQLXtOINNHIiWD37uvW3tLQIC9ioVpvEyfc39xAc9T9xE4Wu5jysPlv0XyK8JAwUx
	 XbsVGRJF3au98ndXjeFUlmw9xODotvOfRJAJz2McyjPW6c/fzqgRSujV0uNiCWEBHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RyBm/Oi6KXXVahu2hSaIVLDAVasGyTX4PkzIq0Ddr7g=;
	b=qiedOZo+twUKImomVmb8QoSv1mhRDvdJ0BPjGKn7fFNR06UrXnRP6BcnU/0Ge4J0iwzW
	 xs02sj+l79bfCokMiJBVQuCIC9pf8f6YQIyZ78jlzUyyT8wzggzalBk80ET1PrjlO6G6Z
	 kWm8+m41PxttdNNDi6B9dDNUu+Uup8q5Q7HoEp3fMw+COkmoW9ImoC3wnqWmK3m7HrJ/O
	 MOgmUwTjFibx9xXUYQwa5ZKLYRYebf9cBaDjbE1y+LMalmC+ut7E8BSuN4OW75AoUumpH
	 PuxKeJ+hzhBUwGwrZPb4j5TSlRSMVK9c4N895R8F5GaqocHn5CPW2V70UXQOE01Qi3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4CbdLcq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A316606A31D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 04:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4CbdLcq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545B51F000DB;
	Fri, 18 Dec 2026 04:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797567003;
	bh=RyBm/Oi6KXXVahu2hSaIVLDAVasGyTX4PkzIq0Ddr7g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U4CbdLcqWxjBPbl0vU427DRmKysLF2X1BMlOOmSy/5ljiGyUMefcEx13WMCsEtj+1
	 H2XFCB7VexC7QlkIjIFRKJViT2IRfSc8mO3xBQSHrSd8T9LnrbJOpBvi1TZMruN8n0
	 4Ktc/WC8tg9PCkMuKD+BaZKMKZexrKvB3HlMTfsei7/QwRnRabAvg2pvDf1GCS2gjs
	 KCCz2wFTleypxLxqh0xSzet+vo5BlKSaUFpKN57S0j4ise9uLJRsIuK0+g0EvMtOWc
	 8W/xoVkNE3TLsyGskYcaAVzIMsnefN0DYvB6Y4oPJo1gs4NWX5qLDlq3Gx6m9PrIGL
	 pTTgE77pir8fw==
Message-ID: <sashiko-outbox-276682@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] PCI/AER: Expose AER configuration registers through
 sysfs and add KUnit tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218035230.3496134-1-rathodpriyank@google.com>
References: <20261218035230.3496134-1-rathodpriyank@google.com>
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
Date: Fri, 18 Dec 2026 04:10:02 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("PCI/AER: Expose AER configuration registers through..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218035230.3496=
134-1-rathodpriyank@google.com
