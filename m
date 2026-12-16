Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394396;
	b=uuBBRYudIMpQdI013J97GWDH4xioz5dzxlyLfmp9Bl8gtekGrVy4nbUQEPd8l8dW5Oqc
	 rh1ZvXJiVIxywhbIRYUR9aff27zH+uNqYN0M0pQk3T/C+FFR5ve3XMxrEV8bAAcp3MqQu
	 yAzgEcM1E7N2kkrOtKkUIM+23xpzG766OyZx+eI3a21RFKOMr1kikhWjUOB9wct2aJU3u
	 7QMouOPjxddg7QZC/uD1wZewXuQl3knrV6Ap5pc8G3LZLKfCVpG7NehjUWdP2l2DkqU+h
	 CVktLevYscjuP/LHB/OqJJdDOqNVIlZ52UeQQQdwwnDn/AVo35kZzz10M4aHkIOx8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=efYnxWTdaZa2Qn6/xAXYB+r4aPdljCbOws0We1RTULQ=;
	b=y+a6INM2dBZlhyLijvMapBZL9ygNwqYeKr152QQsVKIhKaS6Oae0GEGCK6nBriOw4vcD
	 SDD6/7WVrlU7dRsiuDsuPw1QTzA0Av7HAiyNnQ1lcBzbYz9VlliGFc1ztP5vPuagbFmt/
	 pjwUiVw/E6wibBx10Dfi9iZ4Hlch3MvDuZXqq9RV5icOSDJZS5fOv9sIAY+FXMhXMGZ2K
	 xhuG2GG/1Fi1gy009cm0x0RQd73iC9i0RZYUS0P2DlzOqQVQyG4zdrbZbsbHOv7Kb5JoO
	 d2IA7fRj9ci7mu57RM9fGVwFQbecIjFTAFHewjR41yxm2D3gNKzAJOWrQnU+bgNlcCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X15VWXeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2297D606A31D
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 04:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X15VWXeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6D01F00936;
	Wed, 16 Dec 2026 04:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797394395;
	bh=efYnxWTdaZa2Qn6/xAXYB+r4aPdljCbOws0We1RTULQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X15VWXeBzrV5VCLmSqkmbQDideVztImon3pe86INtp4CWKNDuCIF4OQ1k66Xn3I4u
	 Sqez9crx221hOhBDGBuZAkQCwO9z16nkmLWM7om5bgjsHVEjLML6l1w3xVUow7/WMx
	 uyitcPgqDE2R4g9739zZKb9a0q/RL4iX9KCMIUwcff93h6+cfeXQVbecKHoLfNkZfj
	 DDzCjrEPkgLN4TmoKi4I3BFHKgo+CaGZTkZ/zsoleemL4riWqDyUa4NB7FYxvBsC6r
	 4p7OCrqmSbQoLwtbkfUnhrEHUbslvooItTRz/nD+YvsmCyZaS1VmLYGF+TB0jUqe7l
	 DG8s0jL2Gzp4g==
Message-ID: <sashiko-outbox-272054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/EDR: Don't take all-ones DPC Status for a DPC
 trigger
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261216040920.1059964-2-rathodpriyank@google.com>
References: <20261216040920.1059964-2-rathodpriyank@google.com>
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
Date: Wed, 16 Dec 2026 04:13:15 +0000

> edr_handle_event() checks DPC Trigger Status of the Port that firmware
> located, but a config read returning all ones, e.g. because a Port
> above is contained or the Port is gone, has that bit set as well.  EDR
> then runs error recovery for a Port it cannot access: dpc_reset_link()
> cannot release it, and the devices below are marked permanently failed
> even if the containment above is released later.
>=20
> Treat an all-ones DPC Status like a missing trigger, as dpc_irq()
> already does, and report failure to firmware.
>=20
> Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support=
")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216040920.1059=
964-2-rathodpriyank@google.com?part=3D1
