Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129271;
	b=DRpWRUdOKrFjfs1qzZKx6HWnWVMdYGa0y2fWSlzAuRSdM+yoHl2Fjs7/QINegAwW66ze
	 eKTwzIfzdOny6OHmdI609OC2zXJfRWbvRgefIQ7BMeqxTbnfUXFISh7aLqqBHgFRpXMNd
	 rZpNeZSITXFwe8yFzQGQ3Ark4JJlMpu5TGyWakrsLXLouHGm+5uWM4Zxxw7Y/e/V+WSL8
	 RMrJs2d9ln2sASJ/RqbetXG++cjPO+nVCQunL7V8DKGB/h2O85Ne+epkkN/rER12UcQa9
	 Era8g1//ktfa1yb1xbD+0yc+c7fg5y/9SjRfHBt6W5x5jDG6wshEQR7215I/AHvG+HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=x9CyIO2CwElv9CiXhoN2KB8XTGPa4k9zF5thw9qWt1o=;
	b=oDqjAFoK+ZmW2uPKgJ6NUvKTw3g3aTNqI/K+respLMELT5UV9Qu4TsOaKIk3pgJ8f1uR
	 4XjhSrOwGiu42N6sp3A+PThHrs/ss39z6K2OXhZwzoJaiTxjKAT4cJ6IDFRNL0X8gQ4MM
	 ky1Ya/8Z1FgatrRiyz05ei4LkYRKMD8cyNezFNC5Uw3md9fFsbq+FR9pimszwJgzHcKqM
	 3hpWdVL14JftZxEqdLc0+izYfQ5U5+FIrUiefKExTBoK5d3/jf4fHZfmxxzri/Z9b8EBv
	 gndSm69koMJXwjppt65a3AdTs/66oN4LaZt0DPWI1X8YajR7yyzd3gh7E+tavssaBDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqaJteyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73C0606A33A
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 12:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gqaJteyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59AEB1F00899;
	Tue,  1 Dec 2026 12:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129270;
	bh=x9CyIO2CwElv9CiXhoN2KB8XTGPa4k9zF5thw9qWt1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gqaJteyYhtbCnMAtmA7uNOgGkpKnBoy4RhqGnqJ7/Tst7TOoDvZ0JH6+mtwCY8wZ+
	 CNwPXV2jOuuYRZxCnWb79rH3VgaV+jmg75/7MehoMjZgyztWhEe6vAcvgF7lClE6TY
	 Uq2H7bHSoydwB++h4oQOF163yL8u4I24nY3AJ6JLBKKjqVsGsBQNchmIE1s+JbzhkB
	 vPVDY3+DVU58Uy+LEeHCD8I1mtdhAgYXbogQyS8lrHmudcreR4Qtp/44lt3M59r3Qc
	 /Vlss5NlY0OK/QltUfJVjjlIT8hVD4I5Es1/vTFQSk3i2N6bqJaEBgQ76NJBgSohlV
	 L9zqrxD9zH2ww==
Message-ID: <sashiko-outbox-243307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI/MSI: Retry a mismatched MSI-X message once
 during restore
Reply-To: sashiko-reviews@lists.linux.dev
To: raoxu <raoxu@uniontech.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <3889F27756A28655+20261201123626.1967698-1-raoxu@uniontech.com>
References: <3889F27756A28655+20261201123626.1967698-1-raoxu@uniontech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 12:47:49 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> From: Xu Rao <raoxu@uniontech.com>
>=20
> Repeated S3 cycles on an Inspur CE720F2 with a Phytium D3000 CPU can
> leave its Renesas xHCI controller (0000:04:00.0, 1912:0014) without
> working interrupts. The keyboard and mouse stop responding, and newly
> attached USB devices cannot be used. Resetting the controller restores
> operation.
>=20
> The failure was reproduced on Linux 6.6.162. This release includes the
> backport of commit 231c7a57d193 ("PCI/MSI: Enable memory decoding
> before restoring MSI-X messages").
>=20
> The following excerpts show MSI-X entry 0 on two S3 cycles. The
> msg-after trace records the first message readback after the write in
> __pci_restore_msix_state(). The pci-resume trace reads the same entry
> [ ... ]
> differs from the cached value, repeat the write once before restoring
> vector control. Log the table index on retry to help identify affected
> devices.
>=20
> Signed-off-by: Xu Rao <raoxu@uniontech.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/3889F27756A28655+20=
261201123626.1967698-1-raoxu@uniontech.com?part=3D1
