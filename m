Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960080;
	b=C1Xr7vZahymybN6XqOBrrPpyer/FU6897mNxZy+Nwjyu29hZwuxRCFE2xSQXtv3dZnfI
	 fszZQv2y61vyYocootrKMfIXo8aFYmdHphc/tbRKt9Z/ONg/mMbkKVWQRxmnBCFhGsgP3
	 AUZNj1h8tBN2TyW5QbZH1btKnnaRcOny5jKbbNat9/i6wf9Lu7jRl82XrXCrMFI5aHl5u
	 Uprg83qPYXchsAN1LFc7Uni1NVZbDE4gSSAwkTU2jRLTHJU8BPG++j1/cwdzJIb9thPkE
	 l2Y0EZN5lZ8zo1fCZ77dgwJwZt7xCypAK3C1wLOxTySnSZMUKPnKueolsm7uAr/t7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oEtFoq/mK6Q5G6KLPuyRSV6OJDFAh5JUy+tq1EWX4Dg=;
	b=OaGVEB9byBHg+Go8zCj+M4AUdZ7dHyQimxbzwJWNtIUvUeQWVapcbVfkEEw6DQkaMU3f
	 aP6hkanhEUtgfaGq+yUJ+imvoxEsLMmTLPfIOh2ZOOCjR/sKttFoam+y1JugHfBFNws1k
	 nhvDX8Coh+oq0gnXjRRB+2+Nmxv6QopmV18qsLrYQ7pIRuj6vgwOPlM0Xu+hEKr3G/kOP
	 dkIGQ/sX8HaehmoWBdGi9iMBd8dXEb5Mhtm3FHJn9kpeO/8sKZxbK9V9rLEPlYnvy7Web
	 LugI1QCDx8vIEXxT9mdTeM2YoXZJNWzAMs4OfG6Pzpspbe5SlVW4ltY/lhjVdcVOIMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j5mB/OvA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBAC606A68B;
	Tue, 22 Dec 2026 17:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5mB/OvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01621F000DC;
	Tue, 22 Dec 2026 17:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960079;
	bh=oEtFoq/mK6Q5G6KLPuyRSV6OJDFAh5JUy+tq1EWX4Dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j5mB/OvA06yQTNr3Iei01S3UG2jn9HdguBB2cWGDyLy0e5/yuLiRMuGRrpTirp4RG
	 gPhTT+uhsksmnD0qLb2zRDi1cTNxDzw/a4j6/QzRvTQlGPEkRXAp3BT5CXNCrrA9zm
	 aBTpY/Ow9Bd37So6hwbmX+nXFozG3ltNvwFTWvjpXXS0JdzjZzZaiJb8fHVbAfJb2N
	 NUaVtcwDJ9t+X51cmds2Z8/IPZIPUMEUm+aJTAKfohe1UPIUBPkvoUNCHC70zoQxL7
	 8Irw5yj4KFLBs+rgQEN8T6D5xVTGDR5KxczR2TxWp3T9O23tuFMXVUm6fqvMHmOUrh
	 7m0qNC++4+TVQ==
Message-ID: <sashiko-outbox-284710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] PCI: Disable native PME on AMD USB4 tunneled Root
 Ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mario Limonciello" <mario.limonciello@amd.com>
Cc: linux-usb@vger.kernel.org, linux-pci@vger.kernel.org
In-Reply-To: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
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
Date: Tue, 22 Dec 2026 17:21:19 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-amd-usb4-r=
p-no-msi-v1-0-2edac94e0a1d@amd.com
